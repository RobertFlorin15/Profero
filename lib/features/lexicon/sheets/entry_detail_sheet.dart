import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/lexicon/sheets/edit_entry_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class EntryDetailSheet extends ConsumerWidget {
  const EntryDetailSheet({
    super.key,
    required this.entryId,
    required this.track,
    required this.onReviewNow,
  });

  final int entryId;
  final LanguageTrack track;
  final VoidCallback onReviewNow;

  static Future<void> show(
    BuildContext context, {
    required int entryId,
    required LanguageTrack track,
    required VoidCallback onReviewNow,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => EntryDetailSheet(
        entryId: entryId,
        track: track,
        onReviewNow: onReviewNow,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(entryDetailProvider(entryId));
    final bundle = detailAsync.value;

    if (bundle == null) {
      return const ProferoSheetFrame(
        title: 'ENTRY DETAIL',
        closeLabel: 'Close',
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: ProferoColors.textPrimary,
            ),
          ),
        ),
      );
    }

    final e = bundle.entry;
    final card = bundle.activeCard;
    final fmt = DateFormat('MMM dd');
    final langCode = track.targetLangCode.toUpperCase();

    String? dateFor(String targetState) {
      final matches = bundle.transitions.where((t) => t.toState == targetState);
      if (matches.isEmpty) return null;
      return fmt.format(matches.last.createdAt.toLocal());
    }

    final unknownDate = dateFor('unknown') ?? fmt.format(e.createdAt.toLocal());
    final passiveDate = dateFor('passive_recognized');
    final activeDate = dateFor('active_used');

    final sourceExample = bundle.examples
        .where((ex) => ex.kind != 'user_produced')
        .firstOrNull;
    final producedExample = bundle.examples
        .where((ex) => ex.kind == 'user_produced')
        .lastOrNull;
    final hasMeaningOrReading =
        (e.translation != null && e.translation!.trim().isNotEmpty) ||
            (e.pronunciation != null && e.pronunciation!.trim().isNotEmpty);

    return ProferoSheetFrame(
      title: 'ENTRY DETAIL · $langCode',
      closeLabel: 'Close',
      maxHeightFactor: 0.92,
      footer: Row(
        children: [
          Expanded(
            flex: 10,
            child: ProferoSecondaryButton(
              label: 'Edit Entry',
              onPressed: () =>
                  EditEntrySheet.show(context, entry: e, track: track),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 12,
            child: ProferoPrimaryButton(
              label: card == null ? 'No Card' : 'Review Now',
              onPressed: card == null
                  ? null
                  : () {
                      Navigator.of(context).pop();
                      onReviewNow();
                    },
            ),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    e.displayChunk,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.35,
                      color: ProferoColors.textPrimary,
                      height: 1.25,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ProferoStateBadge(
                  label: formatStateShort(e.state),
                  tone: e.state == 'active_used'
                      ? BadgeTone.sage
                      : e.isInterference
                          ? BadgeTone.terra
                          : BadgeTone.neutral,
                ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              '${formatCategoryLabel(e.category)} · ${e.register.toUpperCase()} · ID: ${langCode}_${e.id.toString().padLeft(3, '0')}',
              style: ProferoText.microLabel.copyWith(fontSize: 10),
            ),

            // State History 3-node timeline
            _DetailSection(
              label: 'STATE HISTORY',
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Positioned(
                      top: 6.5,
                      left: 52,
                      right: 52,
                      child: Container(
                        height: 1,
                        color: ProferoColors.strongBorder,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _TimelineNode(
                          label: 'New',
                          date: unknownDate,
                          done: true,
                        ),
                        _TimelineNode(
                          label: 'Passive',
                          date: passiveDate ?? '—',
                          done: e.state == 'passive_recognized' ||
                              e.state == 'active_used',
                        ),
                        _TimelineNode(
                          label: 'Active',
                          date: activeDate ?? '—',
                          done: e.state == 'active_used',
                          sage: e.state == 'active_used',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            if (hasMeaningOrReading)
              _DetailSection(
                label: 'MEANING & READING',
                child: _DetailBlock(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (e.pronunciation != null &&
                          e.pronunciation!.trim().isNotEmpty)
                        Text(
                          e.pronunciation!,
                          style: ProferoText.mono(
                            size: 11,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      if (e.translation != null &&
                          e.translation!.trim().isNotEmpty) ...[
                        if (e.pronunciation != null &&
                            e.pronunciation!.trim().isNotEmpty)
                          const SizedBox(height: 3),
                        Text(
                          '“${e.translation}”',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: ProferoColors.textPrimary,
                          ),
                        ),
                      ],
                      if (e.note.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          e.note,
                          style: const TextStyle(
                            fontSize: 11.5,
                            height: 1.42,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

            if (e.basePhrasing != null && e.basePhrasing!.trim().isNotEmpty)
              _DetailSection(
                label: '${track.levelRangeLabel.toUpperCase()} UPGRADE',
                child: _DetailBlock(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '“${e.basePhrasing}”',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: ProferoColors.textMicro,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '“${e.displayChunk}”',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: ProferoColors.accentSage,
                        ),
                      ),
                      if (e.note.isNotEmpty && !hasMeaningOrReading) ...[
                        const SizedBox(height: 4),
                        Text(
                          e.note,
                          style: const TextStyle(
                            fontSize: 11.5,
                            height: 1.4,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

            if (e.isInterference)
              _DetailSection(
                label: '${track.interferencePairLabel} INTERFERENCE',
                child: _DetailBlock(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (e.sourceTransfer != null &&
                          e.sourceTransfer!.isNotEmpty)
                        Text(
                          e.sourceTransfer!,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: ProferoColors.accentTerracotta,
                          ),
                        ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        children: [
                          if (e.userSaid != null && e.userSaid!.isNotEmpty)
                            Text(
                              e.userSaid!,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: ProferoColors.textMicro,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          if (e.naturalTarget != null &&
                              e.naturalTarget!.isNotEmpty)
                            Text(
                              e.naturalTarget!,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: ProferoColors.textPrimary,
                              ),
                            ),
                        ],
                      ),
                      if (e.note.isNotEmpty && !hasMeaningOrReading) ...[
                        const SizedBox(height: 4),
                        Text(
                          e.note,
                          style: const TextStyle(
                            fontSize: 11.5,
                            height: 1.4,
                            color: ProferoColors.textSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

            _DetailSection(
              label: 'CONTEXT & PRODUCTION',
              child: _DetailBlock(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (sourceExample != null) ...[
                      Text(
                        'SOURCE · ${(sourceExample.sourceLabel ?? 'PRACTICE').toUpperCase()}',
                        style: ProferoText.mono(
                          size: 9,
                          color: ProferoColors.textMicro,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        sourceExample.sentence,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          color: ProferoColors.textProse,
                        ),
                      ),
                    ],
                    if (producedExample != null) ...[
                      if (sourceExample != null) ...[
                        const SizedBox(height: 8),
                        const Divider(
                          height: 1,
                          color: ProferoColors.subtleBorder,
                        ),
                        const SizedBox(height: 8),
                      ],
                      Row(
                        children: [
                          const ProferoDot(color: ProferoColors.accentSage),
                          const SizedBox(width: 6),
                          Text(
                            'PRODUCED · ${fmt.format(producedExample.createdAt.toLocal()).toUpperCase()}',
                            style: ProferoText.mono(
                              size: 9,
                              color: ProferoColors.accentSage,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '“${producedExample.sentence}”',
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.45,
                          color: ProferoColors.textProse,
                        ),
                      ),
                    ],
                    if (sourceExample == null && producedExample == null)
                      const Text(
                        'No examples logged yet.',
                        style: TextStyle(
                          fontSize: 12,
                          color: ProferoColors.textMicro,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            if (card != null)
              _DetailSection(
                label: 'FSRS CLOZE CARD',
                child: _DetailBlock(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        card.prompt,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.45,
                          color: ProferoColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Divider(height: 1, color: ProferoColors.subtleBorder),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: _MetaKv(
                              label: 'STABILITY',
                              value: card.stability != null
                                  ? '${card.stability!.toStringAsFixed(1)}d'
                                  : '—',
                            ),
                          ),
                          Expanded(
                            child: _MetaKv(
                              label: 'DIFFICULTY',
                              value: card.difficulty != null
                                  ? card.difficulty!.toStringAsFixed(1)
                                  : '—',
                            ),
                          ),
                          Expanded(
                            child: _MetaKv(
                              label: 'NEXT DUE',
                              value: _formatDueShort(card),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatDueShort(FsrsCard card) {
    final diff = card.dueAt.difference(DateTime.now().toUtc());
    if (diff.isNegative) return 'Now';
    return formatInterval(diff);
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.only(top: 10),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: ProferoColors.hairline)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: ProferoText.microLabel),
          child,
        ],
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: ProferoColors.amoled,
        borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
        border: Border.all(color: ProferoColors.hairline),
      ),
      child: child,
    );
  }
}

class _TimelineNode extends StatelessWidget {
  const _TimelineNode({
    required this.label,
    required this.date,
    required this.done,
    this.sage = false,
  });

  final String label;
  final String date;
  final bool done;
  final bool sage;

  @override
  Widget build(BuildContext context) {
    final dotColor = sage
        ? ProferoColors.accentSage
        : done
            ? ProferoColors.textPrimary
            : ProferoColors.surface;
    return Column(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: sage
                  ? ProferoColors.accentSage
                  : done
                      ? ProferoColors.textPrimary
                      : ProferoColors.textMicro,
              width: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: sage ? ProferoColors.accentSage : ProferoColors.textProse,
          ),
        ),
        Text(
          date,
          style: const TextStyle(
            fontSize: 10,
            color: ProferoColors.textMicro,
            fontFeatures: ProferoText.tabular,
          ),
        ),
      ],
    );
  }
}

class _MetaKv extends StatelessWidget {
  const _MetaKv({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            letterSpacing: 0.9,
            color: ProferoColors.textMicro,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: ProferoText.mono(
            size: 12.5,
            color: ProferoColors.textPrimary,
            weight: FontWeight.w500,
            tabularFigures: true,
          ),
        ),
      ],
    );
  }
}
