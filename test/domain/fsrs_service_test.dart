import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:profero/data/db/app_database.dart';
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
  });
}
