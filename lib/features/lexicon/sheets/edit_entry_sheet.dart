import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class EditEntrySheet extends ConsumerStatefulWidget {
  const EditEntrySheet({
    super.key,
    required this.entry,
    required this.track,
  });

  final LexicalEntry entry;
  final LanguageTrack track;

  static Future<void> show(
    BuildContext context, {
    required LexicalEntry entry,
    required LanguageTrack track,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => EditEntrySheet(entry: entry, track: track),
    );
  }

  @override
  ConsumerState<EditEntrySheet> createState() => _EditEntrySheetState();
}

class _EditEntrySheetState extends ConsumerState<EditEntrySheet> {
  late final TextEditingController _displayCtrl;
  late final TextEditingController _translationCtrl;
  late final TextEditingController _pronunciationCtrl;
  late final TextEditingController _baseCtrl;
  late final TextEditingController _noteCtrl;
  late String _state;
  late String _category;
  late String _register;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _displayCtrl = TextEditingController(text: e.displayChunk);
    _translationCtrl = TextEditingController(text: e.translation ?? '');
    _pronunciationCtrl = TextEditingController(text: e.pronunciation ?? '');
    _baseCtrl = TextEditingController(text: e.basePhrasing ?? '');
    _noteCtrl = TextEditingController(text: e.note);
    _state = e.state;
    _category = e.category;
    _register = e.register;
  }

  @override
  void dispose() {
    _displayCtrl.dispose();
    _translationCtrl.dispose();
    _pronunciationCtrl.dispose();
    _baseCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final chunk = _displayCtrl.text.trim();
    if (chunk.isEmpty) return;
    await ref.read(databaseProvider).lexicalDao.updateEntryManual(
          entryId: widget.entry.id,
          displayChunk: chunk,
          translation: _translationCtrl.text,
          pronunciation: _pronunciationCtrl.text,
          category: _category,
          register: _register,
          note: _noteCtrl.text,
          basePhrasing: _baseCtrl.text,
          newState: _state,
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(context, title: 'Entry updated');
  }

  Future<void> _confirmDelete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('DELETE ENTRY', style: ProferoText.microLabel),
        content: Text(
          'Delete “${widget.entry.displayChunk}” and its FSRS card?',
          style: const TextStyle(
            fontSize: 13.5,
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
    if (ok != true) return;
    await ref.read(databaseProvider).lexicalDao.deleteEntry(widget.entry.id);
    if (!mounted) return;
    Navigator.of(context).pop(); // close edit sheet
    Navigator.of(context).maybePop(); // close detail sheet underneath
    showProferoToast(context, title: 'Entry deleted');
  }

  @override
  Widget build(BuildContext context) {
    final track = widget.track;
    final categories = track.categoryOptions;
    if (!categories.contains(_category)) {
      _category = categories.first;
    }
    final showBasePhrasing =
        track.learningScenario == LearningScenario.levelUp ||
            (widget.entry.basePhrasing?.trim().isNotEmpty ?? false);

    return ProferoSheetFrame(
      title: 'EDIT ENTRY · ${track.targetLangCode.toUpperCase()}',
      footer: ProferoPrimaryButton(
        label: 'Save Changes',
        onPressed: _save,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'LEXICAL STATE (MANUAL OVERRIDE)',
              style: ProferoText.microLabel,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ('unknown', 'New'),
                ('passive_recognized', 'Passive'),
                ('active_used', 'Active'),
              ].map((opt) {
                final active = _state == opt.$1;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _state = opt.$1),
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: active
                            ? (opt.$1 == 'active_used'
                                ? ProferoColors.accentSage
                                : ProferoColors.textPrimary)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(ProferoRadii.pill),
                        border: Border.all(
                          color: active
                              ? Colors.transparent
                              : ProferoColors.hairline,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        opt.$2,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              active ? FontWeight.w600 : FontWeight.w500,
                          color: active
                              ? ProferoColors.amoled
                              : ProferoColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            const Text('DISPLAY CHUNK', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _displayCtrl,
              style: const TextStyle(
                color: ProferoColors.textPrimary,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 12),
            const Text('TRANSLATION (OPTIONAL)', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _translationCtrl,
              style: const TextStyle(
                color: ProferoColors.textProse,
                fontSize: 13,
              ),
              decoration: InputDecoration(
                hintText: 'Meaning in ${track.nativeLangName}',
              ),
            ),
            if (track.usesNonLatinScript ||
                (widget.entry.pronunciation?.trim().isNotEmpty ?? false)) ...[
              const SizedBox(height: 12),
              const Text(
                'PRONUNCIATION / READING',
                style: ProferoText.microLabel,
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _pronunciationCtrl,
                style: ProferoText.mono(
                  size: 12.5,
                  color: ProferoColors.textProse,
                ),
                decoration: const InputDecoration(
                  hintText: 'e.g., romaji, pinyin, transliteration',
                ),
              ),
            ],
            if (showBasePhrasing) ...[
              const SizedBox(height: 12),
              Text(
                'BASE PHRASING (${track.currentLevel.toUpperCase()})',
                style: ProferoText.microLabel,
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _baseCtrl,
                style: const TextStyle(
                  color: ProferoColors.textProse,
                  fontSize: 13,
                ),
              ),
            ],
            const SizedBox(height: 12),
            const Text('CATEGORY', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: categories.map((c) {
                final active = c == _category;
                return GestureDetector(
                  onTap: () => setState(() => _category = c),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.activeChip
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active
                            ? ProferoColors.strongBorder
                            : ProferoColors.hairline,
                      ),
                    ),
                    child: Text(
                      formatCategoryLabel(c),
                      style: TextStyle(
                        fontSize: 10,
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
            const Text('REGISTER', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: LanguageCatalog.registers.map((r) {
                final active = r == _register;
                return GestureDetector(
                  onTap: () => setState(() => _register = r),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.activeChip
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active
                            ? ProferoColors.strongBorder
                            : ProferoColors.hairline,
                      ),
                    ),
                    child: Text(
                      r.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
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
            const Text('NUANCE NOTE', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            TextField(
              controller: _noteCtrl,
              maxLines: 3,
              style: const TextStyle(
                color: ProferoColors.textProse,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _confirmDelete,
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(ProferoRadii.pill),
                  border: Border.all(color: const Color(0x66C98A7A)),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Delete Entry',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: ProferoColors.accentTerracotta,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
