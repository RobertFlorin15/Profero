import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/constants/prompt_template_engine.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class GrammarPromptSheet extends ConsumerStatefulWidget {
  const GrammarPromptSheet({
    super.key,
    required this.track,
    required this.isRoadmap,
    required this.promptText,
    this.topic,
    this.existingCount = 0,
  });

  final LanguageTrack track;
  final bool isRoadmap;
  final String promptText;
  final GrammarTopic? topic;
  final int existingCount;

  static Future<void> showRoadmap(
    BuildContext context,
    LanguageTrack track,
  ) async {
    final container = ProviderScope.containerOf(context);
    final db = container.read(databaseProvider);
    final existing = await db.grammarDao.getAllCanonicals(track.id);
    final prompt = PromptTemplateEngine.generateGrammarRoadmapPrompt(
      track.toPromptConfig(),
      existingCanonicals: existing,
    );
    await Clipboard.setData(ClipboardData(text: prompt));
    await db.settingsDao.setValue(
      SettingKeys.lastBriefCopiedAt,
      DateTime.now().toUtc().toIso8601String(),
    );
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => GrammarPromptSheet(
        track: track,
        isRoadmap: true,
        promptText: prompt,
        existingCount: existing.length,
      ),
    );
  }

  static Future<void> showStudy(
    BuildContext context,
    LanguageTrack track,
    GrammarTopic topic,
  ) async {
    final container = ProviderScope.containerOf(context);
    final db = container.read(databaseProvider);
    final prompt = PromptTemplateEngine.generateGrammarStudyPrompt(
      track.toPromptConfig(),
      canonical: topic.canonical,
      title: topic.title,
      cefrLevel: topic.cefrLevel,
      formula: topic.formula,
      summary: topic.summary,
    );
    await Clipboard.setData(ClipboardData(text: prompt));
    await db.settingsDao.setValue(
      SettingKeys.lastBriefCopiedAt,
      DateTime.now().toUtc().toIso8601String(),
    );
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => GrammarPromptSheet(
        track: track,
        isRoadmap: false,
        promptText: prompt,
        topic: topic,
      ),
    );
  }

  @override
  ConsumerState<GrammarPromptSheet> createState() => _GrammarPromptSheetState();
}

class _GrammarPromptSheetState extends ConsumerState<GrammarPromptSheet> {
  Future<void> _copyAgain() async {
    await Clipboard.setData(ClipboardData(text: widget.promptText));
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.lastBriefCopiedAt,
          DateTime.now().toUtc().toIso8601String(),
        );
    if (!mounted) return;
    showProferoToast(
      context,
      title: widget.isRoadmap ? 'Roadmap prompt copied' : 'Study prompt copied',
      subtitle: 'Paste into your LLM tutor, then run export when done.',
    );
  }

  Future<void> _openLlm(PreferredLlm llm) async {
    final ok = await ref.read(androidBridgeProvider).openLlmApp(llm);
    if (!mounted) return;
    if (!ok) {
      showProferoToast(
        context,
        title: 'Could not launch ${llm.displayName}',
        subtitle: 'Open ${llm.displayName} manually and paste from clipboard.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final llm = ref.watch(settingsStreamProvider).value?.preferredLlm ??
        PreferredLlm.gemini;
    final tokens = (widget.promptText.length / 4).ceil();

    return ProferoSheetFrame(
      title: widget.isRoadmap
          ? 'GRAMMAR ROADMAP · COPIED'
          : 'STUDY PROMPT · COPIED',
      leadingDotColor: ProferoColors.accentSage,
      closeLabel: 'Done',
      maxHeightFactor: 0.88,
      footer: Column(
        children: [
          ProferoPrimaryButton(
            label: 'Copy Again',
            onPressed: _copyAgain,
          ),
          const SizedBox(height: 8),
          ProferoSecondaryButton(
            label: llm.openButtonLabel,
            onPressed: () => _openLlm(llm),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _MetaPill(widget.track.targetLangCode.toUpperCase()),
              _MetaPill('Schema v2.1'),
              if (widget.isRoadmap) ...[
                _MetaPill(widget.track.levelRangeLabel),
                if (widget.existingCount > 0)
                  _MetaPill('excludes ${widget.existingCount}'),
              ] else if (widget.topic != null) ...[
                if (widget.topic!.cefrLevel.isNotEmpty)
                  _MetaPill(widget.topic!.cefrLevel),
                const _MetaPill('4 drills → export'),
              ],
              _MetaPill('~$tokens tokens'),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            widget.isRoadmap
                ? 'Paste into ${llm.displayName} to generate 8–12 ordered rules. Copy its JSON response and return to Profero — Smart Clipboard will detect it automatically.'
                : 'Paste into ${llm.displayName} for a concise 1-on-1 lesson on "${widget.topic?.title ?? 'this rule'}". Send `export` at the end to import contrast examples and drill cards.',
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.48,
              color: ProferoColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ProferoColors.amoled,
                borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
                border: Border.all(color: ProferoColors.hairline),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  widget.promptText,
                  style: ProferoText.mono(
                    size: 10,
                    height: 1.5,
                    color: ProferoColors.textProse,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: ProferoColors.amoled,
        borderRadius: BorderRadius.circular(ProferoRadii.pill),
        border: Border.all(color: ProferoColors.hairline),
      ),
      child: Text(
        label,
        style: ProferoText.mono(
          size: 9.5,
          color: ProferoColors.textSecondary,
          tabularFigures: true,
        ),
      ),
    );
  }
}
