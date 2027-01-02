import 'package:drift/drift.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'grammar_dao.g.dart';

class GrammarTopicListItem {
  const GrammarTopicListItem({
    required this.topic,
    required this.drillCount,
    required this.dueCount,
    required this.exampleCount,
  });

  final GrammarTopic topic;
  final int drillCount;
  final int dueCount;
  final int exampleCount;
}

class GrammarDetailBundle {
  const GrammarDetailBundle({
    required this.topic,
    required this.examples,
    required this.cards,
    required this.dueCount,
  });

  final GrammarTopic topic;
  final List<GrammarExample> examples;
  final List<GrammarCard> cards;
  final int dueCount;
}

class GrammarCounts {
  const GrammarCounts({
    required this.all,
    required this.queued,
    required this.studying,
    required this.applied,
    required this.dueDrills,
  });

  final int all;
  final int queued;
  final int studying;
  final int applied;
  final int dueDrills;

  static const GrammarCounts zero = GrammarCounts(
    all: 0,
    queued: 0,
    studying: 0,
    applied: 0,
    dueDrills: 0,
  );
}

class GrammarReviewQueueItem {
  const GrammarReviewQueueItem({
    required this.card,
    required this.topic,
  });

  final GrammarCard card;
  final GrammarTopic topic;
}

@DriftAccessor(
  tables: [
    GrammarTopics,
    GrammarExamples,
    GrammarCards,
    GrammarReviewLogs,
  ],
)
class GrammarDao extends DatabaseAccessor<AppDatabase> with _$GrammarDaoMixin {
  GrammarDao(super.db);

