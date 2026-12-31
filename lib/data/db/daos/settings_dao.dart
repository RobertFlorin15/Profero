import 'package:drift/drift.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/tables.dart';

part 'settings_dao.g.dart';

abstract final class SettingKeys {
  static const String activeLang = 'active_lang';
  static const String desiredRetention = 'desired_retention';
  static const String dailyNewCap = 'daily_new_cap';
  static const String clipboardMode = 'clipboard_mode'; // 'smart' | 'always' | 'off'
  static const String lastBriefCopiedAt = 'last_brief_copied_at';
  static const String lastClipboardHash = 'last_clipboard_hash';
  static const String lastBackupAt = 'last_backup_at';
  static const String enSystemPrompt = 'en_system_prompt';
  static const String itSystemPrompt = 'it_system_prompt';
  static const String enColorMap = 'en_color_map';
  static const String itColorMap = 'it_color_map';
}

class ProferoSettings {
  const ProferoSettings({
    required this.activeLang,
    required this.desiredRetention,
    required this.dailyNewCap,
    required this.clipboardMode,
    required this.enSystemPrompt,
    required this.itSystemPrompt,
    required this.enColorMap,
    required this.itColorMap,
    this.lastBriefCopiedAt,
    this.lastClipboardHash,
    this.lastBackupAt,
  });

  final String activeLang;
  final double desiredRetention;
  final int dailyNewCap;
  final String clipboardMode; // 'smart' | 'always' | 'off'
  final String enSystemPrompt;
  final String itSystemPrompt;
  final Map<String, String> enColorMap;
  final Map<String, String> itColorMap;
  final DateTime? lastBriefCopiedAt;
  final String? lastClipboardHash;
  final DateTime? lastBackupAt;

  Map<String, String> colorMapFor(String lang) =>
      lang == 'it' ? itColorMap : enColorMap;

  String promptFor(String lang) =>
      lang == 'it' ? itSystemPrompt : enSystemPrompt;

  static ProferoSettings fromRawMap(Map<String, String> map) {
    return ProferoSettings(
      activeLang: map[SettingKeys.activeLang] == 'it' ? 'it' : 'en',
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
      enSystemPrompt: (map[SettingKeys.enSystemPrompt]?.trim().isNotEmpty ?? false)
          ? map[SettingKeys.enSystemPrompt]!
          : ProferoDefaults.defaultEnSystemPrompt,
      itSystemPrompt: (map[SettingKeys.itSystemPrompt]?.trim().isNotEmpty ?? false)
          ? map[SettingKeys.itSystemPrompt]!
          : ProferoDefaults.defaultItSystemPrompt,
      enColorMap: ProferoDefaults.decodeColorMap(
        map[SettingKeys.enColorMap],
        ProferoDefaults.defaultEnColorMap,
      ),
      itColorMap: ProferoDefaults.decodeColorMap(
        map[SettingKeys.itColorMap],
        ProferoDefaults.defaultItColorMap,
      ),
      lastBriefCopiedAt: DateTime.tryParse(map[SettingKeys.lastBriefCopiedAt] ?? ''),
      lastClipboardHash: map[SettingKeys.lastClipboardHash],
      lastBackupAt: DateTime.tryParse(map[SettingKeys.lastBackupAt] ?? ''),
    );
  }
}

class DbSummaryStats {
  const DbSummaryStats({
    required this.totalChunks,
    required this.totalInterferences,
    required this.totalInboxPending,
    required this.totalSessions,
  });

  final int totalChunks;
  final int totalInterferences;
  final int totalInboxPending;
  final int totalSessions;
}

@DriftAccessor(tables: [AppSettings, LexicalEntries, InboxItems, Sessions])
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

  Stream<DbSummaryStats> watchDbStats() {
    return customSelect(
      '''
      SELECT
        (SELECT COUNT(*) FROM lexical_entries) AS chunks,
        (SELECT COUNT(*) FROM lexical_entries WHERE is_interference = 1) AS traps,
        (SELECT COUNT(*) FROM inbox_items WHERE is_processed = 0) AS inbox_pending,
        (SELECT COUNT(*) FROM sessions) AS sess_count
      ''',
      readsFrom: {lexicalEntries, inboxItems, sessions},
    ).watchSingle().map(
          (row) => DbSummaryStats(
            totalChunks: row.read<int>('chunks'),
            totalInterferences: row.read<int>('traps'),
            totalInboxPending: row.read<int>('inbox_pending'),
            totalSessions: row.read<int>('sess_count'),
          ),
        );
  }
}
