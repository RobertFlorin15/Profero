import 'package:drift/drift.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'settings_dao.g.dart';

abstract final class SettingKeys {
  static const String activeTrackId = 'active_track_id';
  static const String preferredLlm = 'preferred_llm'; // 'gemini' | 'chatgpt' | 'claude'
  static const String desiredRetention = 'desired_retention';
  static const String dailyNewCap = 'daily_new_cap';
  static const String clipboardMode = 'clipboard_mode'; // 'smart' | 'always' | 'off'
  static const String includePromptInBrief = 'include_prompt_in_brief'; // 'true' | 'false'
  static const String lastBriefCopiedAt = 'last_brief_copied_at';
  static const String lastClipboardHash = 'last_clipboard_hash';
  static const String lastBackupAt = 'last_backup_at';
}

class ProferoSettings {
  const ProferoSettings({
    this.activeTrackId,
    required this.preferredLlm,
    required this.desiredRetention,
    required this.dailyNewCap,
    required this.clipboardMode,
    required this.includePromptInBrief,
    this.lastBriefCopiedAt,
    this.lastClipboardHash,
    this.lastBackupAt,
  });

  final String? activeTrackId;
  final PreferredLlm preferredLlm;
  final double desiredRetention;
  final int dailyNewCap;
  final String clipboardMode; // 'smart' | 'always' | 'off'
  final bool includePromptInBrief;
  final DateTime? lastBriefCopiedAt;
  final String? lastClipboardHash;
  final DateTime? lastBackupAt;

  static ProferoSettings fromRawMap(Map<String, String> map) {
    final activeId = map[SettingKeys.activeTrackId]?.trim();
    return ProferoSettings(
      activeTrackId: (activeId != null && activeId.isNotEmpty) ? activeId : null,
      preferredLlm: PreferredLlm.fromDb(map[SettingKeys.preferredLlm]),
      desiredRetention:
          double.tryParse(map[SettingKeys.desiredRetention] ?? '')?.clamp(0.80, 0.97) ??
              0.90,
      dailyNewCap:
          int.tryParse(map[SettingKeys.dailyNewCap] ?? '')?.clamp(1, 50) ?? 10,
      clipboardMode: switch (map[SettingKeys.clipboardMode]) {
        'always' => 'always',
        'off' => 'off',
        _ => 'smart',
      },
      includePromptInBrief: map[SettingKeys.includePromptInBrief] == 'true',
      lastBriefCopiedAt: DateTime.tryParse(map[SettingKeys.lastBriefCopiedAt] ?? ''),
      lastClipboardHash: map[SettingKeys.lastClipboardHash],
      lastBackupAt: DateTime.tryParse(map[SettingKeys.lastBackupAt] ?? ''),
    );
  }
}

class DbSummaryStats {
  const DbSummaryStats({
    required this.totalTracks,
    required this.totalChunks,
    required this.totalInterferences,
    required this.totalInboxPending,
    required this.totalSessions,
    this.totalGrammarTopics = 0,
  });

  final int totalTracks;
  final int totalChunks;
  final int totalInterferences;
  final int totalInboxPending;
  final int totalSessions;
  final int totalGrammarTopics;
}

@DriftAccessor(
  tables: [
    AppSettings,
    LanguageTracks,
    LexicalEntries,
    InboxItems,
    Sessions,
    GrammarTopics,
  ],
)
class SettingsDao extends DatabaseAccessor<AppDatabase> with _$SettingsDaoMixin {
  SettingsDao(super.db);

  Stream<ProferoSettings> watchSettings() {
    return select(appSettings).watch().map((rows) {
      final map = {for (final r in rows) r.key: r.value};
      return ProferoSettings.fromRawMap(map);
    });
  }

  Future<ProferoSettings> getSettings() async {
    final rows = await select(appSettings).get();
    final map = {for (final r in rows) r.key: r.value};
    return ProferoSettings.fromRawMap(map);
  }

  Future<void> setValue(String key, String value) {
    return into(appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(key: key, value: value),
    );
  }

  Future<void> deleteKey(String key) {
    return (delete(appSettings)..where((t) => t.key.equals(key))).go();
  }

  Stream<DbSummaryStats> watchDbStats() {
    return customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM language_tracks) AS tracks,
        (SELECT COUNT(*) FROM lexical_entries) AS chunks,
        (SELECT COUNT(*) FROM lexical_entries WHERE is_interference = 1) AS traps,
        (SELECT COUNT(*) FROM inbox_items WHERE is_processed = 0) AS inbox_pending,
        (SELECT COUNT(*) FROM sessions) AS sess_count,
        (SELECT COUNT(*) FROM grammar_topics) AS grammar_count
      ''',
      readsFrom: {
        languageTracks,
        lexicalEntries,
        inboxItems,
        sessions,
        grammarTopics,
      },
    ).watchSingle().map(
          (row) => DbSummaryStats(
            totalTracks: row.read<int>('tracks'),
            totalChunks: row.read<int>('chunks'),
            totalInterferences: row.read<int>('traps'),
            totalInboxPending: row.read<int>('inbox_pending'),
            totalSessions: row.read<int>('sess_count'),
            totalGrammarTopics: row.read<int>('grammar_count'),
          ),
        );
  }
}