  Stream<GrammarCounts> watchCounts(String trackId) {
    final trigger = customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM grammar_topics WHERE track_id = ?) AS total_topics,
        (SELECT COUNT(*) FROM grammar_cards WHERE track_id = ?) AS total_cards,
        (SELECT COALESCE(MAX(fsrs_state), 0) FROM grammar_cards WHERE track_id = ?) AS card_state_sum
      ''',
      variables: [
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
      ],
      readsFrom: {grammarTopics, grammarCards},
    ).watch();

    return trigger.asyncMap((_) => computeCounts(trackId));
  }

  Future<GrammarCounts> computeCounts(String trackId, {DateTime? now}) async {
    final current = (now ?? DateTime.now()).toUtc();
    final topics = await (select(grammarTopics)
          ..where((t) => t.trackId.equals(trackId)))
        .get();
    var queued = 0;
    var studying = 0;
    var applied = 0;
    for (final t in topics) {
      switch (t.state) {
        case 'studying':
          studying++;
        case 'applied':
          applied++;
        default:
          queued++;
      }
    }

    final dueRow = await customSelect(
      '''
      SELECT COUNT(*) AS cnt FROM grammar_cards
      WHERE track_id = ? AND is_active = 1 AND due_at <= ?
      ''',
      variables: [
        Variable.withString(trackId),
        Variable.withDateTime(current),
      ],
      readsFrom: {grammarCards},
    ).getSingle();

    return GrammarCounts(
      all: topics.length,
      queued: queued,
      studying: studying,
      applied: applied,
      dueDrills: dueRow.read<int>('cnt'),
    );
  }

  Stream<List<GrammarTopicListItem>> watchTopics(
    String trackId, {
    String? stateFilter,
    String searchQuery = '',
  }) {
    final trigger = customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM grammar_topics WHERE track_id = ?) +
        (SELECT COUNT(*) FROM grammar_cards WHERE track_id = ?) +
        (SELECT COUNT(*) FROM grammar_examples) AS tick
      ''',
      variables: [
        Variable.withString(trackId),
        Variable.withString(trackId),
      ],
      readsFrom: {grammarTopics, grammarCards, grammarExamples},
    ).watch();

    return trigger.asyncMap(
      (_) => getTopics(
        trackId,
        stateFilter: stateFilter,
        searchQuery: searchQuery,
      ),
    );
  }

  Future<List<GrammarTopicListItem>> getTopics(
    String trackId, {
    String? stateFilter,
    String searchQuery = '',
    DateTime? now,
  }) async {
    final current = (now ?? DateTime.now()).toUtc();
    final q = searchQuery.trim().toLowerCase();

    final query = select(grammarTopics)..where((t) => t.trackId.equals(trackId));
    if (stateFilter != null && stateFilter.isNotEmpty && stateFilter != 'all') {
      query.where((t) => t.state.equals(stateFilter));
    }
    query.orderBy([
      (t) => OrderingTerm.asc(t.sortOrder),
      (t) => OrderingTerm.desc(t.updatedAt),
    ]);
    final topics = await query.get();
    final filtered = q.isEmpty
        ? topics
        : topics.where((t) {
            return t.title.toLowerCase().contains(q) ||
                t.canonical.toLowerCase().contains(q) ||
                t.formula.toLowerCase().contains(q) ||
                t.summary.toLowerCase().contains(q) ||
                t.cefrLevel.toLowerCase().contains(q) ||
                t.category.toLowerCase().contains(q);
          }).toList();

    if (filtered.isEmpty) return const [];

    final cards = await (select(grammarCards)
          ..where((c) => c.trackId.equals(trackId) & c.isActive.equals(true)))
        .get();
    final drillCounts = <int, int>{};
    final dueCounts = <int, int>{};
    for (final c in cards) {
      drillCounts[c.topicId] = (drillCounts[c.topicId] ?? 0) + 1;
      if (!c.dueAt.isAfter(current)) {
        dueCounts[c.topicId] = (dueCounts[c.topicId] ?? 0) + 1;
      }
    }

    final topicIds = filtered.map((t) => t.id).toSet();
    final examples = await (select(grammarExamples)
          ..where((e) => e.topicId.isIn(topicIds)))
        .get();
    final exCounts = <int, int>{};
    for (final e in examples) {
      exCounts[e.topicId] = (exCounts[e.topicId] ?? 0) + 1;
    }

    return filtered
        .map(
          (t) => GrammarTopicListItem(
            topic: t,
            drillCount: drillCounts[t.id] ?? 0,
            dueCount: dueCounts[t.id] ?? 0,
            exampleCount: exCounts[t.id] ?? 0,
          ),
        )
        .toList();
  }

  Stream<GrammarDetailBundle?> watchTopicDetail(int topicId) {
    final trigger = customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM grammar_examples WHERE topic_id = ?) +
        (SELECT COUNT(*) FROM grammar_cards WHERE topic_id = ?) +
        (SELECT COUNT(*) FROM grammar_topics WHERE id = ?) AS tick
      ''',
      variables: [
        Variable.withInt(topicId),
        Variable.withInt(topicId),
        Variable.withInt(topicId),
      ],
      readsFrom: {grammarTopics, grammarExamples, grammarCards},
    ).watch();

    return trigger.asyncMap((_) => getTopicDetail(topicId));
  }

  Future<GrammarDetailBundle?> getTopicDetail(int topicId, {DateTime? now}) async {
    final current = (now ?? DateTime.now()).toUtc();
    final topic = await (select(grammarTopics)
          ..where((t) => t.id.equals(topicId)))
        .getSingleOrNull();
    if (topic == null) return null;

    final examples = await (select(grammarExamples)
          ..where((e) => e.topicId.equals(topicId))
          ..orderBy([(e) => OrderingTerm.asc(e.id)]))
        .get();

    final cards = await (select(grammarCards)
          ..where((c) => c.topicId.equals(topicId) & c.isActive.equals(true))
          ..orderBy([
            (c) => OrderingTerm.asc(c.dueAt),
            (c) => OrderingTerm.asc(c.id),
          ]))
        .get();

    final dueCount = cards.where((c) => !c.dueAt.isAfter(current)).length;

    return GrammarDetailBundle(
      topic: topic,
      examples: examples,
      cards: cards,
      dueCount: dueCount,
    );
  }

  Future<GrammarTopic?> findByCanonical(String trackId, String canonical) {
    final key = normalizeCanonical(canonical);
    return (select(grammarTopics)
          ..where((t) => t.trackId.equals(trackId) & t.canonical.equals(key)))
        .getSingleOrNull();
  }

  Future<List<String>> getAllCanonicals(String trackId) async {
    final rows = await (select(grammarTopics)
          ..where((t) => t.trackId.equals(trackId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map((r) => r.canonical).toList();
  }

  Future<List<GrammarTopic>> getActiveStudyingTopics(
    String trackId, {
    int limit = 3,
  }) {
    return (select(grammarTopics)
          ..where((t) => t.trackId.equals(trackId) & t.state.equals('studying'))
          ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])
          ..limit(limit))
        .get();
  }

  Future<List<GrammarReviewQueueItem>> getDueGrammarQueue(
    String trackId, {
    int? topicId,
    bool includeUpcomingForSingleTopic = false,
    DateTime? now,
  }) async {
    final current = (now ?? DateTime.now()).toUtc();

    final dueQuery = select(grammarCards).join([
      innerJoin(grammarTopics, grammarTopics.id.equalsExp(grammarCards.topicId)),
    ])
      ..where(
        grammarCards.trackId.equals(trackId) &
            grammarCards.isActive.equals(true) &
            grammarCards.dueAt.isSmallerOrEqualValue(current) &
            (topicId != null
                ? grammarCards.topicId.equals(topicId)
                : const Constant(true)),
      )
      ..orderBy([OrderingTerm.asc(grammarCards.dueAt)]);

    var rows = await dueQuery.get();
    if (rows.isEmpty && topicId != null && includeUpcomingForSingleTopic) {
      final allForTopic = select(grammarCards).join([
        innerJoin(
          grammarTopics,
          grammarTopics.id.equalsExp(grammarCards.topicId),
        ),
      ])
        ..where(
          grammarCards.trackId.equals(trackId) &
              grammarCards.isActive.equals(true) &
              grammarCards.topicId.equals(topicId),
        )
        ..orderBy([OrderingTerm.asc(grammarCards.dueAt)]);
      rows = await allForTopic.get();
    }

    return rows
        .map(
          (row) => GrammarReviewQueueItem(
            card: row.readTable(grammarCards),
            topic: row.readTable(grammarTopics),
          ),
        )
        .toList();
  }

  Future<void> recordGrammarReview({
    required int cardId,
    required int topicId,
    required String trackId,
    required int rating,
    required int stateBefore,
    required int fsrsStateAfter,
    required int? stepAfter,
    required double? stabilityAfter,
    required double? difficultyAfter,
    required DateTime dueAt,
    required DateTime reviewedAt,
  }) async {
    await db.transaction(() async {
      final existing = await (select(grammarCards)
            ..where((t) => t.id.equals(cardId)))
          .getSingle();

      await (update(grammarCards)..where((t) => t.id.equals(cardId))).write(
        GrammarCardsCompanion(
          fsrsState: Value(fsrsStateAfter),
          step: Value(stepAfter),
          stability: Value(stabilityAfter),
          difficulty: Value(difficultyAfter),
          dueAt: Value(dueAt.toUtc()),
          lastReviewAt: Value(reviewedAt.toUtc()),
          reviewCount: Value(existing.reviewCount + 1),
        ),
      );

      await into(grammarReviewLogs).insert(
        GrammarReviewLogsCompanion.insert(
          cardId: cardId,
          topicId: topicId,
          trackId: trackId,
          rating: rating,
          reviewAt: reviewedAt.toUtc(),
          stateBefore: stateBefore,
          stabilityAfter: Value(stabilityAfter),
          difficultyAfter: Value(difficultyAfter),
        ),
      );

      // Promote queued -> studying on the very first drill review.
      // Never auto-promote studying -> applied (only explicit production / user).
      final topic = await (select(grammarTopics)
            ..where((t) => t.id.equals(topicId)))
          .getSingleOrNull();
      if (topic != null && topic.state == 'queued') {
        final ts = reviewedAt.toUtc();
        await (update(grammarTopics)..where((t) => t.id.equals(topicId))).write(
          GrammarTopicsCompanion(
            state: const Value('studying'),
            updatedAt: Value(ts),
            stateChangedAt: Value(ts),
          ),
        );
      }
    });
  }

  Future<int> upsertTopicManual({
    int? existingId,
    required String trackId,
    required String title,
    String? canonicalOverride,
    required String cefrLevel,
    required String category,
    required String state,
    required String formula,
    required String summary,
    required String contrastNote,
  }) async {
    final now = DateTime.now().toUtc();
    final safeCanonical = normalizeCanonical(
      (canonicalOverride != null && canonicalOverride.trim().isNotEmpty)
          ? canonicalOverride
          : title.replaceAll(RegExp(r'[^a-zA-Z0-9\s_]'), '').replaceAll(RegExp(r'\s+'), '_'),
    );
    final finalCanonical =
        safeCanonical.isEmpty ? 'rule_${now.millisecondsSinceEpoch}' : safeCanonical;

    if (existingId != null) {
      final prev = await (select(grammarTopics)
            ..where((t) => t.id.equals(existingId)))
          .getSingleOrNull();
      await (update(grammarTopics)..where((t) => t.id.equals(existingId))).write(
        GrammarTopicsCompanion(
          title: Value(title.trim()),
          cefrLevel: Value(cefrLevel.trim().toUpperCase()),
          category: Value(category.trim()),
          state: Value(state),
          formula: Value(formula.trim()),
          summary: Value(summary.trim()),
          contrastNote: Value(contrastNote.trim()),
          updatedAt: Value(now),
          stateChangedAt: prev != null && prev.state != state
              ? Value(now)
              : const Value.absent(),
        ),
      );
      return existingId;
    }

    final existingByKey = await findByCanonical(trackId, finalCanonical);
    if (existingByKey != null) {
      return upsertTopicManual(
        existingId: existingByKey.id,
        trackId: trackId,
        title: title,
        canonicalOverride: finalCanonical,
        cefrLevel: cefrLevel,
        category: category,
        state: state,
        formula: formula,
        summary: summary,
        contrastNote: contrastNote,
      );
    }

    final countRow = await customSelect(
      'SELECT COALESCE(MAX(sort_order), -1) + 1 AS next_ord FROM grammar_topics WHERE track_id = ?',
      variables: [Variable.withString(trackId)],
      readsFrom: {grammarTopics},
    ).getSingle();

    return into(grammarTopics).insert(
      GrammarTopicsCompanion.insert(
        trackId: trackId,
        canonical: finalCanonical,
        title: title.trim(),
        cefrLevel: Value(cefrLevel.trim().toUpperCase()),
        category: Value(category.trim()),
        state: Value(state),
        formula: Value(formula.trim()),
        summary: Value(summary.trim()),
        contrastNote: Value(contrastNote.trim()),
        sortOrder: Value(countRow.read<int>('next_ord')),
        createdAt: now,
        updatedAt: now,
        stateChangedAt: now,
      ),
    );
  }

  Future<void> updateTopicState(int topicId, String newState) async {
    final now = DateTime.now().toUtc();
    await (update(grammarTopics)..where((t) => t.id.equals(topicId))).write(
      GrammarTopicsCompanion(
        state: Value(newState),
        updatedAt: Value(now),
        stateChangedAt: Value(now),
      ),
    );
  }

  Future<bool> addExampleIfAbsent({
    required int topicId,
    required String kind,
    required String sentence,
    String? wrongSentence,
    String? translation,
    String? pronunciation,
    String note = '',
    DateTime? createdAt,
  }) async {
    final cleaned = sentence.trim();
    if (cleaned.isEmpty) return false;
    final hash = sha256Hex(
      '${normalizeQuote(kind)}|${normalizeQuote(wrongSentence ?? '')}|${normalizeQuote(cleaned)}',
    );
    final existing = await (select(grammarExamples)
          ..where(
            (e) => e.topicId.equals(topicId) & e.normalizedHash.equals(hash),
          ))
        .getSingleOrNull();
    if (existing != null) return false;

    await into(grammarExamples).insert(
      GrammarExamplesCompanion.insert(
        topicId: topicId,
        kind: Value(kind),
        sentence: cleaned,
        wrongSentence: Value(wrongSentence?.trim().isEmpty ?? true
            ? null
            : wrongSentence!.trim()),
        translation: Value(
          translation?.trim().isEmpty ?? true ? null : translation!.trim(),
        ),
        pronunciation: Value(
          pronunciation?.trim().isEmpty ?? true ? null : pronunciation!.trim(),
        ),
        note: Value(note.trim()),
        normalizedHash: hash,
        createdAt: (createdAt ?? DateTime.now()).toUtc(),
      ),
    );
    return true;
  }

  Future<bool> addDrillCardIfAbsent({
    required int topicId,
    required String trackId,
    required String exerciseType,
    required String prompt,
    String cue = '',
    required String answer,
    String? pronunciation,
    String? translation,
    String explanation = '',
    DateTime? dueAt,
  }) async {
    final cleanPrompt = prompt.trim();
    final cleanAnswer = answer.trim();
    if (cleanPrompt.isEmpty || cleanAnswer.isEmpty) return false;

    final existing = await (select(grammarCards)
          ..where((c) => c.topicId.equals(topicId)))
        .get();
    final targetNormPrompt = normalizeQuote(cleanPrompt);
    final targetNormAnswer = normalizeQuote(cleanAnswer);
    final dup = existing.any(
      (c) =>
          c.exerciseType == exerciseType &&
          normalizeQuote(c.prompt) == targetNormPrompt &&
          normalizeQuote(c.answer) == targetNormAnswer,
    );
    if (dup) return false;

    await into(grammarCards).insert(
      GrammarCardsCompanion.insert(
        topicId: topicId,
        trackId: trackId,
        exerciseType: Value(exerciseType),
        prompt: cleanPrompt,
        cue: Value(cue.trim()),
        answer: cleanAnswer,
        pronunciation: Value(
          pronunciation?.trim().isEmpty ?? true ? null : pronunciation!.trim(),
        ),
        translation: Value(
          translation?.trim().isEmpty ?? true ? null : translation!.trim(),
        ),
        explanation: Value(explanation.trim()),
        isActive: const Value(true),
        fsrsState: const Value(1),
        step: const Value(0),
        dueAt: (dueAt ?? DateTime.now()).toUtc(),
      ),
    );
    return true;
  }

  Future<void> deleteDrillCard(int cardId) {
    return (delete(grammarCards)..where((c) => c.id.equals(cardId))).go();
  }

  Future<void> deleteTopic(int topicId) {
    return (delete(grammarTopics)..where((t) => t.id.equals(topicId))).go();
  }
}
