import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class InboxScreen extends ConsumerWidget {
  const InboxScreen({
    super.key,
    required this.onOpenReadestImport,
    required this.onOpenQuickCapture,
    required this.onCopyBrief,
  });

  final VoidCallback onOpenReadestImport;
  final VoidCallback onOpenQuickCapture;
  final VoidCallback onCopyBrief;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(pendingInboxProvider);
    final items = itemsAsync.value ?? const <InboxItem>[];
    final selectedCount = items.where((i) => i.isSelected).length;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'READEST INBOX · ${items.length}',
                          style: ProferoText.microLabel,
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Select context',
                          style: ProferoText.screenTitle,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      ProferoInlineButton(
                        label: '+ Import .md',
                        onPressed: onOpenReadestImport,
                      ),
                      const SizedBox(width: 6),
                      ProferoInlineButton(
                        label: '+ Capture',
                        onPressed: onOpenQuickCapture,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(height: 1, thickness: 1, color: ProferoColors.subtleBorder),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 110),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'No pending highlights',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: ProferoColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Import a Readest export (.json / .md) or share\na sentence from any app to populate your brief.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  height: 1.5,
                                  color: ProferoColors.textMicro,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ProferoPrimaryButton(
                                    label: 'Import Readest',
                                    compact: true,
                                    fullWidth: false,
                                    onPressed: onOpenReadestImport,
                                  ),
                                  const SizedBox(width: 8),
                                  ProferoSecondaryButton(
                                    label: 'Quick Capture',
                                    compact: true,
                                    fullWidth: false,
                                    onPressed: onOpenQuickCapture,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.only(bottom: 152),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const Divider(
                          height: 1,
                          thickness: 1,
                          color: ProferoColors.subtleBorder,
                        ),
                        itemBuilder: (context, idx) {
                          final item = items[idx];
                          final metaLine = item.chapter != null &&
                                  item.chapter!.isNotEmpty
                              ? '${item.bookTitle} · ${item.chapter}'
                              : item.bookTitle;
                          final intentUpper = item.intent.toUpperCase();
                          final dotColor = intentUpper.contains('RO')
                              ? ProferoColors.accentTerracotta
                              : intentUpper.contains('C1')
                                  ? ProferoColors.accentSage
                                  : ProferoColors.textMicro;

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
                              ref.read(databaseProvider).inboxDao.deleteItem(item.id);
                            },
                            child: GestureDetector(
                              onTap: () => ref
                                  .read(databaseProvider)
                                  .inboxDao
                                  .toggleSelected(item.id, !item.isSelected),
                              behavior: HitTestBehavior.opaque,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 13),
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
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.textContent,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              height: 1.5,
                                              color: ProferoColors.textProse,
                                            ),
                                          ),
                                          const SizedBox(height: 7),
                                          Text(
                                            metaLine,
                                            style: ProferoText.mono(
                                              size: 10.5,
                                              color: ProferoColors.textMicro,
                                              height: 1.3,
                                            ),
                                          ),
                                          const SizedBox(height: 3),
                                          Row(
                                            children: [
                                              ProferoDot(color: dotColor),
                                              const SizedBox(width: 6),
                                              Text(
                                                intentUpper,
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  letterSpacing: 1.0,
                                                  color: ProferoColors.textSecondary,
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

        // Fixed sticky footer bar sitting cleanly above floating bottom nav pill
        Positioned(
          left: 22,
          right: 22,
          bottom: 80,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: ProferoColors.surface,
              borderRadius: BorderRadius.circular(ProferoRadii.card),
              border: Border.all(color: ProferoColors.hairline, width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    '$selectedCount selected for Brief',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: ProferoColors.textProse,
                      fontFeatures: ProferoText.tabular,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ProferoPrimaryButton(
                  label: 'Copy Brief',
                  compact: true,
                  fullWidth: false,
                  onPressed: onCopyBrief,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
