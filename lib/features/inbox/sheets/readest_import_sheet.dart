import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/daos/inbox_dao.dart';
import 'package:profero/domain/services/readest_parser.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class ReadestImportSheet extends ConsumerStatefulWidget {
  const ReadestImportSheet({
    super.key,
    this.initialContent,
    this.initialFileName,
  });

  final String? initialContent;
  final String? initialFileName;

  static Future<void> show(
    BuildContext context, {
    String? initialContent,
    String? initialFileName,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => ReadestImportSheet(
        initialContent: initialContent,
        initialFileName: initialFileName,
      ),
    );
  }

  @override
  ConsumerState<ReadestImportSheet> createState() => _ReadestImportSheetState();
}

class _ReadestImportSheetState extends ConsumerState<ReadestImportSheet> {
  String? _fileName;
  ReadestParseResult? _result;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.initialContent != null && widget.initialContent!.trim().isNotEmpty) {
      Future.microtask(
        () => _parseRaw(widget.initialContent!, widget.initialFileName ?? 'shared_export'),
      );
    }
  }

  Future<void> _pickFile() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['json', 'md', 'markdown', 'txt'],
      );
      if (files.isEmpty) {
        if (mounted) setState(() => _busy = false);
        return;
      }
      final file = files.first;
      String content;
      if (file.path != null) {
        content = await File(file.path!).readAsString();
      } else {
        throw const FormatException('Could not read selected file path.');
      }
      await _parseRaw(content, file.name);
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'Failed to read file: $e';
          _busy = false;
        });
      }
    }
  }

  Future<void> _parseRaw(String content, String fileName) async {
    final db = ref.read(databaseProvider);
    final lang = ref.read(activeLanguageProvider);
    final settings = await db.settingsDao.getSettings();
    final existing = await db.inboxDao.getExistingHashesAndCfis(lang);
    final parsed = ReadestParser.parse(
      content,
      language: lang,
      colorMap: settings.colorMapFor(lang),
      existingKeys: existing,
      fileName: fileName,
    );
    if (!mounted) return;
    setState(() {
      _fileName = fileName;
      _result = parsed;
      _busy = false;
      _error = parsed.highlights.isEmpty && parsed.skippedDuplicates == 0
          ? 'No highlights detected in this file.'
          : null;
    });
  }

  Future<void> _commit() async {
    final result = _result;
    if (result == null) return;
    final selected = result.highlights.where((h) => h.selected).toList();
    if (selected.isEmpty) return;

    final lang = ref.read(activeLanguageProvider);
    final db = ref.read(databaseProvider);
    final inserted = await db.inboxDao.insertBatchDedup(
      selected
          .map(
            (h) => InboxInsertCandidate(
              language: lang,
              text: h.text,
              bookTitle: h.bookTitle,
              chapter: h.chapter,
              cfi: h.cfi,
              rawColor: h.rawColor,
              intent: h.intent,
              sourceType: h.sourceType,
            ),
          )
          .toList(),
    );

    if (!mounted) return;
    Navigator.of(context).pop();
    showProferoToast(
      context,
      title: 'Readest highlights imported',
      subtitle: '$inserted added to ${lang.toUpperCase()} Inbox.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(activeLanguageProvider);
    final settings = ref.watch(settingsStreamProvider).value;
    final colorMap = settings?.colorMapFor(lang) ??
        (lang == 'it'
            ? ProferoDefaults.defaultItColorMap
            : ProferoDefaults.defaultEnColorMap);

    final result = _result;
    final selectedCount =
        result?.highlights.where((h) => h.selected).length ?? 0;

    return ProferoSheetFrame(
      title: 'READEST EXPORT · IMPORT',
      maxHeightFactor: 0.90,
      footer: result == null
          ? ProferoPrimaryButton(
              label: _busy ? 'Reading...' : 'Choose .json / .md / .txt',
              onPressed: _busy ? null : _pickFile,
            )
          : ProferoPrimaryButton(
              label: selectedCount == 0
                  ? 'Select highlights to import'
                  : 'Import $selectedCount Highlight${selectedCount == 1 ? '' : 's'}',
              onPressed: selectedCount > 0 ? _commit : null,
            ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (result != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ProferoColors.amoled,
                  borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
                  border: Border.all(color: ProferoColors.hairline),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _fileName ?? result.detectedBookTitle,
                            overflow: TextOverflow.ellipsis,
                            style: ProferoText.mono(
                              size: 11.5,
                              color: ProferoColors.textPrimary,
                              weight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${result.detectedFormat} · ${result.highlights.length} new · ${result.skippedDuplicates} skipped',
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: ProferoColors.textMicro,
                              fontFeatures: ProferoText.tabular,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ProferoStateBadge(label: lang.toUpperCase()),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              const Text(
                'Auto-detects Readest JSON (exact highlight colors & CFI) or Markdown/Plain Text exports, skipping duplicates automatically.',
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.5,
                  color: ProferoColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
            ],

            if (_error != null) ...[
              Text(
                _error!,
                style: const TextStyle(
                  fontSize: 12,
                  color: ProferoColors.accentTerracotta,
                ),
              ),
              const SizedBox(height: 10),
            ],

            const Text('COLOR → INTENT MAPPING', style: ProferoText.microLabel),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: ProferoColors.amoled,
                borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
                border: Border.all(color: ProferoColors.hairline),
              ),
              child: Column(
                children: ['yellow', 'blue', 'red'].map((c) {
                  final intent = colorMap[c] ?? '';
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      border: c == 'red'
                          ? null
                          : const Border(
                              bottom: BorderSide(
                                color: ProferoColors.subtleBorder,
                              ),
                            ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(ProferoRadii.pill),
                                border: Border.all(
                                  color: ProferoColors.strongBorder,
                                ),
                              ),
                              child: Text(
                                c.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.9,
                                  color: ProferoColors.textProse,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '→',
                              style: TextStyle(
                                fontSize: 11,
                                color: ProferoColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          intent,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            if (result != null && result.highlights.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Text(
                'PREVIEW · SELECT TO IMPORT',
                style: ProferoText.microLabel,
              ),
              const SizedBox(height: 6),
              ...result.highlights.map((h) {
                final meta = [
                  if (h.chapter != null && h.chapter!.isNotEmpty) h.chapter!,
                  if (h.rawColor != null && h.rawColor!.isNotEmpty)
                    h.rawColor!.toUpperCase(),
                  h.intent,
                ].join(' · ');

                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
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
                          checked: h.selected,
                          onChanged: (v) => setState(() => h.selected = v),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '“${h.text}”',
                              style: const TextStyle(
                                fontSize: 12.5,
                                height: 1.45,
                                color: ProferoColors.textProse,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              meta,
                              style: ProferoText.mono(
                                size: 10,
                                color: ProferoColors.textMicro,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }
}
