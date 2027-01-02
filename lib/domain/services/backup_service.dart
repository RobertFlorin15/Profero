import 'dart:convert';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';

class BackupService {
  BackupService(this._db);

  static const int backupVersion = 3;
  final AppDatabase _db;

  Future<String> buildJsonSnapshot() async {
    final tracks = await _db.select(_db.languageTracks).get();
    final entries = await _db.select(_db.lexicalEntries).get();
    final examples = await _db.select(_db.entryExamples).get();
    final sessions = await _db.select(_db.sessions).get();
    final transitions = await _db.select(_db.stateTransitions).get();
    final cards = await _db.select(_db.fsrsCards).get();
    final logs = await _db.select(_db.fsrsReviewLogs).get();
    final inbox = await _db.select(_db.inboxItems).get();
    final settings = await _db.select(_db.appSettings).get();
    final grammarTopics = await _db.select(_db.grammarTopics).get();
    final grammarExamples = await _db.select(_db.grammarExamples).get();
    final grammarCards = await _db.select(_db.grammarCards).get();
    final grammarLogs = await _db.select(_db.grammarReviewLogs).get();

    final payload = {
      'backup_version': backupVersion,
      'exported_at': DateTime.now().toUtc().toIso8601String(),
      'app': 'profero',
      'tables': {
        'language_tracks': tracks.map((e) => e.toJson()).toList(),
        'lexical_entries': entries.map((e) => e.toJson()).toList(),
        'entry_examples': examples.map((e) => e.toJson()).toList(),
        'sessions': sessions.map((e) => e.toJson()).toList(),
        'state_transitions': transitions.map((e) => e.toJson()).toList(),
        'fsrs_cards': cards.map((e) => e.toJson()).toList(),
        'fsrs_review_logs': logs.map((e) => e.toJson()).toList(),
        'inbox_items': inbox.map((e) => e.toJson()).toList(),
        'app_settings': settings.map((e) => e.toJson()).toList(),
        'grammar_topics': grammarTopics.map((e) => e.toJson()).toList(),
        'grammar_examples': grammarExamples.map((e) => e.toJson()).toList(),
        'grammar_cards': grammarCards.map((e) => e.toJson()).toList(),
        'grammar_review_logs': grammarLogs.map((e) => e.toJson()).toList(),
      },
    };

    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(payload);
  }

  Future<File> exportJsonBackupFile() async {
    final json = await buildJsonSnapshot();
    final dir = await getTemporaryDirectory();
    final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final file = File(p.join(dir.path, 'profero_backup_$stamp.json'));
    await file.writeAsString(json, flush: true);
    await _db.settingsDao.setValue(
      SettingKeys.lastBackupAt,
      DateTime.now().toUtc().toIso8601String(),
    );
    return file;
  }

  /// WAL-safe raw SQLite backup via `VACUUM INTO ?`.
  Future<File> exportSqliteDbFile({Directory? targetDir}) async {
    final dir = targetDir ?? await getTemporaryDirectory();
    final stamp = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final outFile = File(p.join(dir.path, 'profero_$stamp.db'));
    if (await outFile.exists()) {
      await outFile.delete();
    }
    final escaped = outFile.path.replaceAll("'", "''");
    await _db.customStatement("VACUUM INTO '$escaped'");
    await _db.settingsDao.setValue(
      SettingKeys.lastBackupAt,
      DateTime.now().toUtc().toIso8601String(),
    );
    return outFile;
  }

  /// Atomically restores a versioned JSON backup (v2 or v3) inside a single SQLite transaction.
  Future<int> restoreJsonSnapshot(String rawJson) async {
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map) {
      throw const FormatException('Backup file must be a JSON object.');
    }
    final map = Map<String, dynamic>.from(decoded);
    final version = map['backup_version'];
    if (version != 2 && version != backupVersion) {
      throw FormatException('Unsupported backup version: $version');
    }
    final rawTables = map['tables'];
    if (rawTables is! Map) {
      throw const FormatException('Backup is missing "tables" payload.');
    }
    final tables = Map<String, dynamic>.from(rawTables);

