import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class InboxScreen extends ConsumerStatefulWidget {
  const InboxScreen({
    super.key,
    required this.track,
    required this.onOpenReadestImport,
    required this.onOpenQuickCapture,
    required this.onCopyBrief,
  });

  final LanguageTrack track;
  final VoidCallback onOpenReadestImport;
  final VoidCallback onOpenQuickCapture;
  final VoidCallback onCopyBrief;

  @override
  ConsumerState<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends ConsumerState<InboxScreen> {
  final Set<String> _expanded = {};

  void _openAddSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => ProferoSheetFrame(
        title: 'ADD TO INBOX',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ProferoSecondaryButton(
              label: 'Quick Capture',
              onPressed: () {
                Navigator.of(ctx).pop();
                widget.onOpenQuickCapture();
              },
            ),
            const SizedBox(height: 8),
            ProferoSecondaryButton(
              label: 'Import File / Readest (.json / .md)',
              onPressed: () {
                Navigator.of(ctx).pop();
                widget.onOpenReadestImport();
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _dotColorForIntent(String intent) {
    final lower = intent.toLowerCase();
    if (lower.contains('watch') ||
        lower.contains('→') ||
        lower.contains('transfer') ||
        lower.contains('confusing')) {
      return ProferoColors.accentTerracotta;
    }
    if (lower.contains('collocation') ||
        lower.contains('core phrase') ||
        lower.contains('upgrade')) {
      return ProferoColors.accentSage;
    }
    return ProferoColors.textMicro;
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(pendingInboxProvider);
    final items = itemsAsync.value ?? const <InboxItem>[];
    final selectedCount = items.where((i) => i.isSelected).length;
    final isBeginner =
        widget.track.learningScenario == LearningScenario.beginner;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Inbox', style: ProferoText.screenTitle),
                  ProferoIconButton(
                    icon: Icons.add_rounded,
                    label: 'Add highlight',
                    onPressed: _openAddSheet,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(
                height: 1,
                thickness: 1,
                color: ProferoColors.subtleBorder,
              ),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 110),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'No pending captures',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: ProferoColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                isBeginner
                                    ? 'Save a phrase from a lesson or podcast,\nor tap Copy Brief to practice with Focus Topics.'
                                    : 'Import a Readest / Markdown export or share\na sentence from any app to anchor your brief.',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.5,
                                  color: ProferoColors.textMicro,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: isBeginner
                                    ? [
                                        ProferoPrimaryButton(
                                          label: 'Quick Capture',
                                          compact: true,
                                          fullWidth: false,
                                          onPressed: widget.onOpenQuickCapture,
                                        ),
                                        const SizedBox(width: 8),
                                        ProferoSecondaryButton(
                                          label: 'Import File',
                                          compact: true,
                                          fullWidth: false,
                                          onPressed: widget.onOpenReadestImport,
                                        ),
                                      ]
                                    : [
                                        ProferoPrimaryButton(
                                          label: 'Import Readest',
                                          compact: true,
                                          fullWidth: false,
                                          onPressed: widget.onOpenReadestImport,
                                        ),
                                        const SizedBox(width: 8),
                                        ProferoSecondaryButton(
                                          label: 'Quick Capture',
                                          compact: true,
                                          fullWidth: false,
                                          onPressed: widget.onOpenQuickCapture,
                                        ),
                                      ],
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.only(bottom: 152),
                        itemCount: items.length + 1,
                        separatorBuilder: (_, idx) => idx < items.length - 1
                            ? const Divider(
                                height: 1,
                                thickness: 1,
                                color: ProferoColors.subtleBorder,
                              )
                            : const SizedBox.shrink(),
                        itemBuilder: (context, idx) {
                          if (idx == items.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 18),
                              child: Text(
                                'No highlights? Use Focus Topics in Copy Brief.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: ProferoColors.textMuted,
                                ),
                              ),
                            );
                          }
                          final item = items[idx];
                          final dotColor = _dotColorForIntent(item.intent);

                          return Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 16),
                              color: ProferoColors.surface,
                              child: const Text(
                                'Remove',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ProferoColors.accentTerracotta,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            onDismissed: (_) {
                              ref
                                  .read(databaseProvider)
                                  .inboxDao
                                  .deleteItem(item.id);
                            },
                            child: GestureDetector(
                              onTap: () => ref
                                  .read(databaseProvider)
                                  .inboxDao
                                  .toggleSelected(item.id, !item.isSelected),
                              onLongPress: () => setState(() {
                                if (!_expanded.remove(item.id)) {
                                  _expanded.add(item.id);
                                }
                              }),
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: ProferoCheckbox(
                                        checked: item.isSelected,
                                        circular: true,
                                        onChanged: (v) => ref
                                            .read(databaseProvider)
                                            .inboxDao
                                            .toggleSelected(item.id, v),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.textContent,
                                            maxLines:
                                                _expanded.contains(item.id)
                                                    ? null
                                                    : 3,
                                            overflow:
                                                _expanded.contains(item.id)
                                                    ? null
                                                    : TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              height: 1.5,
                                              color: ProferoColors.textProse,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              ProferoDot(color: dotColor),
                                              const SizedBox(width: 7),
                                              Expanded(
                                                child: Text(
                                                  (item.section != null &&
                                                          item.section!
                                                              .isNotEmpty)
                                                      ? '${item.intent} · ${item.sourceTitle} · ${item.section}'
                                                      : '${item.intent} · ${item.sourceTitle}',
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                    color:
                                                        ProferoColors.textMicro,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),

        Positioned(
          left: 22,
          right: 22,
          bottom: 80,
          child: ProferoPrimaryButton(
            label: selectedCount == 0
                ? 'Copy Brief'
                : 'Copy Brief · $selectedCount selected',
            onPressed: widget.onCopyBrief,
          ),
        ),
      ],
    );
  }
}
