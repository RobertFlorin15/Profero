import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/daos/settings_dao.dart';
import 'package:profero/domain/services/brief_builder.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class SessionBriefSheet extends ConsumerStatefulWidget {
  const SessionBriefSheet({super.key, required this.brief});

  final SessionBriefBundle brief;

  static Future<void> show(BuildContext context, SessionBriefBundle brief) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => SessionBriefSheet(brief: brief),
    );
  }

  @override
  ConsumerState<SessionBriefSheet> createState() => _SessionBriefSheetState();
}

class _SessionBriefSheetState extends ConsumerState<SessionBriefSheet> {
  bool _includeSystemPrompt = false;

  Future<void> _copy(String systemPrompt) async {
    final text = widget.brief.textToCopy(
      includeSystemPrompt: _includeSystemPrompt,
      systemPrompt: systemPrompt,
    );
    await Clipboard.setData(ClipboardData(text: text));
    await ref.read(databaseProvider).settingsDao.setValue(
          SettingKeys.lastBriefCopiedAt,
          DateTime.now().toUtc().toIso8601String(),
        );
    if (!mounted) return;
    showProferoToast(
      context,
      title: 'Session Brief copied',
      subtitle: _includeSystemPrompt
          ? 'Includes ${widget.brief.language.toUpperCase()} system prompt for a fresh chat.'
          : 'Ready to paste into your Gemini Gem.',
    );
  }

  Future<void> _openGemini() async {
    final ok = await ref.read(androidBridgeProvider).openGemini();
    if (!mounted) return;
    if (!ok) {
      showProferoToast(
        context,
        title: 'Could not launch Gemini',
        subtitle: 'Open Gemini manually and paste from clipboard.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsStreamProvider).value;
    final systemPrompt = settings?.promptFor(widget.brief.language) ?? '';
    final preview = widget.brief.textToCopy(
      includeSystemPrompt: _includeSystemPrompt,
      systemPrompt: systemPrompt,
    );
    final tokens = widget.brief.estimatedTokens(
      includeSystemPrompt: _includeSystemPrompt,
      systemPrompt: systemPrompt,
    );

    return ProferoSheetFrame(
      title: 'SESSION BRIEF · COPIED',
      leadingDotColor: ProferoColors.accentSage,
      closeLabel: 'Done',
      maxHeightFactor: 0.90,
      footer: Column(
        children: [
          ProferoPrimaryButton(
            label: 'Copy Again',
            onPressed: () => _copy(systemPrompt),
          ),
          const SizedBox(height: 8),
          ProferoSecondaryButton(
            label: 'Open Gemini',
            onPressed: _openGemini,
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
              _Pill('${widget.brief.passiveCount} passive targets'),
              _Pill('${widget.brief.highlightCount} highlights'),
              if (widget.brief.language == 'it')
                _Pill('${widget.brief.interferenceCount} RO→IT traps'),
              _Pill('~$tokens tokens'),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              setState(() => _includeSystemPrompt = !_includeSystemPrompt);
              _copy(systemPrompt);
            },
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
                  const Column(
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
                        'Enable for standalone chats without a Gem',
                        style: TextStyle(
                          fontSize: 10.5,
                          color: ProferoColors.textMicro,
                        ),
                      ),
                    ],
                  ),
                  _MonoSwitch(on: _includeSystemPrompt),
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
                    size: 10.5,
                    height: 1.55,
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
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: ProferoColors.amoled,
        borderRadius: BorderRadius.circular(ProferoRadii.pill),
        border: Border.all(color: ProferoColors.hairline),
      ),
      child: Text(
        text,
        style: ProferoText.mono(
          size: 10,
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
