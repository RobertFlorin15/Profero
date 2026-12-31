import 'dart:convert';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/domain/models/delta_models.dart';

/// Tolerant, self-healing parser for LLM -> App JSON Schema v1.0 payloads.
/// Extracts JSON ignoring chatter/markdown fences and repairs common LLM glitches
/// such as missing opening quotes on `schema_version` / `"1.0"`, omitted/empty
/// `language`, missing outer braces, smart quotes, and trailing commas.
class DeltaParser {
  static final RegExp _headerKeyPattern = RegExp(
    r'schema_version|session_summary|processed_inbox_ids',
    caseSensitive: false,
  );
  static final RegExp _sectionKeyPattern = RegExp(
    r'new_items|promotions|interferences',
    caseSensitive: false,
  );

  static bool looksLikeDeltaPayload(String raw) {
    final cleaned = _stripInvisibleAndFences(raw);
    return _headerKeyPattern.hasMatch(cleaned) &&
        _sectionKeyPattern.hasMatch(cleaned);
  }

  static DeltaParseResult parse(String raw, {String fallbackLanguage = 'en'}) {
    final candidate = _extractCandidateSlice(raw);
    if (candidate == null) {
      return const DeltaParseResult.err(
        'No JSON object found between { and }.',
      );
    }

    var wasAutoRepaired = false;
    Object? decoded;
    try {
      decoded = jsonDecode(candidate);
    } on FormatException catch (strictError) {
      final repaired = _repairMalformedJson(candidate);
      try {
        decoded = jsonDecode(repaired);
        wasAutoRepaired = true;
      } on FormatException {
        return DeltaParseResult.err('JSON syntax error: ${strictError.message}');
      }
    }

    if (decoded is! Map) {
      return const DeltaParseResult.err('Parsed JSON payload must be an object.');
    }

    final map = Map<String, dynamic>.from(decoded);
    final rawVersion = map['schema_version']?.toString().trim();
    final schemaVersion =
        (rawVersion == null || rawVersion.isEmpty) ? '1.0' : rawVersion;
    final summary = (map['session_summary'] ?? 'Session delta imported.').toString().trim();

    final processedInboxIds = <String>[];
    final rawInboxIds = map['processed_inbox_ids'];
    if (rawInboxIds is List) {
      for (final id in rawInboxIds) {
        final s = id?.toString().trim() ?? '';
        if (s.isNotEmpty) processedInboxIds.add(s);
      }
    }

    final rawInterferences = map['interferences'];
    final hasInterferences =
        rawInterferences is List && rawInterferences.isNotEmpty;

    final language = _resolveLanguage(
      map['language'],
      hasInterferences: hasInterferences,
      fallbackLanguage: fallbackLanguage,
    );

    final promotions = <PromotionDraft>[];
    final rawPromotions = map['promotions'];
    if (rawPromotions is List) {
      for (final item in rawPromotions) {
        if (item is! Map) continue;
        final p = Map<String, dynamic>.from(item);
        final canonical = normalizeCanonical((p['canonical'] ?? '').toString());
        if (canonical.isEmpty) continue;
        promotions.add(
          PromotionDraft(
            canonical: canonical,
            userExample: (p['user_example'] ?? '').toString().trim(),
          ),
        );
      }
    }

    final newItems = <NewItemDraft>[];
    final rawNewItems = map['new_items'];
    if (rawNewItems is List) {
      for (final item in rawNewItems) {
        if (item is! Map) continue;
        final n = Map<String, dynamic>.from(item);
        final canonicalRaw = (n['canonical'] ?? '').toString().trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(canonicalRaw);
        final displayChunk = (n['display_chunk'] ?? canonicalRaw).toString().trim();
        final contextSentence = (n['context_sentence'] ?? '').toString().trim();
        final note = (n['note'] ?? '').toString().trim();
        final rawB2 = n['b2_original']?.toString().trim();
        final b2Original = (rawB2 == null || rawB2.isEmpty) ? null : rawB2;
        final initialState = normalizeStateAlias(n['initial_state']?.toString());

        final cloze = _parseCloze(
          n['cloze_card'],
          fallbackSentence: contextSentence,
          fallbackAnswer: displayChunk,
          fallbackHint: note,
        );

        newItems.add(
          NewItemDraft(
            canonical: canonical,
            displayChunk: displayChunk.isEmpty ? canonical : displayChunk,
            category: _normalizeCategory(n['category']?.toString(), language),
            register: _normalizeRegister(n['register']?.toString()),
            initialState: initialState == 'unknown' ? 'unknown' : 'passive_recognized',
            b2Original: language == 'it' ? null : b2Original,
            contextSentence: contextSentence,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    final interferences = <InterferenceDraft>[];
    if (rawInterferences is List) {
      for (final item in rawInterferences) {
        if (item is! Map) continue;
        final inf = Map<String, dynamic>.from(item);
        final canonicalRaw = (inf['canonical'] ?? inf['natural_it'] ?? '').toString().trim();
        if (canonicalRaw.isEmpty) continue;
        final canonical = normalizeCanonical(canonicalRaw);
        final naturalIt = (inf['natural_it'] ?? canonicalRaw).toString().trim();
        final roSource = (inf['ro_source'] ?? 'RO transfer').toString().trim();
        final userSaid = (inf['user_said'] ?? '').toString().trim();
        final note = (inf['note'] ?? '').toString().trim();
        final type = _normalizeInterferenceType(inf['type']?.toString());

        final cloze = _parseCloze(
          inf['cloze_card'],
          fallbackSentence: naturalIt,
          fallbackAnswer: naturalIt,
          fallbackHint: roSource,
        );

        interferences.add(
          InterferenceDraft(
            canonical: canonical,
            type: type,
            roSource: roSource,
            userSaid: userSaid,
            naturalIt: naturalIt,
            note: note,
            cloze: cloze,
          ),
        );
      }
    }

    if (promotions.isEmpty &&
        newItems.isEmpty &&
        interferences.isEmpty &&
        processedInboxIds.isEmpty) {
      return const DeltaParseResult.err(
        'JSON parsed, but contained no promotions, new items, interferences, or inbox IDs.',
      );
    }

    return DeltaParseResult.ok(
      SessionDelta(
        schemaVersion: schemaVersion,
        language: language,
        sessionSummary: summary,
        processedInboxIds: processedInboxIds,
        promotions: promotions,
        newItems: newItems,
        interferences: interferences,
      ),
      wasAutoRepaired: wasAutoRepaired,
    );
  }

  static String _resolveLanguage(
    Object? raw, {
    required bool hasInterferences,
    required String fallbackLanguage,
  }) {
    final normalized = (raw?.toString() ?? '').trim().toLowerCase();
    if (normalized == 'it' || normalized == 'italian' || normalized == 'italiano') {
      return 'it';
    }
    if (normalized == 'en' || normalized == 'english') {
      return 'en';
    }
    if (hasInterferences) return 'it';
    return fallbackLanguage == 'it' ? 'it' : 'en';
  }

  static String _stripInvisibleAndFences(String raw) {
    return raw
        .replaceAll(RegExp(r'[\uFEFF\u200B\u200C\u200D]'), '')
        .replaceAll(RegExp(r'```(?:json|JSON)?'), '')
        .replaceAll('```', '');
  }

  static String? _extractCandidateSlice(String raw) {
    final cleaned = _stripInvisibleAndFences(raw).trim();
    if (cleaned.isEmpty) return null;

    final firstBrace = cleaned.indexOf('{');
    final lastBrace = cleaned.lastIndexOf('}');
    final keyMatch = RegExp(
      r'"?(?:schema_version|language|session_summary|processed_inbox_ids|promotions|new_items|interferences)"?\s*:',
    ).firstMatch(cleaned);

    // Handle missing outer '{' when text starts directly with a delta key
    if (keyMatch != null && (firstBrace == -1 || keyMatch.start < firstBrace)) {
      final tail = lastBrace > keyMatch.start
          ? cleaned.substring(keyMatch.start, lastBrace + 1)
          : '${cleaned.substring(keyMatch.start)}\n}';
      return '{\n$tail';
    }

    if (firstBrace == -1) return null;
    if (lastBrace > firstBrace) {
      return cleaned.substring(firstBrace, lastBrace + 1);
    }
    // Truncated trailing brace
    return '${cleaned.substring(firstBrace)}\n}';
  }

  static String _repairMalformedJson(String input) {
    var s = input
        // Normalize curly/smart double quotes
        .replaceAll(RegExp(r'[\u201C\u201D\u201E\u00AB\u00BB]'), '"');

    // Remove full-line // comments
    s = s.replaceAll(RegExp(r'^\s*//.*$', multiLine: true), '');

    // Fix missing opening quote on keys: {schema_version": "1.0" or ,\n language": "en"
    s = s.replaceAllMapped(
      RegExp(r'([\{\,\n]\s*)([a-zA-Z_][a-zA-Z0-9_]*)"(\s*:)'),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );

    // Fix completely unquoted identifier keys: {schema_version: "1.0"
    s = s.replaceAllMapped(
      RegExp(r'([\{\,\n]\s*)([a-zA-Z_][a-zA-Z0-9_]*)(\s*:)'),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );

    // Fix empty/missing value immediately after colon: "language": ,  or "language":\n  "session_summary"
    s = s.replaceAllMapped(
      RegExp(
        r'("(?:language|schema_version|b2_original|note|register|category|initial_state|type)"\s*:\s*)(?=,|\r?\n\s*"|\})',
      ),
      (m) => '${m[1]}null',
    );

    // Fix missing opening quote on scalar values with a closing quote: "schema_version": 1.0",
    // Anchored to a JSON key so colons inside string values (e.g. "RO: a depinde de") are never touched.
    s = s.replaceAllMapped(
      RegExp(
        r'([\{\,\n]\s*"[a-zA-Z_][a-zA-Z0-9_]*"\s*:\s*)([^"\[\{\s][^"\r\n,\}\]]*)"(\s*[,\}\]])',
      ),
      (m) => '${m[1]}"${m[2]}"${m[3]}',
    );

    // Fix missing closing quote on short scalar fields: "schema_version": "1.0,
    s = s.replaceAllMapped(
      RegExp(
        r'("(?:schema_version|language|category|register|initial_state|type)"\s*:\s*"[^"\r\n,\}\]]+)(?=\s*(?:,|\r?\n|\}))',
      ),
      (m) => '${m[1]}"',
    );

    // Fix bare unquoted language tokens: "language": en
    s = s.replaceAllMapped(
      RegExp(
        r'("language"\s*:\s*)(en|it|english|italian|italiano)\b',
        caseSensitive: false,
      ),
      (m) => '${m[1]}"${m[2]!.toLowerCase()}"',
    );

    // Fix missing comma between adjacent properties or items separated by newline
    s = s.replaceAllMapped(
      RegExp(r'("\s*|null|true|false|\d|\}|\])\r?\n(\s*"[a-zA-Z_][a-zA-Z0-9_]*"\s*:)'),
      (m) => '${m[1]},\n${m[2]}',
    );

    // Remove trailing commas before } or ]
    s = s.replaceAllMapped(
      RegExp(r',(\s*[\}\]])'),
      (m) => m[1]!,
    );

    // Balance any missing closing brackets/braces at EOF
    return _balanceClosingDelimiters(s);
  }

  static String _balanceClosingDelimiters(String input) {
    final stack = <String>[];
    var inString = false;
    var escaped = false;

    for (var i = 0; i < input.length; i++) {
      final ch = input[i];
      if (inString) {
        if (escaped) {
          escaped = false;
        } else if (ch == r'\') {
          escaped = true;
        } else if (ch == '"') {
          inString = false;
        }
        continue;
      }
      if (ch == '"') {
        inString = true;
      } else if (ch == '{') {
        stack.add('}');
      } else if (ch == '[') {
        stack.add(']');
      } else if ((ch == '}' || ch == ']') && stack.isNotEmpty) {
        if (stack.last == ch) stack.removeLast();
      }
    }

    if (stack.isEmpty) return input;
    final buf = StringBuffer(input);
    if (inString) buf.write('"');
    for (final closer in stack.reversed) {
      buf.write(closer);
    }
    return buf.toString();
  }

  static ClozeDraft _parseCloze(
    Object? raw, {
    required String fallbackSentence,
    required String fallbackAnswer,
    required String fallbackHint,
  }) {
    if (raw is Map) {
      final c = Map<String, dynamic>.from(raw);
      final prompt = (c['prompt'] ?? '').toString().trim();
      final answer = (c['answer'] ?? '').toString().trim();
      final hint = (c['hint'] ?? '').toString().trim();
      if (prompt.isNotEmpty && answer.isNotEmpty) {
        return ClozeDraft(
          prompt: prompt.contains('_____') ? prompt : _blankOut(prompt, answer),
          answer: answer,
          hint: hint.isNotEmpty ? hint : fallbackHint,
        );
      }
    }
    final cleanAnswer = fallbackAnswer.replaceAll(RegExp(r'\[.*?\]'), '').trim();
    final safeAnswer = cleanAnswer.isEmpty ? fallbackAnswer : cleanAnswer;
    final generatedPrompt = fallbackSentence.isEmpty
        ? 'Complete the expression: _____.'
        : _blankOut(fallbackSentence, safeAnswer);
    return ClozeDraft(
      prompt: generatedPrompt,
      answer: safeAnswer,
      hint: fallbackHint.length > 64
          ? '${fallbackHint.substring(0, 61)}...'
          : fallbackHint,
    );
  }

  static String _blankOut(String sentence, String answer) {
    final idx = sentence.toLowerCase().indexOf(answer.toLowerCase());
    if (idx >= 0) {
      return '${sentence.substring(0, idx)}_____${sentence.substring(idx + answer.length)}';
    }
    return '$sentence (_____)';
  }

  static String _normalizeCategory(String? raw, String language) {
    final cleaned = (raw ?? '')
        .trim()
        .toLowerCase()
        .split('·')
        .first
        .trim()
        .replaceAll(' ', '_');
    const known = {
      'collocation',
      'register_upgrade',
      'idiom',
      'discourse_marker',
      'syntax',
      'vocab_adult',
      'grammar_structure',
      'pronoun_particle',
    };
    if (known.contains(cleaned)) return cleaned;
    return language == 'it' ? 'vocab_adult' : 'collocation';
  }

  static String _normalizeRegister(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase();
    const known = {
      'neutral',
      'formal',
      'academic',
      'colloquial',
      'concise',
      'literary',
    };
    return known.contains(cleaned) ? cleaned : 'neutral';
  }

  static String _normalizeInterferenceType(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase().replaceAll(' ', '_');
    const known = {
      'falso_amico',
      'calque',
      'preposition',
      'syntax',
      'auxiliary',
    };
    return known.contains(cleaned) ? cleaned : 'preposition';
  }
}
