import 'dart:convert';
import 'package:profero/data/db/app_database.dart';

class SessionBriefBundle {
  const SessionBriefBundle({
    required this.language,
    required this.jsonPayload,
    required this.passiveCount,
    required this.highlightCount,
    required this.interferenceCount,
  });

  final String language;
  final String jsonPayload;
  final int passiveCount;
  final int highlightCount;
  final int interferenceCount;

  String textToCopy({
    required bool includeSystemPrompt,
    required String systemPrompt,
  }) {
    if (!includeSystemPrompt) return jsonPayload;
    return '${systemPrompt.trim()}\n\n--- SESSION BRIEF ---\n$jsonPayload';
  }

  int estimatedTokens({
    required bool includeSystemPrompt,
    required String systemPrompt,
  }) {
    final full = textToCopy(
      includeSystemPrompt: includeSystemPrompt,
      systemPrompt: systemPrompt,
    );
    return (full.length / 4).ceil();
  }
}

class BriefBuilder {
  BriefBuilder(this._db);

  final AppDatabase _db;

  Future<SessionBriefBundle> build(String language) async {
    final passiveTargets = await _db.lexicalDao.getStuckPassiveTargets(
      language,
      limit: 5,
    );
    final selectedHighlights = await _db.inboxDao.getSelected(language);
    final interferences = language == 'it'
        ? await _db.lexicalDao.getRecentInterferences(language, limit: 5)
        : <LexicalEntry>[];

    final payload = <String, dynamic>{
      'mode': language == 'it' ? 'it_reactivation_ro_filter' : 'en_b2_to_c1',
      'passive_targets': passiveTargets.map((e) => e.canonical).toList(),
      'inbox_highlights': selectedHighlights
          .map(
            (h) => {
              'id': h.id,
              'book': h.chapter != null && h.chapter!.isNotEmpty
                  ? '${h.bookTitle} · ${h.chapter}'
                  : h.bookTitle,
              'quote': h.textContent,
            },
          )
          .toList(),
      if (language == 'it')
        'known_interferences': interferences
            .map(
              (i) => {
                'canonical': i.canonical,
                'ro_source': i.roSource ?? '',
              },
            )
            .toList(),
    };

    const encoder = JsonEncoder.withIndent('  ');
    return SessionBriefBundle(
      language: language,
      jsonPayload: encoder.convert(payload),
      passiveCount: passiveTargets.length,
      highlightCount: selectedHighlights.length,
      interferenceCount: interferences.length,
    );
  }
}
