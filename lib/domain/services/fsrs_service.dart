import 'package:drift/drift.dart' show Value;
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/grammar_dao.dart';

sealed class UnifiedReviewItem {
  const UnifiedReviewItem();
}

final class LexicalReviewItem extends UnifiedReviewItem {
  const LexicalReviewItem(this.item);
  final ReviewQueueItem item;
}

final class GrammarReviewItem extends UnifiedReviewItem {
  const GrammarReviewItem(this.item);
  final GrammarReviewQueueItem item;
}

class RatingPreview {
  const RatingPreview({
    required this.rating,
    required this.label,
    required this.intervalText,
    required this.nextCard,
  });

  final fsrs.Rating rating;
  final String label;
  final String intervalText;
  final fsrs.Card nextCard;
}

class FsrsService {
  FsrsService({
    double desiredRetention = 0.90,
    bool enableFuzzing = true,
  }) : _scheduler = fsrs.Scheduler(
          desiredRetention: desiredRetention.clamp(0.80, 0.97),
          learningSteps: const [
            Duration(minutes: 1),
            Duration(minutes: 10),
          ],
          relearningSteps: const [
            Duration(minutes: 10),
          ],
          enableFuzzing: enableFuzzing,
        );

  final fsrs.Scheduler _scheduler;

  fsrs.Card toFsrsCard(FsrsCard row) {
    return _buildFsrsCard(
      id: row.id,
      fsrsState: row.fsrsState,
      step: row.step,
      stability: row.stability,
      difficulty: row.difficulty,
      dueAt: row.dueAt,
      lastReviewAt: row.lastReviewAt,
    );
  }

  fsrs.Card toGrammarFsrsCard(GrammarCard row) {
    return _buildFsrsCard(
      id: row.id,
      fsrsState: row.fsrsState,
      step: row.step,
      stability: row.stability,
      difficulty: row.difficulty,
      dueAt: row.dueAt,
      lastReviewAt: row.lastReviewAt,
    );
  }

  fsrs.Card _buildFsrsCard({
    required int id,
    required int fsrsState,
    required int? step,
    required double? stability,
    required double? difficulty,
    required DateTime dueAt,
    required DateTime? lastReviewAt,
  }) {
    final state = _safeState(fsrsState);
    return fsrs.Card(
      cardId: id,
      state: state,
      step: state == fsrs.State.review ? null : (step ?? 0),
      stability: stability,
      difficulty: difficulty,
      due: dueAt.toUtc(),
      lastReview: lastReviewAt?.toUtc(),
    );
  }

  List<RatingPreview> previewUnifiedIntervals(
    UnifiedReviewItem item, {
    DateTime? now,
  }) {
    final card = switch (item) {
      LexicalReviewItem(:final item) => toFsrsCard(item.card),
      GrammarReviewItem(:final item) => toGrammarFsrsCard(item.card),
    };
    return _previewCard(card, now: now);
  }

  List<RatingPreview> previewIntervals(FsrsCard row, {DateTime? now}) {
    return _previewCard(toFsrsCard(row), now: now);
  }

  List<RatingPreview> _previewCard(fsrs.Card card, {DateTime? now}) {
    final reviewTime = (now ?? DateTime.now()).toUtc();
    const specs = [
      (fsrs.Rating.again, 'Again'),
      (fsrs.Rating.hard, 'Hard'),
      (fsrs.Rating.good, 'Good'),
      (fsrs.Rating.easy, 'Easy'),
    ];
    return specs.map((spec) {
      final result = _scheduler.reviewCard(
        card,
        spec.$1,
        reviewDateTime: reviewTime,
      );
      final delta = result.card.due.difference(reviewTime);
      return RatingPreview(
        rating: spec.$1,
        label: spec.$2,
        intervalText: formatInterval(delta.isNegative ? const Duration(minutes: 1) : delta),
        nextCard: result.card,
      );
    }).toList();
  }

  Future<({UnifiedReviewItem updatedItem, bool requeueIntraday})>
      applyUnifiedRating(
    FsrsDao fsrsDao,
    GrammarDao grammarDao,
    UnifiedReviewItem unified,
    fsrs.Rating rating, {
    DateTime? now,
  }) async {
    switch (unified) {
      case LexicalReviewItem(:final item):
        final res = await applyRating(fsrsDao, item, rating, now: now);
        return (
          updatedItem: LexicalReviewItem(
            ReviewQueueItem(card: res.updatedCard, entry: item.entry),
          ),
          requeueIntraday: res.requeueIntraday,
        );
      case GrammarReviewItem(:final item):
        final reviewTime = (now ?? DateTime.now()).toUtc();
        final beforeState = item.card.fsrsState;
        final result = _scheduler.reviewCard(
          toGrammarFsrsCard(item.card),
          rating,
          reviewDateTime: reviewTime,
        );
        final next = result.card;

        await grammarDao.recordGrammarReview(
          cardId: item.card.id,
          topicId: item.topic.id,
          trackId: item.card.trackId,
          rating: rating.value,
          stateBefore: beforeState,
          fsrsStateAfter: next.state.value,
          stepAfter: next.step,
          stabilityAfter: next.stability,
          difficultyAfter: next.difficulty,
          dueAt: next.due,
          reviewedAt: reviewTime,
        );

        final updatedCard = item.card.copyWith(
          fsrsState: next.state.value,
          step: Value(next.step),
          stability: Value(next.stability),
          difficulty: Value(next.difficulty),
          dueAt: next.due.toUtc(),
          lastReviewAt: Value(reviewTime),
          reviewCount: item.card.reviewCount + 1,
        );

        final updatedTopic = item.topic.state == 'queued'
            ? item.topic.copyWith(
                state: 'studying',
                updatedAt: reviewTime,
                stateChangedAt: reviewTime,
              )
            : item.topic;

        final remaining = next.due.difference(reviewTime);
        final shouldRequeue = rating == fsrs.Rating.again ||
            ((next.state == fsrs.State.learning ||
                    next.state == fsrs.State.relearning) &&
                remaining.inMinutes <= 15);

        return (
          updatedItem: GrammarReviewItem(
            GrammarReviewQueueItem(card: updatedCard, topic: updatedTopic),
          ),
          requeueIntraday: shouldRequeue,
        );
    }
  }

