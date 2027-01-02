import 'dart:convert';
import 'package:profero/data/db/daos/inbox_dao.dart';

class ReadestParsedHighlight {
  ReadestParsedHighlight({
    required this.text,
    required this.bookTitle,
    required this.intent,
    required this.sourceType,
    this.chapter,
    this.cfi,
    this.rawColor,
    this.note,
    this.selected = true,
  });

  final String text;
  final String bookTitle;
  final String? chapter;
  final String? cfi;
  final String? rawColor;
  final String? note;
  final String intent;
  final String sourceType; // 'readest_json' | 'readest_md'
  bool selected;
}

class ReadestParseResult {
  const ReadestParseResult({
    required this.detectedFormat,
    required this.detectedBookTitle,
    required this.highlights,
    required this.skippedDuplicates,
  });

  final String detectedFormat; // 'Readest JSON' | 'Markdown' | 'Plain Text'
  final String detectedBookTitle;
  final List<ReadestParsedHighlight> highlights;
  final int skippedDuplicates;
}

class ReadestParser {
  static bool looksLikeReadestExport(String raw, {String? fileName}) {
    final lowerName = (fileName ?? '').toLowerCase();
    if (lowerName.endsWith('.md') || lowerName.endsWith('.markdown')) return true;
    final trimmed = raw.trim();
    if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
      if (trimmed.contains('"schema_version"')) return false;
      if (trimmed.contains('"annotations"') ||
          trimmed.contains('"highlights"') ||
          trimmed.contains('"cfi"') ||
          trimmed.contains('"booknotes"')) {
        return true;
      }
    }
    final lines = trimmed.split('\n');
    final quoteLines = lines.where((l) => l.trimLeft().startsWith('>')).length;
    return quoteLines >= 1 && lines.any((l) => l.trimLeft().startsWith('#'));
  }

  static ReadestParseResult parse(
    String raw, {
    required String defaultIntent,
    required Map<String, String> colorMap,
    Set<String> existingKeys = const {},
    String? fileName,
  }) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return const ReadestParseResult(
        detectedFormat: 'Plain Text',
        detectedBookTitle: 'Import',
        highlights: [],
        skippedDuplicates: 0,
      );
    }

    // 1) Try structured Readest JSON
    if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
      final jsonResult = _tryParseJson(
        trimmed,
        defaultIntent: defaultIntent,
        colorMap: colorMap,
        existingKeys: existingKeys,
        fileName: fileName,
      );
      if (jsonResult != null) return jsonResult;
    }

    // 2) Try Markdown (# Title, ## Chapter, > Quote)
    if (trimmed.contains('\n>') ||
        trimmed.startsWith('>') ||
        trimmed.startsWith('#')) {
      return _parseMarkdown(
        trimmed,
        defaultIntent: defaultIntent,
        colorMap: colorMap,
        existingKeys: existingKeys,
        fileName: fileName,
      );
    }

    // 3) Plain text fallback (split on blank lines)
    return _parsePlainText(
      trimmed,
      defaultIntent: defaultIntent,
      colorMap: colorMap,
      existingKeys: existingKeys,
      fileName: fileName,
    );
  }

  static ReadestParseResult? _tryParseJson(
    String raw, {
    required String defaultIntent,
    required Map<String, String> colorMap,
    required Set<String> existingKeys,
    String? fileName,
  }) {
    Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } catch (_) {
      return null;
    }

    String bookTitle = _titleFromFileName(fileName) ?? 'Readest Import';
    String? author;
    List<dynamic>? list;

    if (decoded is List) {
      list = decoded;
    } else if (decoded is Map) {
      final map = Map<String, dynamic>.from(decoded);
      if (map.containsKey('schema_version')) return null;

      if (map['book'] is Map) {
        final b = Map<String, dynamic>.from(map['book'] as Map);
        bookTitle = (b['title'] ?? b['name'] ?? bookTitle).toString().trim();
        author = b['author']?.toString().trim();
      } else {
        final t = (map['title'] ?? map['bookTitle'] ?? '').toString().trim();
        if (t.isNotEmpty) bookTitle = t;
        final a = map['author']?.toString().trim();
        if (a != null && a.isNotEmpty) author = a;
      }

      final candidateList =
          map['annotations'] ?? map['highlights'] ?? map['notes'] ?? map['booknotes'];
      if (candidateList is List) {
        list = candidateList;
      } else {
        return null;
      }
    } else {
      return null;
    }

    final displayBook =
        (author != null && author.isNotEmpty && !bookTitle.contains(author))
            ? '$bookTitle · $author'
            : bookTitle;

    final seen = Set<String>.from(existingKeys);
    final results = <ReadestParsedHighlight>[];
    var skipped = 0;

    for (final entry in list) {
      if (entry is! Map) continue;
      final m = Map<String, dynamic>.from(entry);
      final text = (m['text'] ?? m['quote'] ?? m['content'] ?? '').toString().trim();
      if (text.isEmpty) continue;
      final itemBook = (m['book'] is String && (m['book'] as String).trim().isNotEmpty)
          ? (m['book'] as String).trim()
          : displayBook;
      final chapter =
          (m['chapter'] ?? m['chapterTitle'] ?? m['section'])?.toString().trim();
      final cfi = m['cfi']?.toString().trim();
      final rawColor = _normalizeColor(m['color']?.toString());
      final note = m['note']?.toString().trim();

      final hash = InboxDao.computeInboxHash(itemBook, text);
      final cfiKey = (cfi != null && cfi.isNotEmpty) ? 'cfi:$cfi' : null;
      if (seen.contains(hash) || (cfiKey != null && seen.contains(cfiKey))) {
        skipped++;
        continue;
      }
      seen.add(hash);
      if (cfiKey != null) seen.add(cfiKey);

      results.add(
        ReadestParsedHighlight(
          text: text,
          bookTitle: itemBook,
          chapter: (chapter != null && chapter.isNotEmpty) ? chapter : null,
          cfi: (cfi != null && cfi.isNotEmpty) ? cfi : null,
          rawColor: rawColor,
          note: (note != null && note.isNotEmpty) ? note : null,
          intent: _mapColorToIntent(rawColor, defaultIntent, colorMap),
          sourceType: 'readest_json',
        ),
      );
    }

    return ReadestParseResult(
      detectedFormat: 'Readest JSON',
      detectedBookTitle: displayBook,
      highlights: results,
      skippedDuplicates: skipped,
    );
  }

  static ReadestParseResult _parseMarkdown(
    String raw, {
    required String defaultIntent,
    required Map<String, String> colorMap,
    required Set<String> existingKeys,
    String? fileName,
  }) {
    final lines = raw.split(RegExp(r'\r?\n'));
    var bookTitle = _titleFromFileName(fileName) ?? 'Readest Export';
    String? currentChapter;
    final quoteBuf = <String>[];
    String? pendingColor;
    String? pendingNote;

    final seen = Set<String>.from(existingKeys);
    final results = <ReadestParsedHighlight>[];
    var skipped = 0;

    void flushQuote() {
      if (quoteBuf.isEmpty) return;
      final text = quoteBuf.join(' ').replaceAll(RegExp(r'\s+'), ' ').trim();
      quoteBuf.clear();
      if (text.isEmpty) {
        pendingColor = null;
        pendingNote = null;
        return;
      }
      final hash = InboxDao.computeInboxHash(bookTitle, text);
      if (seen.contains(hash)) {
        skipped++;
      } else {
        seen.add(hash);
        results.add(
          ReadestParsedHighlight(
            text: text,
            bookTitle: bookTitle,
            chapter: currentChapter,
            rawColor: pendingColor,
            note: pendingNote,
            intent: _mapColorToIntent(pendingColor, defaultIntent, colorMap),
            sourceType: 'readest_md',
          ),
        );
      }
      pendingColor = null;
      pendingNote = null;
    }

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('# ') && !trimmed.startsWith('## ')) {
        flushQuote();
        bookTitle = trimmed.substring(2).trim();
        continue;
      }
      if (trimmed.startsWith('## ') || trimmed.startsWith('### ')) {
        flushQuote();
        final heading = trimmed.replaceFirst(RegExp(r'^#{2,3}\s+'), '').trim();
        if (!_isMetadataHeading(heading)) {
          currentChapter = heading;
        }
        continue;
      }
      if (trimmed.startsWith('>')) {
        final content = trimmed.substring(1).trim();
        if (content.isNotEmpty) {
          final extractedColor = _detectColorToken(content);
          if (extractedColor != null && content.length < 30) {
            pendingColor ??= extractedColor;
          } else {
            quoteBuf.add(content);
          }
        }
        continue;
      }
      if (trimmed.isEmpty || trimmed == '---') {
        flushQuote();
        continue;
      }
      final detectedColor = _detectColorToken(trimmed);
      if (detectedColor != null) {
        pendingColor ??= detectedColor;
      } else if (trimmed.toLowerCase().startsWith('note:')) {
        pendingNote = trimmed.substring(5).trim();
      }
    }
    flushQuote();

    return ReadestParseResult(
      detectedFormat: 'Markdown',
      detectedBookTitle: bookTitle,
      highlights: results,
      skippedDuplicates: skipped,
    );
  }

  static ReadestParseResult _parsePlainText(
    String raw, {
    required String defaultIntent,
    required Map<String, String> colorMap,
    required Set<String> existingKeys,
    String? fileName,
  }) {
    final bookTitle = _titleFromFileName(fileName) ?? 'Text Import';
    final blocks = raw
        .split(RegExp(r'\r?\n\s*\r?\n'))
        .map((b) => b.replaceAll(RegExp(r'\s+'), ' ').trim())
        .where((b) => b.length >= 10)
        .toList();

    final seen = Set<String>.from(existingKeys);
    final results = <ReadestParsedHighlight>[];
    var skipped = 0;

    for (final block in blocks) {
      final color = _detectColorToken(block);
      final hash = InboxDao.computeInboxHash(bookTitle, block);
      if (seen.contains(hash)) {
        skipped++;
        continue;
      }
      seen.add(hash);
      results.add(
        ReadestParsedHighlight(
          text: block,
          bookTitle: bookTitle,
          rawColor: color,
          intent: _mapColorToIntent(color, defaultIntent, colorMap),
          sourceType: 'readest_md',
        ),
      );
    }

    return ReadestParseResult(
      detectedFormat: 'Plain Text',
      detectedBookTitle: bookTitle,
      highlights: results,
      skippedDuplicates: skipped,
    );
  }

  static bool _isMetadataHeading(String h) {
    final lower = h.toLowerCase();
    return lower == 'highlights' || lower == 'notes' || lower == 'annotations';
  }

  static String? _normalizeColor(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final lower = raw.trim().toLowerCase();
    if (lower.contains('yellow') || lower.contains('gold')) return 'yellow';
    if (lower.contains('blue') || lower.contains('cyan')) return 'blue';
    if (lower.contains('red') || lower.contains('pink') || lower.contains('coral')) {
      return 'red';
    }
    if (lower.contains('green') || lower.contains('mint')) return 'green';
    if (lower.contains('violet') || lower.contains('purple')) return 'violet';
    return lower;
  }

  static String? _detectColorToken(String line) {
    final lower = line.toLowerCase();
    if (RegExp(r'\[yellow\]|\bcolor:\s*yellow\b|\byellow highlight\b').hasMatch(lower)) {
      return 'yellow';
    }
    if (RegExp(r'\[blue\]|\bcolor:\s*blue\b|\bblue highlight\b').hasMatch(lower)) {
      return 'blue';
    }
    if (RegExp(r'\[red\]|\bcolor:\s*red\b|\bred highlight\b').hasMatch(lower)) {
      return 'red';
    }
    if (RegExp(r'\[green\]|\bcolor:\s*green\b|\bgreen highlight\b').hasMatch(lower)) {
      return 'green';
    }
    if (RegExp(r'\[violet\]|\[purple\]|\bcolor:\s*(violet|purple)\b').hasMatch(lower)) {
      return 'violet';
    }
    return null;
  }

  static String _mapColorToIntent(
    String? color,
    String defaultIntent,
    Map<String, String> colorMap,
  ) {
    if (color != null && colorMap.containsKey(color)) {
      return colorMap[color]!;
    }
    return defaultIntent;
  }

  static String? _titleFromFileName(String? fileName) {
    if (fileName == null || fileName.trim().isEmpty) return null;
    final stripped = fileName
        .replaceAll(RegExp(r'\.(json|md|markdown|txt)$', caseSensitive: false), '')
        .replaceAll('_', ' ')
        .trim();
    return stripped.isEmpty ? null : stripped;
  }
}
