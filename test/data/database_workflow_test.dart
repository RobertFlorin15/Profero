import 'dart:io';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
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

  test('enforces canonical dedup, never downgrades active_used, and archives inbox', () async {
    final inboxId = await db.inboxDao.insertSingle(
      const InboxInsertCandidate(
        language: 'en',
        text: 'He glossed over the inconvenient details.',
        bookTitle: 'The Remains of the Day',
        intent: 'Register Study',
        sourceType: 'readest_json',
        isSelected: true,
      ),
    );

    // First import: new passive item + archive inbox
    final d1 = DeltaParser.parse('''
{
  "schema_version": "1.0",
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
      "b2_original": "ignore an uncomfortable detail"
    }
  ]
}
''').delta!;
    final s1 = await committer.commit(d1);
    expect(s1.newItemsInserted, 1);
    expect(s1.inboxArchived, 1);
    expect(await db.inboxDao.watchPending('en').first, isEmpty);

    // Promote to active_used via LLM promotion
    final d2 = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "Activated gloss over",
  "promotions": [
    {
      "canonical": "gloss over [sth]",
      "user_example": "He glossed over the latency spike."
    }
  ]
}
''').delta!;
    await committer.annotateDedupStatus(d2);
    expect(d2.promotions.single.dedupStatus, DeltaDedupStatus.mergesExisting);
    final s2 = await committer.commit(d2);
    expect(s2.promotionsApplied, 1);

    // Re-importing as passive new_item must NOT downgrade active_used
    final d3 = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "en",
  "session_summary": "Duplicate re-import",
  "new_items": [
    {
      "canonical": "Gloss Over [sth]",
      "initial_state": "passive_recognized",
      "context_sentence": "Another example that glossed over key facts."
    }
  ]
}
''').delta!;
    await committer.annotateDedupStatus(d3);
    expect(d3.newItems.single.dedupStatus, DeltaDedupStatus.alreadyActive);
    final s3 = await committer.commit(d3);
    expect(s3.itemsMerged, 1);
    expect(s3.newItemsInserted, 0);

    final entry = await db.lexicalDao.findByCanonical('en', 'gloss over [sth]');
    expect(entry, isNotNull);
    expect(entry!.state, 'active_used');
    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    expect(detail!.examples.length, 3); // 2 context + 1 user_produced
  });

  test('RO->IT interference on existing entry records relapse and reactivates FSRS card', () async {
    final seedIt = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "it",
  "session_summary": "Reading import",
  "new_items": [
    {
      "canonical": "dipendere da [qlcs]",
      "category": "syntax",
      "initial_state": "passive_recognized",
      "context_sentence": "Tutto dipende da te."
    }
  ]
}
''').delta!;
    await committer.commit(seedIt);

    final relapse = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "it",
  "session_summary": "Voice trap caught",
  "interferences": [
    {
      "canonical": "dipendere da [qlcs]",
      "type": "preposition",
      "ro_source": "RO: a depinde de",
      "user_said": "*dipendere di",
      "natural_it": "dipendere da",
      "note": "Always da, never di."
    }
  ]
}
''').delta!;
    await committer.annotateDedupStatus(relapse);
    expect(
      relapse.interferences.single.dedupStatus,
      DeltaDedupStatus.interferenceRelapse,
    );
    final summary = await committer.commit(relapse);
    expect(summary.relapsesRecorded, 1);

    final entry = await db.lexicalDao.findByCanonical('it', 'dipendere da [qlcs]');
    expect(entry!.isInterference, isTrue);
    expect(entry.interferenceType, 'preposition');
    final card = await db.lexicalDao.getActiveCardForEntry(entry.id);
    expect(card!.accentKind, 'terra');
    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    expect(
      detail!.transitions.any((t) => t.reason == 'interference_relapse'),
      isTrue,
    );
  });

  test('BriefBuilder builds EN/IT payloads with stuck targets and traps', () async {
    await seedDemoData(db);
    final builder = BriefBuilder(db);
    final enBrief = await builder.build('en');
    expect(enBrief.passiveCount, greaterThan(0));
    expect(enBrief.highlightCount, 2);
    expect(enBrief.jsonPayload, contains('en_b2_to_c1'));

    final itBrief = await builder.build('it');
    expect(itBrief.interferenceCount, greaterThan(0));
    expect(itBrief.jsonPayload, contains('known_interferences'));
  });

  test('BackupService round-trips JSON snapshot and writes VACUUM INTO .db', () async {
    await seedDemoData(db);
    final backup = BackupService(db);
    final beforeStats = await db.settingsDao.watchDbStats().first;
    final snapshot = await backup.buildJsonSnapshot();

    await clearAllProferoData(db);
    final emptyStats = await db.settingsDao.watchDbStats().first;
    expect(emptyStats.totalChunks, 0);

    final restoredCount = await backup.restoreJsonSnapshot(snapshot);
    final afterStats = await db.settingsDao.watchDbStats().first;
    expect(restoredCount, beforeStats.totalChunks);
    expect(afterStats.totalChunks, beforeStats.totalChunks);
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

  test('new RO->IT interference stores reconstructed full sentence and mapped category', () async {
    final delta = DeltaParser.parse('''
{
  "schema_version": "1.0",
  "language": "it",
  "session_summary": "Falso amico caught",
  "interferences": [
    {
      "canonical": "rendersi conto di [qlcs]",
      "type": "falso_amico",
      "ro_source": "RO: a realiza",
      "user_said": "ho realizzato",
      "natural_it": "mi sono reso conto",
      "note": "Realizzare = creare/raggiungere; per capire si usa rendersi conto.",
      "cloze_card": {
        "prompt": "Solo ieri _____ dell'errore.",
        "answer": "mi sono reso conto",
        "hint": "non 'realizzato' (RO: a realiza)"
      }
    }
  ]
}
''').delta!;
    await committer.commit(delta);

    final entry = await db.lexicalDao.findByCanonical('it', 'rendersi conto di [qlcs]');
    expect(entry, isNotNull);
    expect(entry!.category, 'vocab_adult');

    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    expect(detail!.examples.single.sentence, "Solo ieri mi sono reso conto dell'errore.");
  });

  test('reconcileGraduatedUnknowns idempotently promotes pre-existing graduated unknowns', () async {
    final now = DateTime.now().toUtc();
    final entryId = await db.into(db.lexicalEntries).insert(
          LexicalEntriesCompanion.insert(
            language: 'en',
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
            language: 'en',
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

    final entry = await db.lexicalDao.findByCanonical('en', 'overhaul [sth]');
    expect(entry!.state, 'passive_recognized');

    final detail = await db.lexicalDao.watchEntryDetail(entry.id).first;
    final graduatedTransitions = detail!.transitions
        .where((t) => t.reason == 'fsrs_graduated')
        .toList();
    expect(graduatedTransitions.length, 1);
    expect(graduatedTransitions.single.fromState, 'unknown');
    expect(graduatedTransitions.single.toState, 'passive_recognized');
  });
}
