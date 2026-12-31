import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/domain/models/delta_models.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class JsonImportSheet extends ConsumerStatefulWidget {
  const JsonImportSheet({
    super.key,
    this.initialRawText,
    this.initialDelta,
    this.onCommitted,
  });

  final String? initialRawText;
  final SessionDelta? initialDelta;
  final ValueChanged<DeltaCommitSummary>? onCommitted;

  static Future<void> show(
    BuildContext context, {
    String? initialRawText,
    SessionDelta? initialDelta,
    ValueChanged<DeltaCommitSummary>? onCommitted,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => JsonImportSheet(
        initialRawText: initialRawText,
        initialDelta: initialDelta,
        onCommitted: onCommitted,
      ),
    );
  }

  @override
  ConsumerState<JsonImportSheet> createState() => _JsonImportSheetState();
}

class _JsonImportSheetState extends ConsumerState<JsonImportSheet> {
  final TextEditingController _rawCtrl = TextEditingController();
  SessionDelta? _delta;
  bool _wasAutoRepaired = false;
  String? _error;
  bool _committing = false;

  @override
  void initState() {
    super.initState();
    if (widget.initialRawText != null) {
      _rawCtrl.text = widget.initialRawText!;
    }
    if (widget.initialDelta != null) {
      Future.microtask(() => _annotateAndShow(widget.initialDelta!));
    }
  }

  @override
  void dispose() {
    _rawCtrl.dispose();
    super.dispose();
  }

