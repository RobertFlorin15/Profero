import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/data/db/daos/lexical_dao.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/data/db/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    LexicalEntries,
    EntryExamples,
    Sessions,
    StateTransitions,
    FsrsCards,
    FsrsReviewLogs,
    InboxItems,
    AppSettings,
  ],
  daos: [
    LexicalDao,
    FsrsDao,
    InboxDao,
    SettingsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  factory AppDatabase.open() {
    return AppDatabase(
      driftDatabase(name: 'profero'),
    );
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_fsrs_cards_due ON fsrs_cards (language, is_active, due_at)',
          );
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_fsrs_logs_review ON fsrs_review_logs (language, review_at)',
          );
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_transitions_state ON state_transitions (to_state, created_at)',
          );
          await customStatement(
            'CREATE INDEX IF NOT EXISTS idx_inbox_lang_proc ON inbox_items (language, is_processed)',
          );
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
        },
      );
}
