import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class SessionBriefSheet extends ConsumerStatefulWidget {
  const SessionBriefSheet({
    super.key,
    required this.track,
    required this.initialBrief,
  });

  final LanguageTrack track;
  final SessionBriefBundle initialBrief;

  static Future<void> show(
    BuildContext context, {
    required LanguageTrack track,
    required SessionBriefBundle initialBrief,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => SessionBriefSheet(
        track: track,
        initialBrief: initialBrief,
      ),
    );
  }

  @override
  ConsumerState<SessionBriefSheet> createState() => _SessionBriefSheetState();
}

class _SessionBriefSheetState extends ConsumerState<SessionBriefSheet> {
  late SessionBriefBundle _brief;
  late Set<String> _selectedTopics;
  String _customGoal = '';
  bool _includePrompt = false;
  bool _promptInitialized = false;

  @override
  void initState() {
    super.initState();
    _brief = widget.initialBrief;
    final topics = widget.track.focusTopics;
    _selectedTopics = topics.take(2).toSet();
  }

  Future<void> _rebuildAndCopy({bool showToast = false}) async {
    final nextBrief = await ref.read(briefBuilderProvider).build(
          widget.track,
          selectedTopics: _selectedTopics.toList(),
          customGoal: _customGoal,
        );
    final text = nextBrief.textToCopy(includeSystemPrompt: _includePrompt);
    await Clipboard.setData(ClipboardData(text: text));
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.lastBriefCopiedAt,
          DateTime.now().toUtc().toIso8601String(),
        );
    if (!mounted) return;
    setState(() => _brief = nextBrief);
    if (showToast) {
      showProferoToast(
        context,
        title: 'Session Brief copied',
        subtitle: _includePrompt
            ? 'Includes ${widget.track.targetLangName} system prompt.'
            : 'Ready to paste into your LLM tutor.',
      );
    }
  }

  Future<void> _toggleIncludePrompt() async {
    final next = !_includePrompt;
    setState(() => _includePrompt = next);
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.includePromptInBrief,
          next ? 'true' : 'false',
        );
    await _rebuildAndCopy(showToast: true);
  }

  Future<void> _addCustomGoal() async {
    final ctrl = TextEditingController(text: _customGoal);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('ONE-OFF SESSION GOAL', style: ProferoText.microLabel),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: const TextStyle(color: ProferoColors.textPrimary, fontSize: 14),
          decoration: const InputDecoration(
            hintText: 'e.g., Practice ordering at a train station',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text(
              'Cancel',
              style: TextStyle(color: ProferoColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text(
              'Apply',
              style: TextStyle(
                color: ProferoColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (result == null) return;
    setState(() => _customGoal = result);
    await _rebuildAndCopy();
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
    final settings = ref.watch(settingsStreamProvider).value;
    if (!_promptInitialized && settings != null) {
      _promptInitialized = true;
      _includePrompt = settings.includePromptInBrief;
    }

    final llm = settings?.preferredLlm ?? PreferredLlm.gemini;
    final preview = _brief.textToCopy(includeSystemPrompt: _includePrompt);
    final tokens = _brief.estimatedTokens(includeSystemPrompt: _includePrompt);
    final trackTopics = widget.track.focusTopics;

    return ProferoSheetFrame(
      title: 'SESSION BRIEF · COPIED',
      leadingDotColor: ProferoColors.accentSage,
      closeLabel: 'Done',
      maxHeightFactor: 0.90,
      footer: Column(
        children: [
          ProferoPrimaryButton(
            label: 'Copy Again',
            onPressed: () => _rebuildAndCopy(showToast: true),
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
            spacing: 5,
            runSpacing: 5,
            children: [
              _Pill('${_brief.targetCount} targets'),
              if (_brief.grammarTargetCount > 0)
                _Pill('${_brief.grammarTargetCount} grammar'),
              _Pill('${_brief.captureCount} captures'),
              _Pill('${_brief.topicCount} topics'),
              if (widget.track.trackInterference)
                _Pill('${_brief.interferenceCount} traps'),
              _Pill('~$tokens tokens'),
            ],
          ),
          const SizedBox(height: 11),
          const Text(
            'SESSION FOCUS',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.15,
              color: ProferoColors.textMicro,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              ...trackTopics.map((topic) {
                final active = _selectedTopics.contains(topic);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (!active) {
                        _selectedTopics.add(topic);
                      } else {
                        _selectedTopics.remove(topic);
                      }
                    });
                    _rebuildAndCopy();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.textPrimary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active
                            ? ProferoColors.textPrimary
                            : ProferoColors.hairline,
                      ),
                    ),
                    child: Text(
                      topic,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: active
                            ? ProferoColors.amoled
                            : ProferoColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }),
              GestureDetector(
                onTap: _addCustomGoal,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _customGoal.isNotEmpty
                        ? ProferoColors.activeChip
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(ProferoRadii.pill),
                    border: Border.all(
                      color: ProferoColors.strongBorder,
                    ),
                  ),
                  child: Text(
                    _customGoal.isNotEmpty ? _customGoal : '+ Custom…',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: ProferoColors.textProse,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: _toggleIncludePrompt,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: ProferoColors.amoled,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ProferoColors.hairline),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Include System Prompt',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Enable for standalone chats without a Project',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: ProferoColors.textMicro,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _MonoSwitch(on: _includePrompt),
                ],
              ),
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
                  preview,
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

class _Pill extends StatelessWidget {
  const _Pill(this.text);
  final String text;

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
        text,
        style: ProferoText.mono(
          size: 9.5,
          color: ProferoColors.textSecondary,
          tabularFigures: true,
        ),
      ),
    );
  }
}

class _MonoSwitch extends StatelessWidget {
  const _MonoSwitch({required this.on});
  final bool on;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 22,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: on ? ProferoColors.textPrimary : ProferoColors.activeChip,
        borderRadius: BorderRadius.circular(ProferoRadii.pill),
        border: Border.all(
          color: on ? ProferoColors.textPrimary : ProferoColors.strongBorder,
        ),
      ),
      alignment: on ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: on ? ProferoColors.amoled : ProferoColors.textSecondary,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