  Future<({FsrsCard updatedCard, bool requeueIntraday})> applyRating(
    FsrsDao dao,
    ReviewQueueItem item,
    fsrs.Rating rating, {
    DateTime? now,
  }) async {
    final reviewTime = (now ?? DateTime.now()).toUtc();
    final beforeState = item.card.fsrsState;
    final result = _scheduler.reviewCard(
      toFsrsCard(item.card),
      rating,
      reviewDateTime: reviewTime,
    );
    final next = result.card;

    await dao.recordReview(
      cardId: item.card.id,
      entryId: item.entry.id,
      trackId: item.card.trackId,
      rating: rating.value,
      stateBefore: beforeState,
      fsrsStateAfter: next.state.value,
      stepAfter: next.step,
      stabilityAfter: next.stability,
      difficultyAfter: next.difficulty,
      dueAt: next.due,
      reviewedAt: reviewTime,
    );

    final updatedCard = item.card.copyWith(
      fsrsState: next.state.value,
      step: Value(next.step),
      stability: Value(next.stability),
      difficulty: Value(next.difficulty),
      dueAt: next.due.toUtc(),
      lastReviewAt: Value(reviewTime),
      reviewCount: item.card.reviewCount + 1,
    );

    // Re-queue inside active session if Again or still on an intraday learning step (<= 15m)
    final remaining = next.due.difference(reviewTime);
    final shouldRequeue =
        rating == fsrs.Rating.again ||
        ((next.state == fsrs.State.learning || next.state == fsrs.State.relearning) &&
            remaining.inMinutes <= 15);

    return (updatedCard: updatedCard, requeueIntraday: shouldRequeue);
  }

  static fsrs.State _safeState(int raw) {
    switch (raw) {
      case 2:
        return fsrs.State.review;
      case 3:
        return fsrs.State.relearning;
      case 1:
      default:
        return fsrs.State.learning;
    }
  }
}

/// Pure-Dart session queue controller supporting intraday re-insertion on Again.
class ReviewSessionQueue {
  ReviewSessionQueue(List<ReviewQueueItem> initial)
      : _queue = List<ReviewQueueItem>.from(initial);

  final List<ReviewQueueItem> _queue;
  int completedCount = 0;

  bool get isEmpty => _queue.isEmpty;
  int get remainingCount => _queue.length;
  int get totalDisplayCount => completedCount + _queue.length;
  ReviewQueueItem? get current => _queue.isEmpty ? null : _queue.first;

  void advance({
    required FsrsCard updatedCard,
    required bool requeueIntraday,
  }) {
    if (_queue.isEmpty) return;
    final currentItem = _queue.removeAt(0);
    if (requeueIntraday) {
      final insertIdx = _queue.length < 2 ? _queue.length : 2;
      _queue.insert(
        insertIdx,
        ReviewQueueItem(card: updatedCard, entry: currentItem.entry),
      );
    } else {
      completedCount++;
    }
  }
}

/// Pure-Dart unified queue controller for lexical + grammar FSRS drill cards.
class UnifiedReviewSessionQueue {
  UnifiedReviewSessionQueue(List<UnifiedReviewItem> initial)
      : _queue = List<UnifiedReviewItem>.from(initial);

  final List<UnifiedReviewItem> _queue;
  int completedCount = 0;

  bool get isEmpty => _queue.isEmpty;
  int get remainingCount => _queue.length;
  int get totalDisplayCount => completedCount + _queue.length;
  UnifiedReviewItem? get current => _queue.isEmpty ? null : _queue.first;

  void advance({
    required UnifiedReviewItem updatedItem,
    required bool requeueIntraday,
  }) {
    if (_queue.isEmpty) return;
    _queue.removeAt(0);
    if (requeueIntraday) {
      final insertIdx = _queue.length < 2 ? _queue.length : 2;
      _queue.insert(insertIdx, updatedItem);
    } else {
      completedCount++;
    }
  }
}
