import 'dart:convert';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';

class SessionBriefBundle {
  const SessionBriefBundle({
    required this.track,
    required this.jsonPayload,
    required this.targetCount,
    required this.captureCount,
    required this.topicCount,
    required this.interferenceCount,
    this.grammarTargetCount = 0,
    required this.usesLearningTargets,
  });

  final LanguageTrack track;
  final String jsonPayload;
  final int targetCount;
  final int captureCount;
  final int topicCount;
  final int interferenceCount;
  final int grammarTargetCount;
  final bool usesLearningTargets;

  String textToCopy({required bool includeSystemPrompt}) {
    if (!includeSystemPrompt) return jsonPayload;
    return '${track.effectiveSystemPrompt.trim()}\n\n--- SESSION BRIEF ---\n$jsonPayload';
  }

  int estimatedTokens({required bool includeSystemPrompt}) {
    final full = textToCopy(includeSystemPrompt: includeSystemPrompt);
    return (full.length / 4).ceil();
  }
}

class BriefBuilder {
  BriefBuilder(this._db);

  final AppDatabase _db;

  Future<SessionBriefBundle> build(
    LanguageTrack track, {
    List<String>? selectedTopics,
    String? customGoal,
  }) async {
    final passiveTargets = await _db.lexicalDao.getStuckPassiveTargets(
      track.id,
      limit: 5,
    );
    var usesLearningTargets = false;
    List<LexicalEntry> targetEntries = passiveTargets;
    if (track.learningScenario == LearningScenario.beginner &&
        passiveTargets.isEmpty) {
      targetEntries = await _db.lexicalDao.getRecentUnknownTargets(
        track.id,
        limit: 3,
      );
      usesLearningTargets = targetEntries.isNotEmpty;
    }

    final selectedCaptures = await _db.inboxDao.getSelected(track.id);
    final grammarTargets =
        await _db.grammarDao.getActiveStudyingTopics(track.id, limit: 3);
    final interferences = track.trackInterference
        ? await _db.lexicalDao.getRecentInterferences(track.id, limit: 5)
        : <LexicalEntry>[];

    final topics = <String>[
      ...(selectedTopics ?? track.focusTopics),
      if (customGoal != null && customGoal.trim().isNotEmpty)
        customGoal.trim(),
    ];

    final payload = <String, dynamic>{
      'schema_version': '2.1',
      'track_id': track.id,
      'target_language': track.targetLangCode,
      'native_language': track.nativeLangCode,
      'scenario': track.scenario,
      'level_goal': track.levelRangeLabel,
      if (topics.isNotEmpty) 'focus_topics': topics,
      if (usesLearningTargets)
        'learning_targets': targetEntries.map((e) => e.canonical).toList()
      else
        'passive_targets': targetEntries.map((e) => e.canonical).toList(),
      if (grammarTargets.isNotEmpty)
        'active_grammar_targets': grammarTargets
            .map(
              (g) => {
                'canonical': g.canonical,
                'title': g.title,
                if (g.formula.isNotEmpty) 'formula': g.formula,
              },
            )
            .toList(),
      'inbox_captures': selectedCaptures
          .map(
            (h) => {
              'id': h.id,
              'source': (h.section != null && h.section!.isNotEmpty)
                  ? '${h.sourceTitle} · ${h.section}'
                  : h.sourceTitle,
              'intent': h.intent,
              'text': h.textContent,
            },
          )
          .toList(),
      if (track.trackInterference)
        'known_interferences': interferences
            .map(
              (i) => {
                'canonical': i.canonical,
                'source_transfer': i.sourceTransfer ?? '',
              },
            )
            .toList(),
    };

    const encoder = JsonEncoder.withIndent('  ');
    return SessionBriefBundle(
      track: track,
      jsonPayload: encoder.convert(payload),
      targetCount: targetEntries.length,
      captureCount: selectedCaptures.length,
      topicCount: topics.length,
      interferenceCount: interferences.length,
      grammarTargetCount: grammarTargets.length,
      usesLearningTargets: usesLearningTargets,
    );
  }
}
