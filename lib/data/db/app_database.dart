import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/data/db/daos/grammar_dao.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/data/db/daos/lexical_dao.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/data/db/daos/tracks_dao.dart';
import 'package:profero/data/db/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    LanguageTracks,
    LexicalEntries,
    EntryExamples,
    Sessions,
    StateTransitions,
    FsrsCards,
    FsrsReviewLogs,
    InboxItems,
    AppSettings,
    GrammarTopics,
    GrammarExamples,
    GrammarCards,
    GrammarReviewLogs,
  ],
  daos: [
    TracksDao,
    LexicalDao,
    FsrsDao,
    GrammarDao,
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
  int get schemaVersion => 3;

  Future<void> _createIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_fsrs_cards_due ON fsrs_cards (track_id, is_active, due_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_fsrs_logs_review ON fsrs_review_logs (track_id, review_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_transitions_state ON state_transitions (to_state, created_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_inbox_track_proc ON inbox_items (track_id, is_processed)',
    );
    await _createGrammarIndexes();
  }

  Future<void> _createGrammarIndexes() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_grammar_cards_due ON grammar_cards (track_id, is_active, due_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_grammar_logs_review ON grammar_review_logs (track_id, review_at)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_grammar_topics_track ON grammar_topics (track_id, state)',
    );
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // Clean reset for legacy pre-v2 databases.
            await customStatement('PRAGMA foreign_keys = OFF');
            for (final table in const [
              'grammar_review_logs',
              'grammar_cards',
              'grammar_examples',
              'grammar_topics',
              'fsrs_review_logs',
              'fsrs_cards',
              'state_transitions',
              'entry_examples',
              'lexical_entries',
              'inbox_items',
              'sessions',
              'app_settings',
              'language_tracks',
            ]) {
              await customStatement('DROP TABLE IF EXISTS $table');
            }
            await m.createAll();
            await _createIndexes();
            await customStatement('PRAGMA foreign_keys = ON');
          } else if (from < 3) {
            // Non-destructive additive migration v2 -> v3.
            await m.createTable(grammarTopics);
            await m.createTable(grammarExamples);
            await m.createTable(grammarCards);
            await m.createTable(grammarReviewLogs);
            await _createGrammarIndexes();
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
          await reconcileGraduatedUnknowns();
        },
      );

  /// Idempotently graduates any `unknown` entries whose active FSRS card has
  /// already graduated into Review (`fsrs_state = 2`).
  Future<void> reconcileGraduatedUnknowns() async {
    await customStatement('''
      INSERT INTO state_transitions (entry_id, from_state, to_state, reason, created_at)
      SELECT le.id, 'unknown', 'passive_recognized', 'fsrs_graduated',
             COALESCE(fc.last_review_at, le.updated_at)
      FROM lexical_entries le
      INNER JOIN fsrs_cards fc ON fc.entry_id = le.id AND fc.is_active = 1
      WHERE le.state = 'unknown' AND fc.fsrs_state = 2
    ''');
    await customStatement('''
      UPDATE lexical_entries
      SET state = 'passive_recognized',
          state_changed_at = COALESCE(
            (SELECT fc.last_review_at FROM fsrs_cards fc
             WHERE fc.entry_id = lexical_entries.id AND fc.is_active = 1 LIMIT 1),
            state_changed_at
          ),
          updated_at = COALESCE(
            (SELECT fc.last_review_at FROM fsrs_cards fc
             WHERE fc.entry_id = lexical_entries.id AND fc.is_active = 1 LIMIT 1),
            updated_at
          )
      WHERE state = 'unknown'
        AND EXISTS (
          SELECT 1 FROM fsrs_cards fc
          WHERE fc.entry_id = lexical_entries.id AND fc.is_active = 1 AND fc.fsrs_state = 2
        )
    ''');
  }
}
