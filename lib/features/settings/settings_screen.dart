import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/data/seed/demo_seed.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/features/tracks/track_setup_screen.dart';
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
      title: '$label prompt copied',
      subtitle: 'Paste into your LLM Project / Gem instructions.',
    );
  }

  Future<void> _editPrompt(
    BuildContext context,
    WidgetRef ref,
    LanguageTrack track,
  ) async {
    final ctrl = TextEditingController(text: track.effectiveSystemPrompt);
    final generated = track.generatedSystemPrompt;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => ProferoSheetFrame(
        title: 'PROMPT · ${track.targetLangName.toUpperCase()}',
        closeLabel: 'Cancel',
        maxHeightFactor: 0.90,
        footer: Row(
          children: [
            Expanded(
              child: ProferoSecondaryButton(
                label: 'Reset Default',
                onPressed: () {
                  ctrl.text = generated;
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ProferoPrimaryButton(
                label: 'Save Prompt',
                onPressed: () async {
                  final edited = ctrl.text.trim();
                  final toStore =
                      (edited.isEmpty || edited == generated.trim())
                          ? null
                          : edited;
                  await ref
                      .read(databaseProvider)
                      .tracksDao
                      .updateCustomPrompt(track.id, toStore);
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
    LanguageTrack track,
  ) async {
    final working = Map<String, String>.from(track.colorMap);
    final options = LanguageCatalog.defaultIntents(
      track.learningScenario,
      interferencePairLabel: track.interferencePairLabel,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => ProferoSheetFrame(
          title: 'CAPTURE COLORS · ${track.targetLangCode.toUpperCase()}',
          footer: ProferoPrimaryButton(
            label: 'Save Mapping',
            onPressed: () async {
              await ref
                  .read(databaseProvider)
                  .tracksDao
                  .updateColorMap(track.id, working);
              if (ctx.mounted) Navigator.of(ctx).pop();
            },
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: LanguageCatalog.supportedColors.map((color) {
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

  void _openAdvanced(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (sheetContext) => Consumer(
        builder: (_, sheetRef, _) {
          final stats = sheetRef.watch(dbSummaryStatsProvider).value;
          final backupAt =
              sheetRef.watch(settingsStreamProvider).value?.lastBackupAt;
          final lastBackup = backupAt != null
              ? DateFormat('MMM dd, HH:mm').format(backupAt.toLocal())
              : 'Never';
          return ProferoSheetFrame(
            title: 'ADVANCED',
            closeLabel: 'Close',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'SQLite · ${stats?.totalTracks ?? 0} tracks · ${stats?.totalChunks ?? 0} chunks · ${stats?.totalGrammarTopics ?? 0} rules · ${stats?.totalInterferences ?? 0} traps · ${stats?.totalSessions ?? 0} sessions\nLast backup: $lastBackup · Local-first',
                  style: ProferoText.mono(
                    size: 10.5,
                    height: 1.55,
                    color: ProferoColors.textSecondary,
                    tabularFigures: true,
                  ),
                ),
                const SizedBox(height: 12),
                ProferoSecondaryButton(
                  label: 'Export Raw SQLite (.db)',
                  onPressed: () => _exportSqlite(context, ref),
                ),
                const SizedBox(height: 8),
                ProferoSecondaryButton(
                  label: 'Load Demo Data (3 Languages)',
                  onPressed: () async {
                    Navigator.of(sheetContext).pop();
                    await seedDemoData(ref.read(databaseProvider));
                    if (!context.mounted) return;
                    showProferoToast(
                      context,
                      title: 'Demo dataset loaded',
                      subtitle:
                          'EN (Level Up), IT (Reactivate), and JA (Beginner) ready.',
                    );
                  },
                ),
                const SizedBox(height: 8),
                ProferoSecondaryButton(
                  label: 'Clear All Data',
                  onPressed: () async {
                    Navigator.of(sheetContext).pop();
                    await clearAllProferoData(ref.read(databaseProvider));
                    if (!context.mounted) return;
                    Navigator.of(context).popUntil((route) => route.isFirst);
                    showProferoToast(
                      context,
                      title: 'Database cleared',
                      subtitle: 'Ready for a fresh local-first start.',
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsStreamProvider).value ??
        ProferoSettings.fromRawMap(const {});
    final tracks =
        ref.watch(tracksStreamProvider).value ?? const <LanguageTrack>[];
    final activeTrack = ref.watch(activeTrackProvider);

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
                    child: const SizedBox(
                      width: 44,
                      child: Padding(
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
                  ),
                  const Text('SETTINGS', style: ProferoText.microLabel),
                  const SizedBox(width: 44),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 2, 22, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Language Tracks
                    const _SectionHead(label: 'LANGUAGE TRACKS'),
                    _SettingsCard(
                      children: [
                        ...tracks.map(
                          (t) => _SettingsRow(
                            title: t.targetLangName,
                            trailing: _RowValue(
                              t.learningScenario == LearningScenario.reactivation
                                  ? 'Reactivate'
                                  : t.levelRangeLabel,
                            ),
                            onTap: () => TrackSetupScreen.openEdit(context, t),
                          ),
                        ),
                        _SettingsRow(
                          title: '+ Add Language',
                          last: true,
                          trailing: const _RowValue(''),
                          onTap: () => TrackSetupScreen.openCreate(context),
                        ),
                      ],
                    ),

                    if (tracks.isNotEmpty) ...[
                      const _SectionHead(label: 'SYSTEM PROMPTS'),
                      _SettingsCard(
                        children: List.generate(tracks.length, (idx) {
                          final t = tracks[idx];
                          final label =
                              '${t.targetLangName} · ${t.learningScenario == LearningScenario.reactivation ? 'Reactivate' : t.levelRangeLabel}';
                          return _SettingsRow(
                            title: t.hasCustomPrompt ? '$label · Custom' : label,
                            last: idx == tracks.length - 1,
                            onTap: () => _editPrompt(context, ref, t),
                            trailing: ProferoInlineButton(
                              label: 'Copy',
                              onPressed: () => _copyPrompt(
                                context,
                                t.targetLangName,
                                t.effectiveSystemPrompt,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],

                    const _SectionHead(label: 'LEARNING'),
                    _SettingsCard(
                      children: [
                        _SettingsRow(
                          title: 'Preferred LLM',
                          trailing: _RowValue(settings.preferredLlm.displayName),
                          onTap: () {
                            ref.read(databaseProvider).settingsDao.setValue(
                                  SettingKeys.preferredLlm,
                                  settings.preferredLlm.next.dbValue,
                                );
                          },
                        ),
                        _SettingsRow(
                          title: 'Target retention',
                          trailing: _RowValue(
                            settings.desiredRetention.toStringAsFixed(2),
                          ),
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
                        ),
                        _SettingsRow(
                          title: 'New cards per day',
                          trailing: _RowValue('${settings.dailyNewCap}'),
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
                        ),
                        _SettingsRow(
                          title: 'Clipboard detect',
                          last: activeTrack == null,
                          trailing: _RowValue(
                            switch (settings.clipboardMode) {
                              'always' => 'Always',
                              'off' => 'Off',
                              _ => 'Smart',
                            },
                          ),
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
                        ),
                        if (activeTrack != null)
                          _SettingsRow(
                            title:
                                'Capture colors (${activeTrack.targetLangCode.toUpperCase()})',
                            last: true,
                            trailing:
                                _RowValue('${activeTrack.colorMap.length}'),
                            onTap: () =>
                                _editColorMap(context, ref, activeTrack),
                          ),
                      ],
                    ),

                    const _SectionHead(label: 'BACKUP'),
                    _SettingsCard(
                      children: [
                        _SettingsRow(
                          title: 'Export',
                          trailing: const _RowValue(''),
                          onTap: () => _exportJson(context, ref),
                        ),
                        _SettingsRow(
                          title: 'Restore',
                          last: true,
                          trailing: const _RowValue(''),
                          onTap: () => _restoreJson(context, ref),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),
                    _SettingsCard(
                      children: [
                        _SettingsRow(
                          title: 'Advanced',
                          last: true,
                          trailing: const _RowValue('Database, demo data'),
                          onTap: () => _openAdvanced(context, ref),
                        ),
                      ],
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
  const _SectionHead({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(label, style: ProferoText.microLabel),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 1),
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
    required this.trailing,
    this.onTap,
    this.last = false,
  });

  final String title;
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
              child: Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: ProferoColors.textPrimary,
                ),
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

class _RowValue extends StatelessWidget {
  const _RowValue(this.value);
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            color: ProferoColors.textSecondary,
            fontFeatures: ProferoText.tabular,
          ),
        ),
        const Icon(
          Icons.chevron_right_rounded,
          size: 16,
          color: ProferoColors.textSecondary,
        ),
      ],
    );
  }
}
