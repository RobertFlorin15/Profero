import 'package:drift/drift.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'fsrs_dao.g.dart';

class ReviewQueueItem {
  const ReviewQueueItem({
    required this.card,
    required this.entry,
  });

  final FsrsCard card;
  final LexicalEntry entry;
}

class DayActivityPoint {
  const DayActivityPoint({
    required this.date,
    required this.label,
    required this.reviews,
    required this.sessions,
  });

  final DateTime date;
  final String label;
  final int reviews;
  final int sessions;
}

class TodayTelemetry {
  const TodayTelemetry({
    required this.activated30d,
    required this.conversionPct,
    required this.activeTrapsCount,
    required this.dueFsrsCount,
    this.dueGrammarCount = 0,
    required this.last14Days,
    required this.heatmap84Days,
  });

  final int activated30d;
  final int conversionPct;
  final int activeTrapsCount;
  final int dueFsrsCount;
  final int dueGrammarCount;
  final List<DayActivityPoint> last14Days;
  final List<int> heatmap84Days; // 84 values 0..4, oldest -> newest

  static TodayTelemetry empty() => TodayTelemetry(
        activated30d: 0,
        conversionPct: 0,
        activeTrapsCount: 0,
        dueFsrsCount: 0,
        dueGrammarCount: 0,
        last14Days: const [],
        heatmap84Days: List<int>.filled(84, 0),
      );
}

@DriftAccessor(
  tables: [
    FsrsCards,
    FsrsReviewLogs,
    LexicalEntries,
    StateTransitions,
    Sessions,
    GrammarTopics,
    GrammarCards,
    GrammarReviewLogs,
  ],
)
class FsrsDao extends DatabaseAccessor<AppDatabase> with _$FsrsDaoMixin {
  FsrsDao(super.db);

  Future<List<ReviewQueueItem>> getDueQueue(
    String trackId, {
    int dailyNewCap = 10,
    DateTime? now,
  }) async {
    final current = (now ?? DateTime.now()).toUtc();
    final startOfLocalDay = DateTime(
      current.toLocal().year,
      current.toLocal().month,
      current.toLocal().day,
    ).toUtc();

    final rows = await (select(fsrsCards).join([
      innerJoin(lexicalEntries, lexicalEntries.id.equalsExp(fsrsCards.entryId)),
    ])
          ..where(
            fsrsCards.trackId.equals(trackId) &
                fsrsCards.isActive.equals(true) &
                fsrsCards.dueAt.isSmallerOrEqualValue(current),
          )
          ..orderBy([OrderingTerm.asc(fsrsCards.dueAt)]))
        .get();

    final reviewedTodayIds = (await (select(fsrsReviewLogs)
              ..where(
                (t) =>
                    t.trackId.equals(trackId) &
                    t.reviewAt.isBiggerOrEqualValue(startOfLocalDay),
              ))
            .get())
        .map((l) => l.cardId)
        .toSet();

    final newCardsReviewedToday = await _countNewCardsReviewedSince(
      trackId,
      startOfLocalDay,
    );
    var remainingNewBudget =
        (dailyNewCap - newCardsReviewedToday).clamp(0, dailyNewCap);

    final dueReview = <ReviewQueueItem>[];
    final dueNew = <ReviewQueueItem>[];

    for (final row in rows) {
      final card = row.readTable(fsrsCards);
      final entry = row.readTable(lexicalEntries);
      if (card.reviewCount == 0 && !reviewedTodayIds.contains(card.id)) {
        if (remainingNewBudget > 0) {
          dueNew.add(ReviewQueueItem(card: card, entry: entry));
          remainingNewBudget--;
        }
      } else {
        dueReview.add(ReviewQueueItem(card: card, entry: entry));
      }
    }

    return [...dueReview, ...dueNew];
  }

  Future<int> _countNewCardsReviewedSince(String trackId, DateTime since) async {
    final res = await customSelect(
      '''
      SELECT COUNT(*) AS cnt FROM fsrs_cards
      WHERE track_id = ? AND review_count = 1 AND last_review_at >= ?
      ''',
      variables: [
        Variable.withString(trackId),
        Variable.withDateTime(since),
      ],
      readsFrom: {fsrsCards},
    ).getSingle();
    return res.read<int>('cnt');
  }

