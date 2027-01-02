import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/domain/services/delta_commit_service.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/domain/services/fsrs_service.dart';

void main() {
  group('FsrsService & ReviewSessionQueue v2', () {
    late AppDatabase db;
    late LanguageTrack enTrack;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      enTrack = await db.tracksDao.createTrack(
        idOverride: 'en-level_up',
        targetLangCode: 'en',
        targetLangName: 'English',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.levelUp,
        currentLevel: 'B2',
        targetLevel: 'C1',
      );
      final delta = DeltaParser.parse(
        '''
{
  "schema_version": "2.0",
  "track_id": "en-level_up",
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
''',
        tracks: [enTrack],
        fallbackTrackId: enTrack.id,
      ).delta!;
      await DeltaCommitService(db).commit(delta);
    });

    tearDown(() async => db.close());

    test('computes 4 rating previews and logs reviews scoped to trackId', () async {
      final queue = await db.fsrsDao.getDueQueue(enTrack.id);
      expect(queue.length, 1);

      final service = FsrsService(desiredRetention: 0.90, enableFuzzing: false);
      final previews = service.previewIntervals(queue.single.card);
      expect(
        previews.map((p) => p.label).toList(),
        ['Again', 'Hard', 'Good', 'Easy'],
      );

      final applied = await service.applyRating(
        db.fsrsDao,
        queue.single,
        fsrs.Rating.again,
      );
      expect(applied.requeueIntraday, isTrue);

      final logs = await db.select(db.fsrsReviewLogs).get();
      expect(logs.length, 1);
      expect(logs.single.trackId, enTrack.id);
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
      final queue = await db.fsrsDao.getDueQueue(enTrack.id);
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

    test('graduating a beginner unknown card promotes it to passive_recognized (never active_used)', () async {
      final jaTrack = await db.tracksDao.createTrack(
        idOverride: 'ja-beginner',
        targetLangCode: 'ja',
        targetLangName: 'Japanese',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.beginner,
        currentLevel: 'A0',
        targetLevel: 'A2',
        usesNonLatinScript: true,
      );

      final delta = DeltaParser.parse(
        '''
{
  "schema_version": "2.0",
  "track_id": "ja-beginner",
  "language": "ja",
  "session_summary": "Starter Japanese phrase",
  "new_items": [
    {
      "canonical": "お会計お願いします",
      "display_chunk": "お会計お願いします",
      "translation": "Check, please",
      "pronunciation": "okaikei onegai shimasu",
      "category": "survival_phrase",
      "register": "polite",
      "initial_state": "unknown",
      "context_sentence": "すみません、お会計お願いします。",
      "cloze_card": {
        "prompt": "すみません、_____。",
        "answer": "お会計お願いします",
        "hint": "asking for the bill"
      }
    }
  ]
}
''',
        tracks: [enTrack, jaTrack],
        fallbackTrackId: jaTrack.id,
      ).delta!;
      await DeltaCommitService(db).commit(delta);

      final service = FsrsService(desiredRetention: 0.90, enableFuzzing: false);
      final queue = await db.fsrsDao.getDueQueue(jaTrack.id);
      final target = queue.single;
      expect(target.entry.state, 'unknown');

      // Again keeps unknown
      final againRes = await service.applyRating(
        db.fsrsDao,
        target,
        fsrs.Rating.again,
      );
      expect(againRes.updatedCard.fsrsState, 1);
      final afterAgain = await db.lexicalDao.findByCanonical(
        jaTrack.id,
        'お会計お願いします',
      );
      expect(afterAgain!.state, 'unknown');

      // Easy graduates to passive_recognized
      final easyRes = await service.applyRating(
        db.fsrsDao,
        ReviewQueueItem(card: againRes.updatedCard, entry: afterAgain),
        fsrs.Rating.easy,
      );
      expect(easyRes.updatedCard.fsrsState, 2);

      final graduated = await db.lexicalDao.findByCanonical(
        jaTrack.id,
        'お会計お願いします',
      );
      expect(graduated!.state, 'passive_recognized');

      final brief = await BriefBuilder(db).build(jaTrack);
      expect(brief.jsonPayload, contains('passive_targets'));
      expect(brief.jsonPayload, contains('お会計お願いします'));

      // Subsequent Easy review must NOT auto-promote to active_used
      await service.applyRating(
        db.fsrsDao,
        ReviewQueueItem(card: easyRes.updatedCard, entry: graduated),
        fsrs.Rating.easy,
      );
      final afterSecond = await db.lexicalDao.findByCanonical(
        jaTrack.id,
        'お会計お願いします',
      );
      expect(afterSecond!.state, 'passive_recognized');
    });

    test('unified queue promotes queued grammar rule to studying on first drill and never to applied', () async {
      final topicId = await db.grammarDao.upsertTopicManual(
        trackId: enTrack.id,
        title: 'Mixed Conditionals',
        canonicalOverride: 'mixed_conditionals',
        cefrLevel: 'B2',
        category: 'tense_aspect',
        state: 'queued',
        formula: 'If + past perf, would + V',
        summary: 'Past condition, present result.',
        contrastNote: '',
      );
      await db.grammarDao.addDrillCardIfAbsent(
        topicId: topicId,
        trackId: enTrack.id,
        exerciseType: 'cloze',
        prompt: 'If I had studied, I _____ fluently now.',
        cue: 'speak',
        answer: 'would speak',
        explanation: 'Present consequence.',
        dueAt: DateTime.now().toUtc().subtract(const Duration(minutes: 5)),
      );

      final grammarQueue = await db.grammarDao.getDueGrammarQueue(enTrack.id);
      expect(grammarQueue, hasLength(1));
      expect(grammarQueue.single.topic.state, 'queued');

      final service = FsrsService(desiredRetention: 0.90, enableFuzzing: false);
      final unified = UnifiedReviewSessionQueue(
        grammarQueue.map(GrammarReviewItem.new).toList(),
      );

      final againRes = await service.applyUnifiedRating(
        db.fsrsDao,
        db.grammarDao,
        unified.current!,
        fsrs.Rating.again,
      );
      expect(againRes.requeueIntraday, isTrue);
      unified.advance(
        updatedItem: againRes.updatedItem,
        requeueIntraday: againRes.requeueIntraday,
      );
      expect(unified.remainingCount, 1);

      final afterFirst =
          await db.grammarDao.findByCanonical(enTrack.id, 'mixed_conditionals');
      expect(afterFirst!.state, 'studying');

      final easyRes = await service.applyUnifiedRating(
        db.fsrsDao,
        db.grammarDao,
        unified.current!,
        fsrs.Rating.easy,
      );
      expect(easyRes.requeueIntraday, isFalse);
      unified.advance(
        updatedItem: easyRes.updatedItem,
        requeueIntraday: easyRes.requeueIntraday,
      );
      expect(unified.isEmpty, isTrue);

      final afterEasy =
          await db.grammarDao.findByCanonical(enTrack.id, 'mixed_conditionals');
      expect(afterEasy!.state, 'studying');

      final telemetry = await db.fsrsDao.computeTelemetry(enTrack.id);
      expect(telemetry.last14Days.last.reviews, greaterThanOrEqualTo(2));
      expect(telemetry.dueFsrsCount, 1); // 1 lexical card still due
    });
  });
}
