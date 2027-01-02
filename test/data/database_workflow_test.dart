import 'dart:io';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/domain/models/delta_models.dart';
import 'package:profero/domain/services/backup_service.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/domain/services/delta_commit_service.dart';
import 'package:profero/domain/services/delta_parser.dart';

void main() {
  late AppDatabase db;
  late DeltaCommitService committer;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    committer = DeltaCommitService(db);
  });

  tearDown(() async => db.close());

  test('TracksDao supports CRUD, cascade delete, and active track fallback', () async {
    final t1 = await db.tracksDao.createTrack(
      targetLangCode: 'en',
      targetLangName: 'English',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.levelUp,
      currentLevel: 'B2',
      targetLevel: 'C1',
    );
    final t2 = await db.tracksDao.createTrack(
      targetLangCode: 'es',
      targetLangName: 'Spanish',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.reactivation,
      currentLevel: 'Rusty',
      targetLevel: 'Fluent',
      trackInterference: true,
      interferenceLangCode: 'en',
      interferenceLangName: 'English',
    );

    await db.inboxDao.insertSingle(
      InboxInsertCandidate(
        trackId: t2.id,
        text: 'Me estoy dando cuenta de que es diferente.',
        sourceTitle: 'Podcast',
        intent: 'Core Vocab',
        sourceType: 'manual',
      ),
    );
    expect(await db.inboxDao.watchPendingCount(t2.id).first, 1);

    final fallback = await db.tracksDao.deleteTrack(t2.id);
    expect(fallback, t1.id);
    expect(await db.tracksDao.getAllTracks(), hasLength(1));
    expect(await db.inboxDao.watchPendingCount(t2.id).first, 0);

    final emptyFallback = await db.tracksDao.deleteTrack(t1.id);
    expect(emptyFallback, isNull);
    expect(await db.tracksDao.getAllTracks(), isEmpty);
  });

  test('enforces canonical dedup per track, never downgrades active_used, and archives inbox', () async {
    final enTrack = await db.tracksDao.createTrack(
      idOverride: 'en-level_up',
      targetLangCode: 'en',
      targetLangName: 'English',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.levelUp,
      currentLevel: 'B2',
      targetLevel: 'C1',
    );
    final inboxId = await db.inboxDao.insertSingle(
      InboxInsertCandidate(
        trackId: enTrack.id,
        text: 'He glossed over the inconvenient details.',
        sourceTitle: 'The Remains of the Day',
        intent: 'Register Study',
        sourceType: 'readest_json',
        isSelected: true,
      ),
    );

    final d1 = DeltaParser.parse(
      '''
{
  "schema_version": "2.0",
  "track_id": "en-level_up",
  "language": "en",
  "session_summary": "Initial import",
  "processed_inbox_ids": ["$inboxId"],
  "new_items": [
    {
      "canonical": "gloss over [sth]",
      "category": "register_upgrade",
      "register": "neutral",
      "initial_state": "passive_recognized",
      "context_sentence": "The report glossed over churn.",
      "base_phrasing": "ignore an uncomfortable detail"
    }
  ]
}
''',
      tracks: [enTrack],
      fallbackTrackId: enTrack.id,
    ).delta!;
    final s1 = await committer.commit(d1);
    expect(s1.newItemsInserted, 1);
    expect(s1.inboxArchived, 1);
    expect(await db.inboxDao.watchPending(enTrack.id).first, isEmpty);

    // Promote to active_used
    final d2 = DeltaParser.parse(
      '''
{
  "schema_version": "2.0",
  "track_id": "en-level_up",
  "session_summary": "Activated gloss over",
  "promotions": [
    {
      "canonical": "gloss over [sth]",
      "user_example": "He glossed over the latency spike."
    }
  ]
}
''',
      tracks: [enTrack],
      fallbackTrackId: enTrack.id,
    ).delta!;
    await committer.annotateDedupStatus(d2);
    expect(d2.promotions.single.dedupStatus, DeltaDedupStatus.mergesExisting);
    final s2 = await committer.commit(d2);
    expect(s2.promotionsApplied, 1);

    // Re-import as passive must NOT downgrade active_used
    final d3 = DeltaParser.parse(
      '''
{
  "schema_version": "2.0",
  "track_id": "en-level_up",
  "session_summary": "Duplicate re-import",
  "new_items": [
    {
      "canonical": "Gloss Over [sth]",
      "initial_state": "passive_recognized",
      "context_sentence": "Another example that glossed over key facts."
    }
  ]
}
''',
      tracks: [enTrack],
      fallbackTrackId: enTrack.id,
    ).delta!;
    await committer.annotateDedupStatus(d3);
    expect(d3.newItems.single.dedupStatus, DeltaDedupStatus.alreadyActive);
    final s3 = await committer.commit(d3);
    expect(s3.itemsMerged, 1);
    expect(s3.newItemsInserted, 0);

    final entry =
        await db.lexicalDao.findByCanonical(enTrack.id, 'gloss over [sth]');
    expect(entry, isNotNull);
    expect(entry!.state, 'active_used');
    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    expect(detail!.examples.length, 3);
  });

  test('non-RO interference (EN -> ES) records relapse and reactivates FSRS card', () async {
    final esTrack = await db.tracksDao.createTrack(
      idOverride: 'es-reactivation',
      targetLangCode: 'es',
      targetLangName: 'Spanish',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.reactivation,
      currentLevel: 'Rusty',
      targetLevel: 'Fluent',
      trackInterference: true,
      interferenceLangCode: 'en',
      interferenceLangName: 'English',
    );

    final seedEs = DeltaParser.parse(
      '''
{
  "schema_version": "2.0",
  "track_id": "es-reactivation",
  "language": "es",
  "session_summary": "Initial import",
  "new_items": [
    {
      "canonical": "darse cuenta de [algo]",
      "category": "core_vocab",
      "initial_state": "passive_recognized",
      "context_sentence": "Me di cuenta del error."
    }
  ]
}
''',
      tracks: [esTrack],
      fallbackTrackId: esTrack.id,
    ).delta!;
    await committer.commit(seedEs);

    final relapse = DeltaParser.parse(
      '''
{
  "schema_version": "2.0",
  "track_id": "es-reactivation",
  "language": "es",
  "session_summary": "Transfer caught",
  "interferences": [
    {
      "canonical": "darse cuenta de [algo]",
      "type": "false_friend",
      "source_transfer": "EN: realize",
      "user_said": "*realicé que",
      "natural_target": "me di cuenta de que",
      "note": "Realizar = accomplish; mental realization is darse cuenta de."
    }
  ]
}
''',
      tracks: [esTrack],
      fallbackTrackId: esTrack.id,
    ).delta!;
    await committer.annotateDedupStatus(relapse);
    expect(
      relapse.interferences.single.dedupStatus,
      DeltaDedupStatus.interferenceRelapse,
    );
    final summary = await committer.commit(relapse);
    expect(summary.relapsesRecorded, 1);

    final entry = await db.lexicalDao
        .findByCanonical(esTrack.id, 'darse cuenta de [algo]');
    expect(entry!.isInterference, isTrue);
    expect(entry.interferenceType, 'false_friend');
    expect(entry.sourceTransfer, 'EN: realize');
    final card = await db.lexicalDao.getActiveCardForEntry(entry.id);
    expect(card!.accentKind, 'terra');
    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    expect(
      detail!.transitions.any((t) => t.reason == 'interference_relapse'),
      isTrue,
    );
  });

  test('BriefBuilder builds Schema v2.1 briefs with focus_topics and active_grammar_targets', () async {
    final koTrack = await db.tracksDao.createTrack(
      idOverride: 'ko-beginner',
      targetLangCode: 'ko',
      targetLangName: 'Korean',
      nativeLangCode: 'en',
      nativeLangName: 'English',
      scenario: LearningScenario.beginner,
      currentLevel: 'A0',
      targetLevel: 'A2',
      usesNonLatinScript: true,
      focusTopics: const ['Ordering food & cafes', 'Greetings'],
    );
    await db.grammarDao.upsertTopicManual(
      trackId: koTrack.id,
      title: 'Polite Ending -아/어요',
      canonicalOverride: 'polite_a_eo_yo',
      cefrLevel: 'A1',
      category: 'politeness',
      state: 'studying',
      formula: 'V-stem + 아/어요',
      summary: 'Standard polite present ending.',
      contrastNote: '',
    );

    final builder = BriefBuilder(db);
    final brief = await builder.build(
      koTrack,
      selectedTopics: const ['Ordering food & cafes'],
      customGoal: 'Polite requests at a bakery',
    );
    expect(brief.captureCount, 0);
    expect(brief.topicCount, 2);
    expect(brief.grammarTargetCount, 1);
    expect(brief.jsonPayload, contains('"schema_version": "2.1"'));
    expect(brief.jsonPayload, contains('"track_id": "ko-beginner"'));
    expect(brief.jsonPayload, contains('active_grammar_targets'));
    expect(brief.jsonPayload, contains('polite_a_eo_yo'));
    expect(brief.jsonPayload, contains('Polite requests at a bakery'));
    expect(brief.jsonPayload, isNot(contains('known_interferences')));
  });

  test('BackupService v3 round-trips grammar tables and writes VACUUM INTO .db', () async {
    await seedDemoData(db);
    final backup = BackupService(db);
    final beforeStats = await db.settingsDao.watchDbStats().first;
    expect(beforeStats.totalTracks, 3);
    expect(beforeStats.totalGrammarTopics, greaterThanOrEqualTo(9));
    final snapshot = await backup.buildJsonSnapshot();
    expect(snapshot, contains('"backup_version": 3'));
    expect(snapshot, contains('"grammar_topics"'));

    await clearAllProferoData(db);
    final emptyStats = await db.settingsDao.watchDbStats().first;
    expect(emptyStats.totalTracks, 0);
    expect(emptyStats.totalChunks, 0);
    expect(emptyStats.totalGrammarTopics, 0);

    final restoredCount = await backup.restoreJsonSnapshot(snapshot);
    final afterStats = await db.settingsDao.watchDbStats().first;
    expect(restoredCount, beforeStats.totalChunks);
    expect(afterStats.totalTracks, 3);
    expect(afterStats.totalChunks, beforeStats.totalChunks);
    expect(afterStats.totalGrammarTopics, beforeStats.totalGrammarTopics);
    expect(afterStats.totalInterferences, beforeStats.totalInterferences);
    expect(afterStats.totalInboxPending, beforeStats.totalInboxPending);

    final tmpDir = await Directory.systemTemp.createTemp('profero_db_test_');
    try {
      final dbFile = await backup.exportSqliteDbFile(targetDir: tmpDir);
      expect(await dbFile.exists(), isTrue);
      expect(await dbFile.length(), greaterThan(4096));
    } finally {
      await tmpDir.delete(recursive: true);
    }
  });

  test('Grammar delta commit upserts, deduplicates drills, and never downgrades applied', () async {
    final itTrack = await db.tracksDao.createTrack(
      idOverride: 'it-reactivation',
      targetLangCode: 'it',
      targetLangName: 'Italian',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.reactivation,
      currentLevel: 'Rusty',
      targetLevel: 'Fluent',
      trackInterference: true,
    );

    final d1 = DeltaParser.parse(
      '''
{
  "schema_version": "2.1",
  "track_id": "it-reactivation",
  "grammar_updates": [
    {
      "canonical": "congiuntivo_presente",
      "title": "Congiuntivo Presente",
      "cefr_level": "B1",
      "category": "mood_voice",
      "state": "studying",
      "formula": "che + -i/-a",
      "examples": [
        {
          "kind": "contrast",
          "sentence": "Credo che sia vero.",
          "wrong_sentence": "Credo che è vero."
        }
      ],
      "drill_cards": [
        {
          "exercise_type": "conjugate",
          "prompt": "Credo che _____ (essere) vero.",
          "cue": "essere",
          "answer": "sia",
          "explanation": "Opinion verb."
        }
      ]
    }
  ]
}
''',
      tracks: [itTrack],
      fallbackTrackId: itTrack.id,
    ).delta!;
    final s1 = await committer.commit(d1);
    expect(s1.grammarTopicsInserted, 1);
    expect(s1.grammarDrillsAdded, 1);

    // Promote to applied
    final promo = DeltaParser.parse(
      '''
{
  "schema_version": "2.1",
  "track_id": "it-reactivation",
  "grammar_promotions": [
    {
      "canonical": "congiuntivo_presente",
      "user_example": "Penso che tu abbia ragione."
    }
  ]
}
''',
      tracks: [itTrack],
      fallbackTrackId: itTrack.id,
    ).delta!;
    await committer.commit(promo);

    // Re-import as queued with duplicate drill must NOT downgrade applied or duplicate drill
    final d2 = DeltaParser.parse(
      '''
{
  "schema_version": "2.1",
  "track_id": "it-reactivation",
  "grammar_updates": [
    {
      "canonical": "congiuntivo_presente",
      "title": "Congiuntivo Presente",
      "state": "queued",
      "drill_cards": [
        {
          "exercise_type": "conjugate",
          "prompt": "Credo che _____ (essere) vero.",
          "cue": "essere",
          "answer": "sia"
        }
      ]
    }
  ]
}
''',
      tracks: [itTrack],
      fallbackTrackId: itTrack.id,
    ).delta!;
    await committer.annotateDedupStatus(d2);
    expect(d2.grammarUpdates.single.dedupStatus, DeltaDedupStatus.alreadyActive);
    final s2 = await committer.commit(d2);
    expect(s2.grammarTopicsMerged, 1);
    expect(s2.grammarDrillsAdded, 0);

    final topic =
        await db.grammarDao.findByCanonical(itTrack.id, 'congiuntivo_presente');
    expect(topic!.state, 'applied');
    final detail = await db.grammarDao.watchTopicDetail(topic.id).first;
    expect(detail!.cards, hasLength(1));
    expect(detail.examples, hasLength(2));
  });

  test('non-destructive SQLite migration v2 -> v3 preserves existing tracks and entries', () async {
    final tmpDir = await Directory.systemTemp.createTemp('profero_mig_v2_v3_');
    final dbFile = File('${tmpDir.path}/profero_v2.db');
    try {
      // Create a genuine v2 database using Drift schema with only v2 tables,
      // then stamp PRAGMA user_version = 2 and drop grammar tables.
      final seedDb = AppDatabase(NativeDatabase(dbFile));
      final track = await seedDb.tracksDao.createTrack(
        idOverride: 'it-reactivation',
        targetLangCode: 'it',
        targetLangName: 'Italian',
        nativeLangCode: 'ro',
        nativeLangName: 'Romanian',
        scenario: LearningScenario.reactivation,
        currentLevel: 'Rusty',
        targetLevel: 'Fluent',
      );
      final now = DateTime.now().toUtc();
      await seedDb.into(seedDb.lexicalEntries).insert(
            LexicalEntriesCompanion.insert(
              trackId: track.id,
              canonical: 'dipendere da [qlcs]',
              displayChunk: 'dipendere da [qlcs]',
              category: 'syntax',
              createdAt: now,
              updatedAt: now,
              stateChangedAt: now,
            ),
          );
      await seedDb.customStatement('DROP TABLE grammar_review_logs');
      await seedDb.customStatement('DROP TABLE grammar_cards');
      await seedDb.customStatement('DROP TABLE grammar_examples');
      await seedDb.customStatement('DROP TABLE grammar_topics');
      await seedDb.customStatement('PRAGMA user_version = 2');
      await seedDb.close();

      // Re-open with v3 AppDatabase — should run additive migration v2 -> v3
      final upgradedDb = AppDatabase(NativeDatabase(dbFile));
      final tracksAfter = await upgradedDb.tracksDao.getAllTracks();
      expect(tracksAfter, hasLength(1));
      expect(tracksAfter.single.id, 'it-reactivation');

      final entryAfter = await upgradedDb.lexicalDao
          .findByCanonical('it-reactivation', 'dipendere da [qlcs]');
      expect(entryAfter, isNotNull);

      final counts = await upgradedDb.grammarDao.computeCounts('it-reactivation');
      expect(counts.all, 0);

      // Verify new grammar tables accept writes immediately
      await upgradedDb.grammarDao.upsertTopicManual(
        trackId: 'it-reactivation',
        title: 'Congiuntivo Presente',
        cefrLevel: 'B1',
        category: 'mood_voice',
        state: 'queued',
        formula: 'che + -i/-a',
        summary: 'Opinion trigger.',
        contrastNote: '',
      );
      expect(
        (await upgradedDb.grammarDao.computeCounts('it-reactivation')).all,
        1,
      );
      await upgradedDb.close();
    } finally {
      await tmpDir.delete(recursive: true);
    }
  });

  test('reconcileGraduatedUnknowns idempotently promotes pre-existing graduated unknowns', () async {
    final track = await db.tracksDao.createTrack(
      idOverride: 'en-level_up',
      targetLangCode: 'en',
      targetLangName: 'English',
      nativeLangCode: 'ro',
      nativeLangName: 'Romanian',
      scenario: LearningScenario.levelUp,
      currentLevel: 'B2',
      targetLevel: 'C1',
    );
    final now = DateTime.now().toUtc();
    final entryId = await db.into(db.lexicalEntries).insert(
          LexicalEntriesCompanion.insert(
            trackId: track.id,
            canonical: 'overhaul [sth]',
            displayChunk: 'overhaul the file manager',
            category: 'collocation',
            state: const Value('unknown'),
            createdAt: now,
            updatedAt: now,
            stateChangedAt: now,
          ),
        );
    await db.into(db.fsrsCards).insert(
          FsrsCardsCompanion.insert(
            entryId: entryId,
            trackId: track.id,
            prompt: 'We plan to _____ this quarter.',
            answer: 'overhaul the file manager',
            fsrsState: const Value(2),
            dueAt: now.add(const Duration(days: 1)),
            lastReviewAt: Value(now),
            reviewCount: const Value(2),
          ),
        );

    await db.reconcileGraduatedUnknowns();
    await db.reconcileGraduatedUnknowns();

    final entry =
        await db.lexicalDao.findByCanonical(track.id, 'overhaul [sth]');
    expect(entry!.state, 'passive_recognized');

    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    final graduatedTransitions = detail!.transitions
        .where((t) => t.reason == 'fsrs_graduated')
        .toList();
    expect(graduatedTransitions.length, 1);
  });
}
