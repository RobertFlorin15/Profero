import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  Future<void> _copyPrompt(
    BuildContext context,
    String label,
    String text,
  ) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    showProferoToast(
      context,
      title: '$label copied',
      subtitle: 'Paste into your Gemini Gem instructions.',
    );
  }

  Future<void> _editPrompt(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required String settingKey,
    required String current,
    required String fallback,
  }) async {
    final ctrl = TextEditingController(text: current);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => ProferoSheetFrame(
        title: title,
        closeLabel: 'Cancel',
        maxHeightFactor: 0.90,
        footer: Row(
          children: [
            Expanded(
              child: ProferoSecondaryButton(
                label: 'Reset Default',
                onPressed: () {
                  ctrl.text = fallback;
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ProferoPrimaryButton(
                label: 'Save Prompt',
                onPressed: () async {
                  await ref
                      .read(databaseProvider)
                      .settingsDao
                      .setValue(settingKey, ctrl.text.trim());
                  if (ctx.mounted) Navigator.of(ctx).pop();
                },
              ),
            ),
          ],
        ),
        child: TextField(
          controller: ctrl,
          maxLines: 18,
          style: ProferoText.mono(
            size: 10.5,
            height: 1.5,
            color: ProferoColors.textProse,
          ),
        ),
      ),
    );
    ctrl.dispose();
  }

  Future<void> _editColorMap(
    BuildContext context,
    WidgetRef ref,
    String lang,
    Map<String, String> currentMap,
  ) async {
    final working = Map<String, String>.from(currentMap);
    final options =
        lang == 'it' ? ProferoDefaults.itIntentOptions : ProferoDefaults.enIntentOptions;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => ProferoSheetFrame(
          title: 'READEST COLOR MAPPING · ${lang.toUpperCase()}',
          footer: ProferoPrimaryButton(
            label: 'Save Mapping',
            onPressed: () async {
              final key =
                  lang == 'it' ? SettingKeys.itColorMap : SettingKeys.enColorMap;
              await ref
                  .read(databaseProvider)
                  .settingsDao
                  .setValue(key, ProferoDefaults.encodeColorMap(working));
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: ProferoDefaults.supportedColors.map((color) {
              final activeIntent = working[color] ?? options.first;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ProferoRadii.pill),
                        border: Border.all(color: ProferoColors.strongBorder),
                      ),
                      child: Text(
                        color.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.9,
                          color: ProferoColors.textProse,
                        ),
                      ),
                    ),
                    DropdownButton<String>(
                      value: options.contains(activeIntent)
                          ? activeIntent
                          : options.first,
                      dropdownColor: ProferoColors.surface,
                      underline: const SizedBox.shrink(),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: ProferoColors.textPrimary,
                      ),
                      items: options
                          .map(
                            (opt) => DropdownMenuItem(
                              value: opt,
                              child: Text(opt),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setSheetState(() => working[color] = v);
                        }
                      },
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Future<void> _exportJson(BuildContext context, WidgetRef ref) async {
    try {
      final file = await ref.read(backupServiceProvider).exportJsonBackupFile();
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Profero JSON Backup',
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      showProferoToast(
        context,
        title: 'Export failed',
        subtitle: e.toString(),
      );
    }
  }

  Future<void> _exportSqlite(BuildContext context, WidgetRef ref) async {
    try {
      final file = await ref.read(backupServiceProvider).exportSqliteDbFile();
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Profero SQLite Database',
        ),
      );
    } catch (e) {
      if (!context.mounted) return;
      showProferoToast(
        context,
        title: 'Database export failed',
        subtitle: e.toString(),
      );
    }
  }

  Future<void> _restoreJson(BuildContext context, WidgetRef ref) async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['json'],
      );
      if (files.isEmpty || files.first.path == null) return;
      final raw = await File(files.first.path!).readAsString();
      final count =
          await ref.read(backupServiceProvider).restoreJsonSnapshot(raw);
      if (!context.mounted) return;
      showProferoToast(
        context,
        title: 'Backup restored',
        subtitle: '$count lexical entries recovered.',
      );
    } catch (e) {
      if (!context.mounted) return;
      showProferoToast(
        context,
        title: 'Restore failed',
        subtitle: e.toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsStreamProvider).value ??
        ProferoSettings.fromRawMap(const {});
    final lang = ref.watch(activeLanguageProvider);
    final stats = ref.watch(dbSummaryStatsProvider).value;
    final colorMap = settings.colorMapFor(lang);
    final lastBackupLabel = settings.lastBackupAt != null
        ? DateFormat('MMM dd, HH:mm').format(settings.lastBackupAt!.toLocal())
        : 'Never';

    return Scaffold(
      backgroundColor: ProferoColors.amoled,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    behavior: HitTestBehavior.opaque,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ProferoColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const Text('SETTINGS', style: ProferoText.microLabel),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: ProferoColors.surface,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(color: ProferoColors.hairline),
                    ),
                    child: Text(
                      'v1.0',
                      style: ProferoText.mono(
                        size: 10,
                        color: ProferoColors.textProse,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 4, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // System Prompts
                    const _SectionHead(label: 'LLM SYSTEM PROMPTS'),
                    _SettingsCard(
                      children: [
                        _SettingsRow(
                          title: 'English B2 → C1 Tutor',
                          subtitle: 'Register diffs · JSON schema v1.0',
                          onTap: () => _editPrompt(
                            context,
                            ref,
                            title: 'EDIT EN SYSTEM PROMPT',
                            settingKey: SettingKeys.enSystemPrompt,
                            current: settings.enSystemPrompt,
                            fallback: ProferoDefaults.defaultEnSystemPrompt,
                          ),
                          trailing: ProferoInlineButton(
                            label: 'Copy',
                            onPressed: () => _copyPrompt(
                              context,
                              'EN System Prompt',
                              settings.enSystemPrompt,
                            ),
                          ),
                        ),
                        _SettingsRow(
                          title: 'Italian Reactivation + RO → IT',
                          subtitle: 'Congiuntivo · RO trap detection',
                          last: true,
                          onTap: () => _editPrompt(
                            context,
                            ref,
                            title: 'EDIT IT SYSTEM PROMPT',
                            settingKey: SettingKeys.itSystemPrompt,
                            current: settings.itSystemPrompt,
                            fallback: ProferoDefaults.defaultItSystemPrompt,
                          ),
                          trailing: ProferoInlineButton(
                            label: 'Copy',
                            onPressed: () => _copyPrompt(
                              context,
                              'IT System Prompt',
                              settings.itSystemPrompt,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Readest Color Mapping
                    _SectionHead(
                      label: 'READEST COLOR MAPPING (${lang.toUpperCase()})',
                      trailing: GestureDetector(
                        onTap: () =>
                            _editColorMap(context, ref, lang, colorMap),
                        child: const Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    _SettingsCard(
                      children: ['yellow', 'blue', 'red'].map((c) {
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            border: c == 'red'
                                ? null
                                : const Border(
                                    bottom: BorderSide(
                                      color: ProferoColors.subtleBorder,
                                    ),
                                  ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        ProferoRadii.pill,
                                      ),
                                      border: Border.all(
                                        color: ProferoColors.strongBorder,
                                      ),
                                    ),
                                    child: Text(
                                      c.toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.9,
                                        color: ProferoColors.textProse,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    '→',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: ProferoColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                colorMap[c] ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ProferoColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    // FSRS & Capture
                    const _SectionHead(label: 'FSRS & CAPTURE'),
                    _SettingsCard(
                      children: [
                        _SettingsRow(
                          title: 'Target Retention',
                          subtitle: 'Tap to cycle 0.85 / 0.90 / 0.93',
                          trailing: GestureDetector(
                            onTap: () {
                              final next = settings.desiredRetention < 0.88
                                  ? 0.90
                                  : settings.desiredRetention < 0.92
                                      ? 0.93
                                      : 0.85;
                              ref.read(databaseProvider).settingsDao.setValue(
                                    SettingKeys.desiredRetention,
                                    next.toStringAsFixed(2),
                                  );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: ProferoColors.amoled,
                                borderRadius:
                                    BorderRadius.circular(ProferoRadii.pill),
                                border:
                                    Border.all(color: ProferoColors.hairline),
                              ),
                              child: Text(
                                settings.desiredRetention.toStringAsFixed(2),
                                style: ProferoText.mono(
                                  size: 11,
                                  color: ProferoColors.textPrimary,
                                  tabularFigures: true,
                                ),
                              ),
                            ),
                          ),
                        ),
                        _SettingsRow(
                          title: 'Daily New Card Cap',
                          subtitle: 'Per language · tap to cycle 5 / 10 / 20',
                          trailing: GestureDetector(
                            onTap: () {
                              final next = settings.dailyNewCap < 10
                                  ? 10
                                  : settings.dailyNewCap < 20
                                      ? 20
                                      : 5;
                              ref.read(databaseProvider).settingsDao.setValue(
                                    SettingKeys.dailyNewCap,
                                    '$next',
                                  );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: ProferoColors.amoled,
                                borderRadius:
                                    BorderRadius.circular(ProferoRadii.pill),
                                border:
                                    Border.all(color: ProferoColors.hairline),
                              ),
                              child: Text(
                                '${settings.dailyNewCap}',
                                style: ProferoText.mono(
                                  size: 11,
                                  color: ProferoColors.textPrimary,
                                  tabularFigures: true,
                                ),
                              ),
                            ),
                          ),
                        ),
                        _SettingsRow(
                          title: 'Clipboard JSON Auto-Detect',
                          subtitle: switch (settings.clipboardMode) {
                            'always' => 'Check on every app resume',
                            'off' => 'Manual Paste only (zero toasts)',
                            _ => 'Smart: 90m window after Copy Brief',
                          },
                          last: true,
                          trailing: GestureDetector(
                            onTap: () {
                              final next = switch (settings.clipboardMode) {
                                'smart' => 'always',
                                'always' => 'off',
                                _ => 'smart',
                              };
                              ref.read(databaseProvider).settingsDao.setValue(
                                    SettingKeys.clipboardMode,
                                    next,
                                  );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: settings.clipboardMode == 'off'
                                    ? ProferoColors.amoled
                                    : ProferoColors.textPrimary,
                                borderRadius:
                                    BorderRadius.circular(ProferoRadii.pill),
                                border:
                                    Border.all(color: ProferoColors.hairline),
                              ),
                              child: Text(
                                settings.clipboardMode.toUpperCase(),
                                style: ProferoText.mono(
                                  size: 10,
                                  weight: FontWeight.w600,
                                  color: settings.clipboardMode == 'off'
                                      ? ProferoColors.textSecondary
                                      : ProferoColors.amoled,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Local Backup
                    const _SectionHead(label: 'LOCAL BACKUP'),
                    _SettingsCard(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'SQLite · ${stats?.totalChunks ?? 0} chunks · ${stats?.totalInterferences ?? 0} traps · ${stats?.totalSessions ?? 0} sessions\nLast backup: $lastBackupLabel · Local-first',
                                style: ProferoText.mono(
                                  size: 10.5,
                                  height: 1.55,
                                  color: ProferoColors.textSecondary,
                                  tabularFigures: true,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: ProferoSecondaryButton(
                                      label: 'Export JSON',
                                      compact: true,
                                      onPressed: () => _exportJson(context, ref),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ProferoSecondaryButton(
                                      label: 'Restore JSON',
                                      compact: true,
                                      onPressed: () => _restoreJson(context, ref),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              ProferoSecondaryButton(
                                label: 'Export Raw SQLite (.db)',
                                compact: true,
                                onPressed: () => _exportSqlite(context, ref),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Optional Demo Data
                    const _SectionHead(label: 'TESTING & DEMO DATA'),
                    _SettingsCard(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: ProferoSecondaryButton(
                                  label: 'Load Demo Data',
                                  compact: true,
                                  onPressed: () async {
                                    await seedDemoData(
                                      ref.read(databaseProvider),
                                    );
                                    if (!context.mounted) return;
                                    showProferoToast(
                                      context,
                                      title: 'Demo dataset loaded',
                                      subtitle:
                                          'Authentic EN & IT entries added for inspection.',
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: ProferoSecondaryButton(
                                  label: 'Clear All Data',
                                  compact: true,
                                  onPressed: () async {
                                    await clearAllProferoData(
                                      ref.read(databaseProvider),
                                    );
                                    if (!context.mounted) return;
                                    showProferoToast(
                                      context,
                                      title: 'Database cleared',
                                      subtitle:
                                          'Ready for a fresh local-first start.',
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),
                    Text(
                      'PROFERO · \$0 API · ZERO TELEMETRY',
                      textAlign: TextAlign.center,
                      style: ProferoText.mono(
                        size: 10.5,
                        color: ProferoColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHead extends StatelessWidget {
  const _SectionHead({required this.label, this.trailing});
  final String label;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: ProferoText.microLabel),
          ?trailing,
        ],
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        color: ProferoColors.surface,
        borderRadius: BorderRadius.circular(ProferoRadii.card),
        border: Border.all(color: ProferoColors.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.onTap,
    this.last = false,
  });

  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback? onTap;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: last
              ? null
              : const Border(
                  bottom: BorderSide(color: ProferoColors.subtleBorder),
                ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: ProferoColors.textMicro,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            trailing,
          ],
        ),
      ),
    );
  }
}
