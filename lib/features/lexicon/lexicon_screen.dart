import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/system_prompts.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/daos/lexical_dao.dart';
import 'package:profero/features/lexicon/sheets/entry_detail_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class LexiconScreen extends ConsumerStatefulWidget {
  const LexiconScreen({
    super.key,
    required this.onReviewEntryCard,
  });

  final ValueChanged<ReviewStartTarget> onReviewEntryCard;

  @override
  ConsumerState<LexiconScreen> createState() => _LexiconScreenState();
}

class ReviewStartTarget {
  const ReviewStartTarget({required this.entryId});
  final int entryId;
}

class _LexiconScreenState extends ConsumerState<LexiconScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  bool _showFacetPanel = false;
  String _segment = 'passive';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _selectSegment(String seg) {
    setState(() => _segment = seg);
    ref.read(lexiconFilterProvider.notifier).setSegment(seg);
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(activeLanguageProvider);
    final isIt = lang == 'it';
    final counts = ref.watch(lexiconCountsProvider).value;
    final filter = ref.watch(lexiconFilterProvider);
    final items = ref.watch(filteredLexiconProvider).value ?? const [];

    // Keep segment valid when toggling EN <-> IT
    if (isIt && _segment == 'diffs') {
      WidgetsBinding.instance.addPostFrameCallback((_) => _selectSegment('passive'));
    } else if (!isIt && _segment == 'trap') {
      WidgetsBinding.instance.addPostFrameCallback((_) => _selectSegment('passive'));
    }

    final categories =
        isIt ? ProferoDefaults.itCategories : ProferoDefaults.enCategories;

    return Padding(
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
                      isIt
                          ? 'INTERFERENCE RADAR'
                          : (_segment == 'diffs'
                              ? 'LEXICAL GRAPH · UPGRADES'
                              : 'LEXICAL GRAPH'),
                      style: ProferoText.microLabel,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isIt ? 'Italian · RO → IT' : 'English B2 → C1',
                      style: ProferoText.screenTitle,
                    ),
                  ],
                ),
              ),
              if (_segment == 'diffs' && !isIt)
                ProferoStateBadge(
                  label: '${counts?.c1Diffs ?? 0} UPGRADES',
                  tone: BadgeTone.sage,
                )
              else if (_segment == 'trap' && isIt)
                ProferoStateBadge(
                  label: '${counts?.interferences ?? 0} TRAPS',
                  tone: BadgeTone.terra,
                )
              else
                ProferoInlineButton(
                  label: _showFacetPanel ? 'Hide' : 'Filter',
                  onPressed: () =>
                      setState(() => _showFacetPanel = !_showFacetPanel),
                ),
            ],
          ),
          const SizedBox(height: 10),

          // Search bar
          TextField(
            controller: _searchCtrl,
            onChanged: (v) =>
                ref.read(lexiconFilterProvider.notifier).setSearchQuery(v),
            style: const TextStyle(
              fontSize: 13,
              color: ProferoColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'Search chunks, notes, books…',
              isDense: true,
              prefixIcon: const Icon(
                Icons.search_rounded,
                size: 16,
                color: ProferoColors.textMicro,
              ),
              suffixIcon: _searchCtrl.text.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _searchCtrl.clear();
                        ref
                            .read(lexiconFilterProvider.notifier)
                            .setSearchQuery('');
                      },
                      child: const Icon(
                        Icons.close_rounded,
                        size: 15,
                        color: ProferoColors.textMicro,
                      ),
                    )
                  : null,
            ),
          ),

          const SizedBox(height: 8),

          if (_showFacetPanel) ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FacetChip(
                    label: 'Unknown',
                    active: filter.states.contains('unknown'),
                    onTap: () => ref
                        .read(lexiconFilterProvider.notifier)
                        .toggleState('unknown'),
                  ),
                  const SizedBox(width: 6),
                  _FacetChip(
                    label: 'Passive',
                    active: filter.states.contains('passive_recognized'),
                    onTap: () => ref
                        .read(lexiconFilterProvider.notifier)
                        .toggleState('passive_recognized'),
                  ),
                  const SizedBox(width: 6),
                  _FacetChip(
                    label: 'Active',
                    active: filter.states.contains('active_used'),
                    onTap: () => ref
                        .read(lexiconFilterProvider.notifier)
                        .toggleState('active_used'),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      _searchCtrl.clear();
                      ref.read(lexiconFilterProvider.notifier).clearAllFacets();
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: ProferoColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...categories.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: _FacetChip(
                        label: formatCategoryLabel(c),
                        primary: true,
                        active: filter.categories.contains(c),
                        onTap: () => ref
                            .read(lexiconFilterProvider.notifier)
                            .toggleCategory(c),
                      ),
                    ),
                  ),
                  ...ProferoDefaults.registers.map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: _FacetChip(
                        label: r.toUpperCase(),
                        primary: true,
                        active: filter.registers.contains(r),
                        onTap: () => ref
                            .read(lexiconFilterProvider.notifier)
                            .toggleRegister(r),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ] else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    '${counts?.passive ?? 0} Passive · ${counts?.active ?? 0} Active · ${counts?.unknown ?? 0} Unknown',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      letterSpacing: 0.5,
                      color: ProferoColors.textMicro,
                      fontFeatures: ProferoText.tabular,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${items.length} shown',
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: ProferoColors.textMicro,
                    fontFeatures: ProferoText.tabular,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],

          // Segmented Bar
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: ProferoColors.surface,
              borderRadius: BorderRadius.circular(ProferoRadii.pill),
              border: Border.all(color: ProferoColors.subtleBorder),
            ),
            child: Row(
              children: [
                _SegmentBtn(
                  label: 'Passive',
                  active: _segment == 'passive',
                  onTap: () => _selectSegment('passive'),
                ),
                _SegmentBtn(
                  label: 'Active',
                  active: _segment == 'active',
                  onTap: () => _selectSegment('active'),
                ),
                _SegmentBtn(
                  label: isIt ? 'RO → IT' : 'C1 Diffs',
                  active: isIt ? _segment == 'trap' : _segment == 'diffs',
                  leadingDotColor: isIt ? ProferoColors.accentTerracotta : null,
                  onTap: () => _selectSegment(isIt ? 'trap' : 'diffs'),
                ),
              ],
            ),
          ),

          if (isIt && _segment == 'trap') ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: ProferoColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: ProferoColors.subtleBorder),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 10,
                runSpacing: 4,
                children: [
                  _RadarCount(
                    label: 'Falso Amico',
                    value: counts?.interferenceByType['falso_amico'] ?? 0,
                  ),
                  _RadarCount(
                    label: 'Prep',
                    value: counts?.interferenceByType['preposition'] ?? 0,
                  ),
                  _RadarCount(
                    label: 'Calque',
                    value: counts?.interferenceByType['calque'] ?? 0,
                  ),
                  _RadarCount(
                    label: 'Aux',
                    value: counts?.interferenceByType['auxiliary'] ?? 0,
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 1, color: ProferoColors.subtleBorder),

          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 90),
                      child: Text(
                        'No entries match this view yet.',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: ProferoColors.textMicro,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 98),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const Divider(
                      height: 1,
                      thickness: 1,
                      color: ProferoColors.subtleBorder,
                    ),
                    itemBuilder: (context, idx) {
                      final item = items[idx];
                      return GestureDetector(
                        onTap: () => EntryDetailSheet.show(
                          context,
                          entryId: item.entry.id,
                          onReviewNow: () => widget.onReviewEntryCard(
                            ReviewStartTarget(entryId: item.entry.id),
                          ),
                        ),
                        behavior: HitTestBehavior.opaque,
                        child: _buildEntryRow(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEntryRow(LexicalEntryListItem item) {
    final e = item.entry;
    if (_segment == 'diffs' && e.b2Original != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${formatCategoryLabel(e.category)} · ${e.register.toUpperCase()}',
                    overflow: TextOverflow.ellipsis,
                    style: ProferoText.microLabel.copyWith(fontSize: 10),
                  ),
                ),
                const SizedBox(width: 8),
                ProferoStateBadge(
                  label: formatStateShort(e.state),
                  tone: e.state == 'active_used'
                      ? BadgeTone.sage
                      : BadgeTone.neutral,
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              '“${e.b2Original}”',
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textMicro,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              '“${e.displayChunk}”',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ProferoColors.accentSage,
              ),
            ),
            if (e.note.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(
                e.note,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: ProferoColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      );
    }

    if (_segment == 'trap' && e.isInterference) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    e.displayChunk,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ProferoStateBadge(
                  label: formatInterferenceType(e.interferenceType),
                  tone: BadgeTone.terra,
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (e.roSource != null && e.roSource!.isNotEmpty)
              Text(
                e.roSource!,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: ProferoColors.accentTerracotta,
                ),
              ),
            const SizedBox(height: 3),
            Wrap(
              spacing: 8,
              children: [
                if (e.userSaid != null && e.userSaid!.isNotEmpty)
                  Text(
                    e.userSaid!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: ProferoColors.textMicro,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                if (e.naturalIt != null && e.naturalIt!.isNotEmpty)
                  Text(
                    e.naturalIt!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
              ],
            ),
            if (e.note.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                e.note,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.45,
                  color: ProferoColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      );
    }

    final dueText = _dueLabel(item);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  e.displayChunk,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: ProferoColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ProferoStateBadge(
                label: e.isInterference ? 'RO → IT' : formatStateShort(e.state),
                tone: e.isInterference
                    ? BadgeTone.terra
                    : e.state == 'active_used'
                        ? BadgeTone.sage
                        : e.state == 'unknown'
                            ? BadgeTone.muted
                            : BadgeTone.neutral,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${formatCategoryLabel(e.category)} · ${e.register.toUpperCase()}',
                  overflow: TextOverflow.ellipsis,
                  style: ProferoText.microLabel.copyWith(fontSize: 10),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                dueText,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: ProferoColors.textMicro,
                  fontFeatures: ProferoText.tabular,
                ),
              ),
            ],
          ),
          if (item.primaryContext != null) ...[
            const SizedBox(height: 6),
            Text(
              item.primaryContext!.sentence,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: ProferoColors.textProse,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _dueLabel(LexicalEntryListItem item) {
    final card = item.activeCard;
    if (card == null) return 'No card';
    if (card.reviewCount == 0) return 'New card';
    final diff = card.dueAt.difference(DateTime.now().toUtc());
    if (diff.isNegative || diff.inHours < 1) return 'Due today';
    return 'Due in ${formatInterval(diff)}';
  }
}

class _SegmentBtn extends StatelessWidget {
  const _SegmentBtn({
    required this.label,
    required this.active,
    required this.onTap,
    this.leadingDotColor,
  });

  final String label;
  final bool active;
  final Color? leadingDotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: active ? ProferoColors.activeChip : Colors.transparent,
            borderRadius: BorderRadius.circular(ProferoRadii.pill),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leadingDotColor != null) ...[
                ProferoDot(color: leadingDotColor!),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: active
                      ? ProferoColors.textPrimary
                      : ProferoColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadarCount extends StatelessWidget {
  const _RadarCount({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontFamily: ProferoFonts.sans,
          fontSize: 10.5,
          color: ProferoColors.textSecondary,
          fontFeatures: ProferoText.tabular,
        ),
        children: [
          TextSpan(text: '$label '),
          TextSpan(
            text: '$value',
            style: const TextStyle(
              color: ProferoColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _FacetChip extends StatelessWidget {
  const _FacetChip({
    required this.label,
    required this.active,
    required this.onTap,
    this.primary = false,
  });

  final String label;
  final bool active;
  final bool primary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = !active
        ? Colors.transparent
        : primary
            ? ProferoColors.textPrimary
            : ProferoColors.activeChip;
    final fg = !active
        ? ProferoColors.textSecondary
        : primary
            ? ProferoColors.amoled
            : ProferoColors.textPrimary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(
            color: active ? bg : ProferoColors.hairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: active && primary ? FontWeight.w600 : FontWeight.w500,
            color: fg,
          ),
        ),
      ),
    );
  }
}
