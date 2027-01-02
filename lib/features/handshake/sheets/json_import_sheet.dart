import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/delta_models.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/domain/services/delta_parser.dart';
import 'package:profero/features/shared/profero_header.dart';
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
    final tracks = await ref.read(databaseProvider).tracksDao.getAllTracks();
    final fallbackTrackId = ref.read(activeTrackIdProvider) ??
        (tracks.isNotEmpty ? tracks.first.id : null);
    final result = DeltaParser.parse(
      _rawCtrl.text,
      tracks: tracks,
      fallbackTrackId: fallbackTrackId,
    );
    if (!result.isOk) {
      setState(() => _error = result.error);
      return;
    }
    await _annotateAndShow(
      result.delta!,
      wasAutoRepaired: result.wasAutoRepaired,
    );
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

  Future<void> _switchTargetTrack(LanguageTrack nextTrack) async {
    final delta = _delta;
    if (delta == null) return;
    delta.trackId = nextTrack.id;
    await _annotateAndShow(delta, wasAutoRepaired: _wasAutoRepaired);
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
      subtitle: [
        '${summary.totalChanges} change(s) applied',
        if (summary.grammarDrillsAdded > 0)
          '${summary.grammarDrillsAdded} drill card(s) added',
        '${summary.inboxArchived} capture(s) archived.',
      ].join(' · '),
    );
  }

  Future<void> _editGrammarPromotion(GrammarPromotionDraft gp) async {
    final keyCtrl = TextEditingController(text: gp.canonical);
    final exCtrl = TextEditingController(text: gp.userExample);
    final ok = await _showMiniEditDialog(
      title: 'EDIT GRAMMAR PROMOTION',
      fields: [
        ('CANONICAL KEY', keyCtrl, 1),
        ('USER EXAMPLE', exCtrl, 3),
      ],
    );
    if (ok) {
      setState(() {
        gp.canonical = keyCtrl.text.trim();
        gp.userExample = exCtrl.text.trim();
      });
    }
    keyCtrl.dispose();
    exCtrl.dispose();
  }

  Future<void> _editGrammarTopic(GrammarTopicDraft g) async {
    final titleCtrl = TextEditingController(text: g.title);
    final formulaCtrl = TextEditingController(text: g.formula);
    final summaryCtrl = TextEditingController(text: g.summary);
    final contrastCtrl = TextEditingController(text: g.contrastNote);
    final ok = await _showMiniEditDialog(
      title: 'EDIT GRAMMAR RULE',
      fields: [
        ('TITLE', titleCtrl, 1),
        ('FORMULA', formulaCtrl, 1),
        ('SUMMARY', summaryCtrl, 3),
        ('CONTRAST NOTE', contrastCtrl, 2),
      ],
    );
    if (ok) {
      setState(() {
        g.title = titleCtrl.text.trim();
        g.formula = formulaCtrl.text.trim();
        g.summary = summaryCtrl.text.trim();
        g.contrastNote = contrastCtrl.text.trim();
      });
    }
    titleCtrl.dispose();
    formulaCtrl.dispose();
    summaryCtrl.dispose();
    contrastCtrl.dispose();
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
    final chunkCtrl = TextEditingController(text: n.displayChunk);
    final transCtrl = TextEditingController(text: n.translation ?? '');
    final readingCtrl = TextEditingController(text: n.pronunciation ?? '');
    final baseCtrl = TextEditingController(text: n.basePhrasing ?? '');
    final clozeCtrl = TextEditingController(text: n.cloze.prompt);
    final ansCtrl = TextEditingController(text: n.cloze.answer);
    final noteCtrl = TextEditingController(text: n.note);
    final ok = await _showMiniEditDialog(
      title: 'EDIT NEW CHUNK',
      fields: [
        ('DISPLAY CHUNK', chunkCtrl, 1),
        ('TRANSLATION (OPTIONAL)', transCtrl, 1),
        ('PRONUNCIATION (OPTIONAL)', readingCtrl, 1),
        ('BASE PHRASING (OPTIONAL)', baseCtrl, 1),
        ('CLOZE PROMPT (WITH _____)', clozeCtrl, 3),
        ('CLOZE ANSWER', ansCtrl, 1),
        ('NOTE', noteCtrl, 2),
      ],
    );
    if (ok) {
      setState(() {
        n.displayChunk = chunkCtrl.text.trim();
        n.translation =
            transCtrl.text.trim().isEmpty ? null : transCtrl.text.trim();
        n.pronunciation =
            readingCtrl.text.trim().isEmpty ? null : readingCtrl.text.trim();
        n.basePhrasing =
            baseCtrl.text.trim().isEmpty ? null : baseCtrl.text.trim();
        n.cloze.prompt = clozeCtrl.text.trim();
        n.cloze.answer = ansCtrl.text.trim();
        n.note = noteCtrl.text.trim();
      });
    }
    chunkCtrl.dispose();
    transCtrl.dispose();
    readingCtrl.dispose();
    baseCtrl.dispose();
    clozeCtrl.dispose();
    ansCtrl.dispose();
    noteCtrl.dispose();
  }

  Future<void> _editInterference(InterferenceDraft inf) async {
    final keyCtrl = TextEditingController(text: inf.canonical);
    final srcCtrl = TextEditingController(text: inf.sourceTransfer);
    final natCtrl = TextEditingController(text: inf.naturalTarget);
    final noteCtrl = TextEditingController(text: inf.note);
    final ok = await _showMiniEditDialog(
      title: 'EDIT INTERFERENCE',
      fields: [
        ('CANONICAL KEY', keyCtrl, 1),
        ('SOURCE TRANSFER', srcCtrl, 1),
        ('NATURAL TARGET', natCtrl, 2),
        ('EXPLANATION', noteCtrl, 2),
      ],
    );
    if (ok) {
      setState(() {
        inf.canonical = keyCtrl.text.trim();
        inf.sourceTransfer = srcCtrl.text.trim();
        inf.naturalTarget = natCtrl.text.trim();
        inf.note = noteCtrl.text.trim();
      });
    }
    keyCtrl.dispose();
    srcCtrl.dispose();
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
    final tracks = ref.watch(tracksStreamProvider).value ?? const <LanguageTrack>[];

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
      child: isStep2 ? _buildStep2(delta, tracks) : _buildStep1(),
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
              hintText:
                  'Paste your LLM export response (Gemini, ChatGPT, Claude)...',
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

  Widget _buildStep2(SessionDelta delta, List<LanguageTrack> tracks) {
    LanguageTrack? targetTrack;
    for (final t in tracks) {
      if (t.id == delta.trackId) {
        targetTrack = t;
        break;
      }
    }
    final interferenceHeading = targetTrack != null
        ? '${targetTrack.interferencePairLabel} INTERFERENCES'
        : 'L1 → L2 INTERFERENCES';

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (tracks.isNotEmpty) ...[
            Container(
              margin: const EdgeInsets.only(bottom: 10),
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
                    'TARGET TRACK',
                    style: ProferoText.mono(
                      size: 9.5,
                      color: ProferoColors.textMicro,
                    ),
                  ),
                  TrackPickerPill(
                    tracks: tracks,
                    selectedTrackId: delta.trackId,
                    onChanged: _switchTargetTrack,
                  ),
                ],
              ),
            ),
          ],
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
                title: n.displayChunk,
                titleColor: ProferoColors.textPrimary,
                subtitle: [
                  if (n.pronunciation != null && n.pronunciation!.isNotEmpty)
                    n.pronunciation!,
                  if (n.translation != null && n.translation!.isNotEmpty)
                    n.translation!,
                  'Cloze: “${n.cloze.prompt}”',
                ].join(' · '),
                statusTag: _statusLabel(n.dedupStatus),
                onEdit: () => _editNewItem(n),
              ),
            ),
          ],
          if (delta.interferences.isNotEmpty) ...[
            _GroupLabel(
              color: ProferoColors.accentTerracotta,
              label: interferenceHeading,
            ),
            ...delta.interferences.map(
              (inf) => _DeltaRow(
                checked: inf.selected,
                onChanged: (v) => setState(() => inf.selected = v),
                title: inf.canonical,
                titleColor: ProferoColors.accentTerracotta,
                subtitle: '${inf.sourceTransfer} → ${inf.naturalTarget}',
                statusTag: _statusLabel(inf.dedupStatus),
                onEdit: () => _editInterference(inf),
              ),
            ),
          ],
          if (delta.grammarPromotions.isNotEmpty) ...[
            const _GroupLabel(
              color: ProferoColors.accentSage,
              label: 'GRAMMAR APPLIED',
            ),
            ...delta.grammarPromotions.map(
              (gp) => _DeltaRow(
                checked: gp.selected,
                onChanged: (v) => setState(() => gp.selected = v),
                title: gp.canonical,
                titleColor: ProferoColors.accentSage,
                subtitle: gp.userExample.isNotEmpty
                    ? '“${gp.userExample}”'
                    : 'Produced accurately in session',
                statusTag: _statusLabel(gp.dedupStatus),
                onEdit: () => _editGrammarPromotion(gp),
              ),
            ),
          ],
          if (delta.grammarUpdates.isNotEmpty) ...[
            const _GroupLabel(
              color: ProferoColors.textPrimary,
              label: 'GRAMMAR RULES & DRILLS',
            ),
            ...delta.grammarUpdates.map(
              (g) => _DeltaRow(
                checked: g.selected,
                onChanged: (v) => setState(() => g.selected = v),
                title: g.cefrLevel.isNotEmpty
                    ? '${g.title} · ${g.cefrLevel}'
                    : g.title,
                titleColor: ProferoColors.textPrimary,
                subtitle: [
                  if (g.formula.isNotEmpty) g.formula,
                  if (g.examples.isNotEmpty)
                    '${g.examples.length} example${g.examples.length == 1 ? '' : 's'}',
                  if (g.drillCards.isNotEmpty)
                    '${g.drillCards.length} drill${g.drillCards.length == 1 ? '' : 's'}',
                ].join(' · '),
                statusTag: g.dedupStatus == DeltaDedupStatus.newEntry
                    ? 'NEW'
                    : _statusLabel(g.dedupStatus),
                onEdit: () => _editGrammarTopic(g),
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
                  [
                    '${delta.duplicateMergeCount} updated',
                    if (delta.selectedDrillCardCount > 0)
                      '${delta.selectedDrillCardCount} drill card${delta.selectedDrillCardCount == 1 ? '' : 's'} scheduled',
                    '${delta.processedInboxIds.length} archived',
                  ].join(' · '),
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