  Future<void> _pasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text != null && text.trim().isNotEmpty) {
      setState(() {
        _rawCtrl.text = text;
        _error = null;
      });
    }
  }

  Future<void> _parse() async {
    final lang = ref.read(activeLanguageProvider);
    final result = DeltaParser.parse(_rawCtrl.text, fallbackLanguage: lang);
    if (!result.isOk) {
      setState(() => _error = result.error);
      return;
    }
    await _annotateAndShow(result.delta!, wasAutoRepaired: result.wasAutoRepaired);
  }

  Future<void> _annotateAndShow(
    SessionDelta delta, {
    bool wasAutoRepaired = false,
  }) async {
    final annotated =
        await ref.read(deltaCommitServiceProvider).annotateDedupStatus(delta);
    if (!mounted) return;
    setState(() {
      _delta = annotated;
      _wasAutoRepaired = wasAutoRepaired;
      _error = null;
    });
  }

  Future<void> _commit() async {
    final delta = _delta;
    if (delta == null || _committing) return;
    setState(() => _committing = true);

    final summary = await ref.read(deltaCommitServiceProvider).commit(delta);
    ref.read(clipboardCandidateProvider.notifier).clear();

    if (!mounted) return;
    Navigator.of(context).pop();
    widget.onCommitted?.call(summary);
    showProferoToast(
      context,
      title: 'Committed to Profero',
      subtitle:
          '${summary.totalChanges} change(s) applied · ${summary.inboxArchived} inbox archived.',
    );
  }

  Future<void> _editPromotion(PromotionDraft p) async {
    final chunkCtrl = TextEditingController(text: p.canonical);
    final exCtrl = TextEditingController(text: p.userExample);
    final ok = await _showMiniEditDialog(
      title: 'EDIT PROMOTION',
      fields: [
        ('CANONICAL', chunkCtrl, 1),
        ('USER EXAMPLE', exCtrl, 3),
      ],
    );
    if (ok) {
      setState(() {
        p.canonical = chunkCtrl.text.trim();
        p.userExample = exCtrl.text.trim();
      });
    }
    chunkCtrl.dispose();
    exCtrl.dispose();
  }

  Future<void> _editNewItem(NewItemDraft n) async {
    final chunkCtrl = TextEditingController(text: n.canonical);
    final clozeCtrl = TextEditingController(text: n.cloze.prompt);
    final ansCtrl = TextEditingController(text: n.cloze.answer);
    final noteCtrl = TextEditingController(text: n.note);
    final ok = await _showMiniEditDialog(
      title: 'EDIT NEW CHUNK',
      fields: [
        ('CANONICAL', chunkCtrl, 1),
        ('CLOZE PROMPT (WITH _____)', clozeCtrl, 3),
        ('CLOZE ANSWER', ansCtrl, 1),
        ('NOTE', noteCtrl, 2),
      ],
    );
    if (ok) {
      setState(() {
        n.canonical = chunkCtrl.text.trim();
        n.displayChunk = chunkCtrl.text.trim();
        n.cloze.prompt = clozeCtrl.text.trim();
        n.cloze.answer = ansCtrl.text.trim();
        n.note = noteCtrl.text.trim();
      });
    }
    chunkCtrl.dispose();
    clozeCtrl.dispose();
    ansCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _editInterference(InterferenceDraft inf) async {
    final keyCtrl = TextEditingController(text: inf.canonical);
    final roCtrl = TextEditingController(text: inf.roSource);
    final natCtrl = TextEditingController(text: inf.naturalIt);
    final noteCtrl = TextEditingController(text: inf.note);
    final ok = await _showMiniEditDialog(
      title: 'EDIT RO → IT TRAP',
      fields: [
        ('CANONICAL KEY', keyCtrl, 1),
        ('RO SOURCE', roCtrl, 1),
        ('NATURAL ITALIAN', natCtrl, 2),
        ('EXPLANATION', noteCtrl, 2),
      ],
    );
    if (ok) {
      setState(() {
        inf.canonical = keyCtrl.text.trim();
        inf.roSource = roCtrl.text.trim();
        inf.naturalIt = natCtrl.text.trim();
        inf.note = noteCtrl.text.trim();
      });
    }
    keyCtrl.dispose();
    roCtrl.dispose();
    natCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<bool> _showMiniEditDialog({
    required String title,
    required List<(String, TextEditingController, int)> fields,
  }) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title, style: ProferoText.microLabel),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: fields
                .map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          f.$1,
                          style: const TextStyle(
                            fontSize: 9.5,
                            letterSpacing: 0.9,
                            color: ProferoColors.textMicro,
                          ),
                        ),
                        const SizedBox(height: 4),
                        TextField(
                          controller: f.$2,
                          maxLines: f.$3,
                          style: const TextStyle(
                            fontSize: 13,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: ProferoColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Save',
              style: TextStyle(
                color: ProferoColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    return res ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final delta = _delta;
    final isStep2 = delta != null;

    return ProferoSheetFrame(
      title: isStep2
          ? 'REVIEW & CONFIRM · STEP 2 / 2'
          : 'IMPORT LLM JSON · STEP 1 / 2',
      maxHeightFactor: 0.90,
      footer: isStep2
          ? ProferoPrimaryButton(
              label: _committing
                  ? 'Committing...'
                  : 'Commit ${delta.selectedChangeCount} Change${delta.selectedChangeCount == 1 ? '' : 's'}',
              onPressed: _committing ? null : _commit,
            )
          : ProferoPrimaryButton(
              label: 'Parse Delta',
              onPressed: _parse,
            ),
      child: isStep2 ? _buildStep2(delta) : _buildStep1(),
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text(
                  'Tolerant parser extracts JSON between the first { and last }, ignoring surrounding chat text or fences.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.45,
                    color: ProferoColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ProferoInlineButton(
                label: 'Paste',
                onPressed: _pasteClipboard,
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _rawCtrl,
            maxLines: 14,
            style: ProferoText.mono(
              size: 10.5,
              height: 1.5,
              color: ProferoColors.textProse,
            ),
            decoration: const InputDecoration(
              hintText: 'Paste Gemini export response (markdown/prose tolerated)...',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(
                fontSize: 12,
                color: ProferoColors.accentTerracotta,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStep2(SessionDelta delta) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_wasAutoRepaired) ...[
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: ProferoColors.amoled,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: ProferoColors.hairline),
              ),
              child: Text(
                'AUTO-REPAIRED MALFORMED JSON · VERIFY FIELDS BELOW',
                style: ProferoText.mono(
                  size: 9.5,
                  color: ProferoColors.textSecondary,
                ),
              ),
            ),
          ],
          Text(
            delta.sessionSummary,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: ProferoColors.textProse,
            ),
          ),
          if (delta.promotions.isNotEmpty) ...[
            const _GroupLabel(
              color: ProferoColors.accentSage,
              label: 'PROMOTIONS (PASSIVE → ACTIVE)',
            ),
            ...delta.promotions.map(
              (p) => _DeltaRow(
                checked: p.selected,
                onChanged: (v) => setState(() => p.selected = v),
                title: p.canonical,
                titleColor: ProferoColors.accentSage,
                subtitle: p.userExample.isNotEmpty
                    ? '“${p.userExample}”'
                    : 'Activated in session',
                statusTag: _statusLabel(p.dedupStatus),
                onEdit: () => _editPromotion(p),
              ),
            ),
          ],
          if (delta.newItems.isNotEmpty) ...[
            const _GroupLabel(
              color: ProferoColors.textPrimary,
              label: 'NEW FSRS CHUNKS',
            ),
            ...delta.newItems.map(
              (n) => _DeltaRow(
                checked: n.selected,
                onChanged: (v) => setState(() => n.selected = v),
                title: n.canonical,
                titleColor: ProferoColors.textPrimary,
                subtitle: 'Cloze: “${n.cloze.prompt}”',
                statusTag: _statusLabel(n.dedupStatus),
                onEdit: () => _editNewItem(n),
              ),
            ),
          ],
          if (delta.interferences.isNotEmpty) ...[
            const _GroupLabel(
              color: ProferoColors.accentTerracotta,
              label: 'RO → IT INTERFERENCES',
            ),
            ...delta.interferences.map(
              (inf) => _DeltaRow(
                checked: inf.selected,
                onChanged: (v) => setState(() => inf.selected = v),
                title: inf.canonical,
                titleColor: ProferoColors.accentTerracotta,
                subtitle: '${inf.roSource} → ${inf.naturalIt}',
                statusTag: _statusLabel(inf.dedupStatus),
                onEdit: () => _editInterference(inf),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: ProferoColors.amoled,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: ProferoColors.hairline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DEDUPLICATION & INBOX',
                  style: ProferoText.mono(
                    size: 10,
                    color: ProferoColors.textProse,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${delta.duplicateMergeCount} existing merged/relapsed · ${delta.processedInboxIds.length} Readest highlight(s) archived',
                  style: ProferoText.mono(
                    size: 10.5,
                    color: ProferoColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String? _statusLabel(DeltaDedupStatus status) {
    switch (status) {
      case DeltaDedupStatus.mergesExisting:
        return 'MERGE';
      case DeltaDedupStatus.alreadyActive:
        return 'ACTIVE';
      case DeltaDedupStatus.interferenceRelapse:
        return 'RELAPSE';
      case DeltaDedupStatus.targetMissing:
        return 'NEW';
      case DeltaDedupStatus.newEntry:
        return null;
    }
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 5),
      child: Row(
        children: [
          ProferoDot(color: color),
          const SizedBox(width: 6),
          Text(label, style: ProferoText.microLabel),
        ],
      ),
    );
  }
}

class _DeltaRow extends StatelessWidget {
  const _DeltaRow({
    required this.checked,
    required this.onChanged,
    required this.title,
    required this.titleColor,
    required this.subtitle,
    required this.onEdit,
    this.statusTag,
  });

  final bool checked;
  final ValueChanged<bool> onChanged;
  final String title;
  final Color titleColor;
  final String subtitle;
  final String? statusTag;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: ProferoColors.subtleBorder)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: ProferoCheckbox(checked: checked, onChanged: onChanged),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: titleColor,
                        ),
                      ),
                    ),
                    if (statusTag != null) ...[
                      Text(
                        statusTag!,
                        style: ProferoText.mono(
                          size: 9,
                          color: statusTag == 'RELAPSE'
                              ? ProferoColors.accentTerracotta
                              : ProferoColors.textMicro,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    GestureDetector(
                      onTap: onEdit,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(ProferoRadii.pill),
                          border: Border.all(color: ProferoColors.hairline),
                        ),
                        child: const Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: ProferoColors.textMicro,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.4,
                    color: ProferoColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