  Future<void> recordReview({
    required int cardId,
    required int entryId,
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
      final existing =
          await (select(fsrsCards)..where((t) => t.id.equals(cardId))).getSingle();

      await (update(fsrsCards)..where((t) => t.id.equals(cardId))).write(
        FsrsCardsCompanion(
          fsrsState: Value(fsrsStateAfter),
          step: Value(stepAfter),
          stability: Value(stabilityAfter),
          difficulty: Value(difficultyAfter),
          dueAt: Value(dueAt.toUtc()),
          lastReviewAt: Value(reviewedAt.toUtc()),
          reviewCount: Value(existing.reviewCount + 1),
        ),
      );

      await into(fsrsReviewLogs).insert(
        FsrsReviewLogsCompanion.insert(
          cardId: cardId,
          entryId: entryId,
          trackId: trackId,
          rating: rating,
          reviewAt: reviewedAt.toUtc(),
          stateBefore: stateBefore,
          stabilityAfter: Value(stabilityAfter),
          difficultyAfter: Value(difficultyAfter),
        ),
      );

      // Auto-graduate unknown -> passive_recognized when leaving FSRS Learning.
      // Never auto-promote passive_recognized -> active_used.
      if (fsrsStateAfter == 2) {
        final entry = await (select(lexicalEntries)
              ..where((t) => t.id.equals(entryId)))
            .getSingleOrNull();
        if (entry != null && entry.state == 'unknown') {
          final ts = reviewedAt.toUtc();
          await (update(lexicalEntries)..where((t) => t.id.equals(entryId)))
              .write(
            LexicalEntriesCompanion(
              state: const Value('passive_recognized'),
              updatedAt: Value(ts),
              stateChangedAt: Value(ts),
            ),
          );
          await into(stateTransitions).insert(
            StateTransitionsCompanion.insert(
              entryId: entryId,
              fromState: const Value('unknown'),
              toState: 'passive_recognized',
              reason: 'fsrs_graduated',
              createdAt: ts,
            ),
          );
        }
      }
    });
  }

  Stream<TodayTelemetry> watchTelemetry(
    String trackId, {
    int dailyNewCap = 10,
  }) {
    final triggerStream = customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM lexical_entries WHERE track_id = ?) +
        (SELECT COUNT(*) FROM fsrs_review_logs WHERE track_id = ?) +
        (SELECT COUNT(*) FROM fsrs_cards WHERE track_id = ?) +
        (SELECT COUNT(*) FROM state_transitions) +
        (SELECT COUNT(*) FROM sessions WHERE track_id = ?) +
        (SELECT COUNT(*) FROM grammar_topics WHERE track_id = ?) +
        (SELECT COUNT(*) FROM grammar_cards WHERE track_id = ?) +
        (SELECT COUNT(*) FROM grammar_review_logs WHERE track_id = ?) AS tick
      ''',
      variables: [
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
        Variable.withString(trackId),
      ],
      readsFrom: {
        lexicalEntries,
        fsrsReviewLogs,
        fsrsCards,
        stateTransitions,
        sessions,
        grammarTopics,
        grammarCards,
        grammarReviewLogs,
      },
    ).watch();

    return triggerStream.asyncMap(
      (_) => computeTelemetry(trackId, dailyNewCap: dailyNewCap),
    );
  }

  Future<TodayTelemetry> computeTelemetry(
    String trackId, {
    int dailyNewCap = 10,
    DateTime? now,
  }) async {
    final current = (now ?? DateTime.now()).toLocal();
    final todayStart = DateTime(current.year, current.month, current.day);
    final thirtyDaysAgo = todayStart.subtract(const Duration(days: 29)).toUtc();
    final eightyFourDaysAgo =
        todayStart.subtract(const Duration(days: 83)).toUtc();

    final entries = await (select(lexicalEntries)
          ..where((t) => t.trackId.equals(trackId)))
        .get();
    final totalActive = entries.where((e) => e.state == 'active_used').length;
    final totalPassive =
        entries.where((e) => e.state == 'passive_recognized').length;
    final activeTraps = entries.where((e) => e.isInterference).length;
    final convDenom = totalActive + totalPassive;
    final conversionPct =
        convDenom == 0 ? 0 : ((totalActive * 100) / convDenom).round();

    final entryIds = entries.map((e) => e.id).toSet();
    final transitions = await (select(stateTransitions)
          ..where(
            (t) =>
                t.toState.equals('active_used') &
                t.createdAt.isBiggerOrEqualValue(eightyFourDaysAgo),
          ))
        .get();

    final trackPromotions =
        transitions.where((tr) => entryIds.contains(tr.entryId)).toList();
    final activated30d = trackPromotions
        .where((tr) => !tr.createdAt.isBefore(thirtyDaysAgo))
        .map((tr) => tr.entryId)
        .toSet()
        .length;

    final logs = await (select(fsrsReviewLogs)
          ..where(
            (t) =>
                t.trackId.equals(trackId) &
                t.reviewAt.isBiggerOrEqualValue(eightyFourDaysAgo),
          ))
        .get();

    final gLogs = await (select(grammarReviewLogs)
          ..where(
            (t) =>
                t.trackId.equals(trackId) &
                t.reviewAt.isBiggerOrEqualValue(eightyFourDaysAgo),
          ))
        .get();

    final appliedGrammar = await (select(grammarTopics)
          ..where(
            (t) =>
                t.trackId.equals(trackId) &
                t.state.equals('applied') &
                t.stateChangedAt.isBiggerOrEqualValue(eightyFourDaysAgo),
          ))
        .get();

    final trackSessions = await (select(sessions)
          ..where(
            (t) =>
                t.trackId.equals(trackId) &
                t.importedAt.isBiggerOrEqualValue(eightyFourDaysAgo),
          ))
        .get();

    final reviewsByDay = <String, int>{};
    for (final l in logs) {
      final k = dayKey(l.reviewAt);
      reviewsByDay[k] = (reviewsByDay[k] ?? 0) + 1;
    }
    for (final l in gLogs) {
      final k = dayKey(l.reviewAt);
      reviewsByDay[k] = (reviewsByDay[k] ?? 0) + 1;
    }

    final sessionsByDay = <String, int>{};
    for (final s in trackSessions) {
      final k = dayKey(s.importedAt);
      sessionsByDay[k] = (sessionsByDay[k] ?? 0) + 1;
    }

    final promoByDay = <String, int>{};
    for (final p in trackPromotions) {
      final k = dayKey(p.createdAt);
      promoByDay[k] = (promoByDay[k] ?? 0) + 1;
    }
    for (final g in appliedGrammar) {
      final k = dayKey(g.stateChangedAt);
      promoByDay[k] = (promoByDay[k] ?? 0) + 1;
    }

    final last14Days = <DayActivityPoint>[];
    for (var i = 13; i >= 0; i--) {
      final d = todayStart.subtract(Duration(days: i));
      final k = dayKey(d);
      final label = i == 0
          ? 'Today'
          : i == 1
              ? 'Yesterday'
              : '${i}d ago';
      last14Days.add(
        DayActivityPoint(
          date: d,
          label: label,
          reviews: reviewsByDay[k] ?? 0,
          sessions: sessionsByDay[k] ?? 0,
        ),
      );
    }

    final heatmap84Days = <int>[];
    for (var i = 83; i >= 0; i--) {
      final d = todayStart.subtract(Duration(days: i));
      final k = dayKey(d);
      final promos = promoByDay[k] ?? 0;
      final revs = reviewsByDay[k] ?? 0;
      final score = promos * 2 + (revs >= 6 ? 2 : (revs > 0 ? 1 : 0));
      final level = score == 0
          ? 0
          : score == 1
              ? 1
              : score <= 3
                  ? 2
                  : score <= 5
                      ? 3
                      : 4;
      heatmap84Days.add(level);
    }

    final dueQueue =
        await getDueQueue(trackId, dailyNewCap: dailyNewCap, now: now);
    final dueGrammarQueue = await db.grammarDao.getDueGrammarQueue(
      trackId,
      now: now,
    );

    return TodayTelemetry(
      activated30d: activated30d,
      conversionPct: conversionPct,
      activeTrapsCount: activeTraps,
      dueFsrsCount: dueQueue.length + dueGrammarQueue.length,
      dueGrammarCount: dueGrammarQueue.length,
      last14Days: last14Days,
      heatmap84Days: heatmap84Days,
    );
  }
}
