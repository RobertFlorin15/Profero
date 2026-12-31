import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class EditEntrySheet extends ConsumerStatefulWidget {
  const EditEntrySheet({super.key, required this.entry});

  final LexicalEntry entry;

  static Future<void> show(
    BuildContext context, {
    required LexicalEntry entry,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => EditEntrySheet(entry: entry),
    );
  }

  @override
  ConsumerState<EditEntrySheet> createState() => _EditEntrySheetState();
}

class _EditEntrySheetState extends ConsumerState<EditEntrySheet> {
  late final TextEditingController _displayCtrl;
  late final TextEditingController _b2Ctrl;
  late final TextEditingController _noteCtrl;
  late String _state;
  late String _category;
  late String _register;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _displayCtrl = TextEditingController(text: e.displayChunk);
    _b2Ctrl = TextEditingController(text: e.b2Original ?? '');
    _noteCtrl = TextEditingController(text: e.note);
    _state = e.state;
    _category = e.category;
    _register = e.register;
  }

  @override
  void dispose() {
    _displayCtrl.dispose();
    _b2Ctrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final chunk = _displayCtrl.text.trim();
    if (chunk.isEmpty) return;
    await ref.read(databaseProvider).lexicalDao.updateEntryManual(
          entryId: widget.entry.id,
          displayChunk: chunk,
          category: _category,
          register: _register,
          note: _noteCtrl.text,
          b2Original: widget.entry.language == 'en' ? _b2Ctrl.text : null,
          newState: _state,
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(context, title: 'Entry updated');
  }

  @override
  Widget build(BuildContext context) {
    final isIt = widget.entry.language == 'it';
    final categories =
        isIt ? ProferoDefaults.itCategories : ProferoDefaults.enCategories;
    if (!categories.contains(_category)) {
      _category = categories.first;
    }

    return ProferoSheetFrame(
      title: 'EDIT ENTRY · ${widget.entry.language.toUpperCase()}',
      footer: ProferoPrimaryButton(
        label: 'Save Changes',
        onPressed: _save,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('LEXICAL STATE (MANUAL OVERRIDE)', style: ProferoText.microLabel),
            const SizedBox(height: 8),
            Row(
              children: [
                ('unknown', 'Unknown'),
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
                          fontWeight: active ? FontWeight.w600 : FontWeight.w500,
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
              style: const TextStyle(color: ProferoColors.textPrimary, fontSize: 13.5),
            ),
            if (!isIt) ...[
              const SizedBox(height: 12),
              const Text('B2 ORIGINAL PHRASING', style: ProferoText.microLabel),
              const SizedBox(height: 6),
              TextField(
                controller: _b2Ctrl,
                style: const TextStyle(color: ProferoColors.textProse, fontSize: 13),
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
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: active ? ProferoColors.activeChip : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active ? ProferoColors.strongBorder : ProferoColors.hairline,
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
              children: ProferoDefaults.registers.map((r) {
                final active = r == _register;
                return GestureDetector(
                  onTap: () => setState(() => _register = r),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: active ? ProferoColors.activeChip : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: active ? ProferoColors.strongBorder : ProferoColors.hairline,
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
              style: const TextStyle(color: ProferoColors.textProse, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