    List<Map<String, dynamic>> tableRows(String key) {
      final list = tables[key];
      if (list == null) return const [];
      if (list is! List) {
        throw FormatException('Invalid table list for "$key".');
      }
      return list
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }

    final tracks =
        tableRows('language_tracks').map(LanguageTrack.fromJson).toList();
    final entries =
        tableRows('lexical_entries').map(LexicalEntry.fromJson).toList();
    final examples =
        tableRows('entry_examples').map(EntryExample.fromJson).toList();
    final sessions = tableRows('sessions').map(Session.fromJson).toList();
    final transitions =
        tableRows('state_transitions').map(StateTransition.fromJson).toList();
    final cards = tableRows('fsrs_cards').map(FsrsCard.fromJson).toList();
    final logs =
        tableRows('fsrs_review_logs').map(FsrsReviewLog.fromJson).toList();
    final inbox = tableRows('inbox_items').map(InboxItem.fromJson).toList();
    final settings =
        tableRows('app_settings').map(AppSetting.fromJson).toList();
    final grammarTopics =
        tableRows('grammar_topics').map(GrammarTopic.fromJson).toList();
    final grammarExamples =
        tableRows('grammar_examples').map(GrammarExample.fromJson).toList();
    final grammarCards =
        tableRows('grammar_cards').map(GrammarCard.fromJson).toList();
    final grammarLogs =
        tableRows('grammar_review_logs').map(GrammarReviewLog.fromJson).toList();

    await _db.transaction(() async {
      await _db.customStatement('PRAGMA defer_foreign_keys = ON');
      await _db.delete(_db.grammarReviewLogs).go();
      await _db.delete(_db.grammarCards).go();
      await _db.delete(_db.grammarExamples).go();
      await _db.delete(_db.grammarTopics).go();
      await _db.delete(_db.fsrsReviewLogs).go();
      await _db.delete(_db.fsrsCards).go();
      await _db.delete(_db.stateTransitions).go();
      await _db.delete(_db.entryExamples).go();
      await _db.delete(_db.lexicalEntries).go();
      await _db.delete(_db.inboxItems).go();
      await _db.delete(_db.sessions).go();
      await _db.delete(_db.languageTracks).go();
      await _db.delete(_db.appSettings).go();

      await _db.batch((b) {
        b.insertAll(
          _db.languageTracks,
          tracks,
          mode: InsertMode.insertOrReplace,
        );
        b.insertAll(
          _db.lexicalEntries,
          entries,
          mode: InsertMode.insertOrReplace,
        );
        b.insertAll(
          _db.entryExamples,
          examples,
          mode: InsertMode.insertOrReplace,
        );
        b.insertAll(_db.sessions, sessions, mode: InsertMode.insertOrReplace);
        b.insertAll(
          _db.stateTransitions,
          transitions,
          mode: InsertMode.insertOrReplace,
        );
        b.insertAll(_db.fsrsCards, cards, mode: InsertMode.insertOrReplace);
        b.insertAll(
          _db.fsrsReviewLogs,
          logs,
          mode: InsertMode.insertOrReplace,
        );
        b.insertAll(_db.inboxItems, inbox, mode: InsertMode.insertOrReplace);
        b.insertAll(
          _db.appSettings,
          settings,
          mode: InsertMode.insertOrReplace,
        );
        if (grammarTopics.isNotEmpty) {
          b.insertAll(
            _db.grammarTopics,
            grammarTopics,
            mode: InsertMode.insertOrReplace,
          );
        }
        if (grammarExamples.isNotEmpty) {
          b.insertAll(
            _db.grammarExamples,
            grammarExamples,
            mode: InsertMode.insertOrReplace,
          );
        }
        if (grammarCards.isNotEmpty) {
          b.insertAll(
            _db.grammarCards,
            grammarCards,
            mode: InsertMode.insertOrReplace,
          );
        }
        if (grammarLogs.isNotEmpty) {
          b.insertAll(
            _db.grammarReviewLogs,
            grammarLogs,
            mode: InsertMode.insertOrReplace,
          );
        }
      });
    });

    return entries.length;
  }
}
