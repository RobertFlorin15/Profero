import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/grammar_dao.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class EditGrammarSheet extends ConsumerStatefulWidget {
  const EditGrammarSheet({
    super.key,
    required this.track,
    this.existingDetail,
  });

  final LanguageTrack track;
  final GrammarDetailBundle? existingDetail;

  static Future<void> showCreate(BuildContext context, LanguageTrack track) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => EditGrammarSheet(track: track),
    );
  }

  static Future<void> showEdit(
    BuildContext context,
    LanguageTrack track,
    GrammarDetailBundle detail,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => EditGrammarSheet(track: track, existingDetail: detail),
    );
  }

  @override
  ConsumerState<EditGrammarSheet> createState() => _EditGrammarSheetState();
}

class _EditGrammarSheetState extends ConsumerState<EditGrammarSheet> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _formulaCtrl;
  late final TextEditingController _summaryCtrl;
  late final TextEditingController _contrastCtrl;
  late String _state;
  late String _cefr;
  late String _category;
  bool _saving = false;

  final List<_PendingDrill> _pendingDrills = [];
  final Set<int> _removedCardIds = {};

  bool get _isEditing => widget.existingDetail != null;

  @override
  void initState() {
    super.initState();
    final t = widget.existingDetail?.topic;
    _titleCtrl = TextEditingController(text: t?.title ?? '');
    _formulaCtrl = TextEditingController(text: t?.formula ?? '');
    _summaryCtrl = TextEditingController(text: t?.summary ?? '');
    _contrastCtrl = TextEditingController(text: t?.contrastNote ?? '');
    _state = t?.state ?? GrammarState.queued.dbValue;
    _cefr = (t?.cefrLevel.isNotEmpty ?? false) ? t!.cefrLevel : 'B1';
    _category = t?.category ?? LanguageCatalog.grammarCategories.first;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _formulaCtrl.dispose();
    _summaryCtrl.dispose();
    _contrastCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty || _saving) {
      showProferoToast(
        context,
        title: 'Rule title required',
        subtitle: 'Enter a concise name for this grammar rule.',
      );
      return;
    }
    setState(() => _saving = true);

    final dao = ref.read(databaseProvider).grammarDao;
    final topicId = await dao.upsertTopicManual(
      existingId: widget.existingDetail?.topic.id,
      trackId: widget.track.id,
      title: title,
      cefrLevel: _cefr,
      category: _category,
      state: _state,
      formula: _formulaCtrl.text,
      summary: _summaryCtrl.text,
      contrastNote: _contrastCtrl.text,
    );

    for (final cardId in _removedCardIds) {
      await dao.deleteDrillCard(cardId);
    }

    for (final dr in _pendingDrills) {
      await dao.addDrillCardIfAbsent(
        topicId: topicId,
        trackId: widget.track.id,
        exerciseType: dr.type,
        prompt: dr.prompt,
        cue: dr.cue,
        answer: dr.answer,
        explanation: dr.explanation,
      );
    }

    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(
      context,
      title: _isEditing ? 'Rule updated' : 'Rule created',
      subtitle: title,
    );
  }

  Future<void> _addDrillDialog() async {
    var selectedType = GrammarExerciseType.cloze.dbValue;
    final promptCtrl = TextEditingController();
    final cueCtrl = TextEditingController();
    final answerCtrl = TextEditingController();
    final expCtrl = TextEditingController();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('ADD DRILL CARD', style: ProferoText.microLabel),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: GrammarExerciseType.values.map((t) {
                    final active = selectedType == t.dbValue;
                    return GestureDetector(
                      onTap: () =>
                          setDialogState(() => selectedType = t.dbValue),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? ProferoColors.textPrimary
                              : ProferoColors.amoled,
                          borderRadius:
                              BorderRadius.circular(ProferoRadii.pill),
                          border: Border.all(color: ProferoColors.hairline),
                        ),
                        child: Text(
                          t.badgeLabel,
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w600,
                            color: active
                                ? ProferoColors.amoled
                                : ProferoColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: promptCtrl,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ProferoColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Prompt (use _____ for cloze/conjugate)',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: cueCtrl,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ProferoColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Cue (infinitive, register, hint)',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: answerCtrl,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ProferoColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Exact expected answer',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: expCtrl,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 13,
                    color: ProferoColors.textPrimary,
                  ),
                  decoration: const InputDecoration(
                    hintText: '1-sentence explanation (optional)',
                  ),
                ),
              ],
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
                'Add',
                style: TextStyle(
                  color: ProferoColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final prompt = promptCtrl.text.trim();
    final cue = cueCtrl.text.trim();
    final answer = answerCtrl.text.trim();
    final exp = expCtrl.text.trim();
    promptCtrl.dispose();
    cueCtrl.dispose();
    answerCtrl.dispose();
    expCtrl.dispose();

    if (ok == true && prompt.isNotEmpty && answer.isNotEmpty) {
      setState(() {
        _pendingDrills.add(
          _PendingDrill(
            type: selectedType,
            prompt: prompt,
            cue: cue,
            answer: answer,
            explanation: exp,
          ),
        );
      });
    }
  }

  Future<void> _confirmDelete() async {
    final existing = widget.existingDetail?.topic;
    if (existing == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('DELETE RULE', style: ProferoText.microLabel),
        content: Text(
          'Delete "${existing.title}" along with its examples and drill cards?',
          style: const TextStyle(
            fontSize: 13,
            color: ProferoColors.textProse,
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
              'Delete',
              style: TextStyle(
                color: ProferoColors.accentTerracotta,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(databaseProvider).grammarDao.deleteTopic(existing.id);
    if (!mounted) return;
    // Close both edit sheet and underlying detail sheet safely
    Navigator.of(context).pop();
    Navigator.of(context).maybePop();
    showProferoToast(
      context,
      title: 'Rule deleted',
      subtitle: existing.title,
    );
  }

  @override
  Widget build(BuildContext context) {
    final existingCards = (widget.existingDetail?.cards ?? const <GrammarCard>[])
        .where((c) => !_removedCardIds.contains(c.id))
        .toList();

    return ProferoSheetFrame(
      title: _isEditing ? 'EDIT GRAMMAR RULE' : 'NEW GRAMMAR RULE',
      maxHeightFactor: 0.92,
      footer: ProferoPrimaryButton(
        label: _saving ? 'Saving…' : (_isEditing ? 'Save Rule' : 'Create Rule'),
        onPressed: _saving ? null : _save,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('STATE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Row(
              children: GrammarState.values.map((s) {
                final active = _state == s.dbValue;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: s == GrammarState.applied ? 0 : 6,
                    ),
                    child: GestureDetector(
                      onTap: () => setState(() => _state = s.dbValue),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: active
                              ? ProferoColors.textPrimary
                              : ProferoColors.amoled,
                          borderRadius:
                              BorderRadius.circular(ProferoRadii.pill),
                          border: Border.all(
                            color: active
                                ? ProferoColors.textPrimary
                                : ProferoColors.hairline,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          s.displayLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: active
                                ? ProferoColors.amoled
                                : ProferoColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            const Text('TITLE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _titleCtrl,
              style: const TextStyle(
                fontSize: 14,
                color: ProferoColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'e.g., Congiuntivo Presente',
              ),
            ),
            const SizedBox(height: 12),

            const Text('CEFR LEVEL', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: LanguageCatalog.grammarCefrLevels.map((lvl) {
                final active = _cefr == lvl;
                return GestureDetector(
                  onTap: () => setState(() => _cefr = lvl),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.textPrimary
                          : ProferoColors.amoled,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(color: ProferoColors.hairline),
                    ),
                    child: Text(
                      lvl,
                      style: ProferoText.mono(
                        size: 10.5,
                        color: active
                            ? ProferoColors.amoled
                            : ProferoColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            const Text('CATEGORY', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: LanguageCatalog.grammarCategories.map((cat) {
                final active = _category == cat;
                return GestureDetector(
                  onTap: () => setState(() => _category = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.activeChip
                          : ProferoColors.amoled,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active
                            ? ProferoColors.strongBorder
                            : ProferoColors.hairline,
                      ),
                    ),
                    child: Text(
                      cat.replaceAll('_', ' '),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                        color: active
                            ? ProferoColors.textPrimary
                            : ProferoColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            const Text('FORMULA', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _formulaCtrl,
              style: ProferoText.mono(
                size: 12,
                color: ProferoColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'e.g., V-て + もいいですか',
              ),
            ),
            const SizedBox(height: 12),

            const Text('RULE & USAGE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _summaryCtrl,
              maxLines: 3,
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'When and why to use this structure…',
              ),
            ),
            const SizedBox(height: 12),

            const Text('WATCH OUT / CONTRAST NOTE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _contrastCtrl,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Common trap or L1→L2 transfer note (optional)',
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'DRILL CARDS · ${existingCards.length + _pendingDrills.length}',
                  style: ProferoText.microLabel,
                ),
                ProferoInlineButton(
                  label: '+ Add Drill Card',
                  onPressed: _addDrillDialog,
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...existingCards.map(
              (c) => _RemovableDrillRow(
                typeLabel: GrammarExerciseType.fromDb(c.exerciseType).badgeLabel,
                prompt: c.prompt,
                onRemove: () => setState(() => _removedCardIds.add(c.id)),
              ),
            ),
            ..._pendingDrills.asMap().entries.map(
                  (entry) => _RemovableDrillRow(
                    typeLabel:
                        GrammarExerciseType.fromDb(entry.value.type).badgeLabel,
                    prompt: entry.value.prompt,
                    onRemove: () =>
                        setState(() => _pendingDrills.removeAt(entry.key)),
                  ),
                ),

            if (_isEditing) ...[
              const SizedBox(height: 18),
              Center(
                child: GestureDetector(
                  onTap: _confirmDelete,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                    child: Text(
                      'Delete Rule',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: ProferoColors.accentTerracotta,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PendingDrill {
  const _PendingDrill({
    required this.type,
    required this.prompt,
    required this.cue,
    required this.answer,
    required this.explanation,
  });

  final String type;
  final String prompt;
  final String cue;
  final String answer;
  final String explanation;
}

class _RemovableDrillRow extends StatelessWidget {
  const _RemovableDrillRow({
    required this.typeLabel,
    required this.prompt,
    required this.onRemove,
  });

  final String typeLabel;
  final String prompt;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: ProferoColors.amoled,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ProferoColors.subtleBorder),
      ),
      child: Row(
        children: [
          ProferoStateBadge(label: typeLabel),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              prompt,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: ProferoColors.textProse,
              ),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close_rounded,
              size: 16,
              color: ProferoColors.textMicro,
            ),
          ),
        ],
      ),
    );
  }
}
