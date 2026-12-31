import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/domain/services/delta_commit_service.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/domain/services/fsrs_service.dart';

void main() {
  group('FsrsService & ReviewSessionQueue', () {
    late AppDatabase db;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      final delta = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "FSRS test",
  "new_items": [
    {
      "canonical": "err on the side of caution",
      "category": "collocation",
      "register": "formal",
      "context_sentence": "It pays to err on the side of caution.",
      "cloze_card": {
        "prompt": "It pays to _____.",
        "answer": "err on the side of caution",
        "hint": "formal"
      }
    }
  ]
}
''').delta!;
      await DeltaCommitService(db).commit(delta);
    });

    tearDown(() async => db.close());

    test('computes 4 rating previews and logs reviews into SQLite', () async {
      final queue = await db.fsrsDao.getDueQueue('en');
      expect(queue.length, 1);

      final service = FsrsService(desiredRetention: 0.90, enableFuzzing: false);
      final previews = service.previewIntervals(queue.single.card);
      expect(previews.map((p) => p.label).toList(), ['Again', 'Hard', 'Good', 'Easy']);

      final applied = await service.applyRating(
        db.fsrsDao,
        queue.single,
        fsrs.Rating.again,
      );
      expect(applied.requeueIntraday, isTrue);

      final logs = await db.select(db.fsrsReviewLogs).get();
      expect(logs.length, 1);
      expect(logs.single.rating, fsrs.Rating.again.value);

      final session = ReviewSessionQueue(queue);
      session.advance(
        updatedCard: applied.updatedCard,
        requeueIntraday: applied.requeueIntraday,
      );
      expect(session.isEmpty, isFalse);
      expect(session.remainingCount, 1);
      expect(session.completedCount, 0);

      final easyRes = await service.applyRating(
        db.fsrsDao,
        session.current!,
        fsrs.Rating.easy,
      );
      expect(easyRes.requeueIntraday, isFalse);
      session.advance(
        updatedCard: easyRes.updatedCard,
        requeueIntraday: easyRes.requeueIntraday,
      );
      expect(session.isEmpty, isTrue);
      expect(session.completedCount, 1);
    });

    test('higher desiredRetention produces shorter or equal review intervals', () async {
      final queue = await db.fsrsDao.getDueQueue('en');
      final card = queue.single.card;
      final now = DateTime.utc(2026, 12, 31, 12);

      final low = FsrsService(desiredRetention: 0.85, enableFuzzing: false)
          .previewIntervals(card, now: now)
          .firstWhere((p) => p.rating == fsrs.Rating.easy)
          .nextCard
          .due;
      final high = FsrsService(desiredRetention: 0.95, enableFuzzing: false)
          .previewIntervals(card, now: now)
          .firstWhere((p) => p.rating == fsrs.Rating.easy)
          .nextCard
          .due;

      expect(high.isBefore(low) || high.isAtSameMomentAs(low), isTrue);
    });

    test('graduating an unknown card promotes it to passive_recognized (never active_used)', () async {
      final unknownDelta = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "New unknown chunk",
  "new_items": [
    {
      "canonical": "adopt [sth] as one's daily driver",
      "category": "collocation",
      "register": "neutral",
      "initial_state": "unknown",
      "context_sentence": "After a week of testing, I decided to adopt it as my daily driver.",
      "cloze_card": {
        "prompt": "After a week of testing, I decided to _____.",
        "answer": "adopt it as my daily driver",
        "hint": "make it your primary tool"
      }
    }
  ]
}
''').delta!;
      await DeltaCommitService(db).commit(unknownDelta);

      final service = FsrsService(desiredRetention: 0.90, enableFuzzing: false);
      final queue = await db.fsrsDao.getDueQueue('en');
      final target = queue.firstWhere(
        (item) => item.entry.canonical == "adopt [sth] as one's daily driver",
      );

      // Rating Again keeps fsrsState == 1 and entry.state == 'unknown'
      final againRes = await service.applyRating(
        db.fsrsDao,
        target,
        fsrs.Rating.again,
      );
      expect(againRes.updatedCard.fsrsState, 1);
      final afterAgain = await db.lexicalDao.findByCanonical(
        'en',
        "adopt [sth] as one's daily driver",
      );
      expect(afterAgain!.state, 'unknown');

      // Rating Easy graduates card to fsrsState == 2 -> passive_recognized
      final easyRes = await service.applyRating(
        db.fsrsDao,
        ReviewQueueItem(card: againRes.updatedCard, entry: afterAgain),
        fsrs.Rating.easy,
      );
      expect(easyRes.updatedCard.fsrsState, 2);

      final graduated = await db.lexicalDao.findByCanonical(
        'en',
        "adopt [sth] as one's daily driver",
      );
      expect(graduated!.state, 'passive_recognized');

      final detail = await db.lexicalDao.watchEntryDetail(graduated.id).first;
      expect(
        detail!.transitions.any(
          (t) =>
              t.fromState == 'unknown' &&
              t.toState == 'passive_recognized' &&
              t.reason == 'fsrs_graduated',
        ),
        isTrue,
      );

      final brief = await BriefBuilder(db).build('en');
      expect(brief.jsonPayload, contains("adopt [sth] as one's daily driver"));

      // Subsequent Easy review must NOT auto-promote to active_used
      await service.applyRating(
        db.fsrsDao,
        ReviewQueueItem(card: easyRes.updatedCard, entry: graduated),
        fsrs.Rating.easy,
      );
      final afterSecondReview = await db.lexicalDao.findByCanonical(
        'en',
        "adopt [sth] as one's daily driver",
      );
      expect(afterSecondReview!.state, 'passive_recognized');
    });
  });
}
