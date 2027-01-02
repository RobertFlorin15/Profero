import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_header.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class QuickCaptureSheet extends ConsumerStatefulWidget {
  const QuickCaptureSheet({
    super.key,
    this.initialText,
    this.initialSource,
    this.fromShare = false,
  });

  final String? initialText;
  final String? initialSource;
  final bool fromShare;

  static Future<void> show(
    BuildContext context, {
    String? initialText,
    String? initialSource,
    bool fromShare = false,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => QuickCaptureSheet(
        initialText: initialText,
        initialSource: initialSource,
        fromShare: fromShare,
      ),
    );
  }

  @override
  ConsumerState<QuickCaptureSheet> createState() => _QuickCaptureSheetState();
}

class _QuickCaptureSheetState extends ConsumerState<QuickCaptureSheet> {
  String? _selectedTrackId;
  String? _intent;
  late final TextEditingController _sourceCtrl;
  late final TextEditingController _textCtrl;
  bool _selectForBrief = true;

  @override
  void initState() {
    super.initState();
    final active = ref.read(activeTrackProvider);
    _selectedTrackId = active?.id;
    _intent = active?.intentOptions.first;
    _sourceCtrl = TextEditingController(text: widget.initialSource ?? '');
    _textCtrl = TextEditingController(text: widget.initialText ?? '');
  }

  @override
  void dispose() {
    _sourceCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  Future<void> _save(LanguageTrack track) async {
    final text = _textCtrl.text.trim();
    if (text.isEmpty) return;
    final source = _sourceCtrl.text.trim().isEmpty
        ? 'Quick Capture'
        : _sourceCtrl.text.trim();
    final intent = _intent ?? track.intentOptions.first;

    await ref.read(databaseProvider).inboxDao.insertSingle(
          InboxInsertCandidate(
            trackId: track.id,
            text: text,
            sourceTitle: source,
            intent: intent,
            sourceType: widget.fromShare ? 'share' : 'manual',
            isSelected: _selectForBrief,
          ),
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(
      context,
      title: 'Captured to Inbox',
      subtitle: _selectForBrief
          ? 'Selected automatically for next Session Brief.'
          : 'Saved in ${track.targetLangName} Inbox.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final tracks = ref.watch(tracksStreamProvider).value ?? const <LanguageTrack>[];
    if (tracks.isEmpty) {
      return const ProferoSheetFrame(
        title: 'QUICK CAPTURE',
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            'Add a language track first.',
            style: TextStyle(color: ProferoColors.textSecondary),
          ),
        ),
      );
    }

    final track = tracks.firstWhere(
      (t) => t.id == _selectedTrackId,
      orElse: () => tracks.first,
    );
    final intents = track.intentOptions;
    final effectiveIntent =
        (_intent != null && intents.contains(_intent)) ? _intent! : intents.first;
    final sourceHint = track.learningScenario == LearningScenario.beginner
        ? 'e.g., Textbook · Podcast · Dialogue'
        : 'e.g., Book · Essay · Podcast title';

    return ProferoSheetFrame(
      title: widget.fromShare ? 'SHARE TARGET · QUICK CAPTURE' : 'QUICK CAPTURE',
      footer: ProferoPrimaryButton(
        label: 'Save to Inbox',
        onPressed: () => _save(track),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ProferoColors.amoled,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ProferoColors.hairline),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.fromShare
                        ? 'Received via Android Share'
                        : 'Manual phrase capture',
                    style: ProferoText.mono(
                      size: 10.5,
                      color: ProferoColors.textProse,
                    ),
                  ),
                  TrackPickerPill(
                    tracks: tracks,
                    selectedTrackId: track.id,
                    onChanged: (next) {
                      setState(() {
                        _selectedTrackId = next.id;
                        _intent = next.intentOptions.first;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text('LEARNING INTENT', style: ProferoText.microLabel),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: intents.map((opt) {
                final active = opt == effectiveIntent;
                return GestureDetector(
                  onTap: () => setState(() => _intent = opt),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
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
                      opt,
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
              }).toList(),
            ),
            const SizedBox(height: 14),
            const Text('SOURCE / TITLE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _sourceCtrl,
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textPrimary,
              ),
              decoration: InputDecoration(hintText: sourceHint),
            ),
            const SizedBox(height: 12),
            const Text('CAPTURED PHRASE OR SENTENCE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _textCtrl,
              maxLines: 4,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: ProferoColors.textProse,
              ),
              decoration: const InputDecoration(
                hintText: 'Paste phrase, dialogue line, or highlight...',
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.only(top: 12),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: ProferoColors.subtleBorder),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: ProferoCheckbox(
                      checked: _selectForBrief,
                      onChanged: (v) => setState(() => _selectForBrief = v),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Select for next Session Brief',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Included automatically on next Copy Session Brief.',
                          style: TextStyle(
                            fontSize: 11,
                            color: ProferoColors.textMicro,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
