import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/lexical_dao.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/lexicon/sheets/entry_detail_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class LexiconScreen extends ConsumerStatefulWidget {
  const LexiconScreen({
    super.key,
    required this.track,
    required this.onReviewEntryCard,
  });

  final LanguageTrack track;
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
  bool _showSearch = false;
  String _segment = 'passive';
  bool _initializedDefaultSegment = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _selectSegment(String seg) {
    setState(() => _segment = seg);
    ref.read(lexiconFilterProvider.notifier).setSegment(seg);
  }

  void _toggleSearch() {
    setState(() => _showSearch = !_showSearch);
    if (!_showSearch) {
      _searchCtrl.clear();
      ref.read(lexiconFilterProvider.notifier).setSearchQuery('');
    }
  }

  List<_SegmentSpec> _buildSegments(LanguageTrack track, LexiconCounts counts) {
    final scenario = track.learningScenario;
    final list = <_SegmentSpec>[];
    if (scenario == LearningScenario.beginner || counts.unknown > 0) {
      list.add(_SegmentSpec(id: 'new', label: 'New', count: counts.unknown));
    }
    list.add(_SegmentSpec(id: 'passive', label: 'Passive', count: counts.passive));
    list.add(_SegmentSpec(id: 'active', label: 'Active', count: counts.active));
    if (scenario == LearningScenario.levelUp || counts.upgrades > 0) {
      list.add(
        _SegmentSpec(id: 'upgrades', label: 'Upgrades', count: counts.upgrades),
      );
    }
    if (track.trackInterference || counts.interferences > 0) {
      list.add(
        _SegmentSpec(
          id: 'trap',
          label: track.interferencePairLabel,
          count: counts.interferences,
          leadingDotColor: ProferoColors.accentTerracotta,
        ),
      );
    }
    return list;
  }

  String _defaultSegmentFor(LanguageTrack track, LexiconCounts? counts) {
    if (track.learningScenario == LearningScenario.beginner &&
        (counts == null || counts.unknown > 0)) {
      return 'new';
    }
    return 'passive';
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(activeTrackIdProvider, (prev, next) {
      if (prev != next && mounted) {
        final nextTrack = ref.read(activeTrackProvider);
        // Pass null counts because lexiconCountsProvider still holds the previous
        // track's counts during this tick.
        final nextSeg = nextTrack != null
            ? _defaultSegmentFor(nextTrack, null)
            : 'passive';
        _searchCtrl.clear();
        setState(() {
          _segment = nextSeg;
          _showSearch = false;
          _showFacetPanel = false;
        });
        ref.read(lexiconFilterProvider.notifier).clearAllFacets();
        ref.read(lexiconFilterProvider.notifier).setSegment(nextSeg);
      }
    });

    final track = widget.track;
    final counts = ref.watch(lexiconCountsProvider).value ?? LexiconCounts.empty;
    final filter = ref.watch(lexiconFilterProvider);
    final items = ref.watch(filteredLexiconProvider).value ?? const [];

    if (!_initializedDefaultSegment && ref.watch(lexiconCountsProvider).hasValue) {
      _initializedDefaultSegment = true;
      final desired = _defaultSegmentFor(track, counts);
      if (desired != _segment) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _selectSegment(desired);
        });
      }
    }

    final segments = _buildSegments(track, counts);
    final effectiveSegment = segments.any((s) => s.id == _segment)
        ? _segment
        : segments.first.id;
    final categories = track.categoryOptions;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  track.screenTitle,
                  overflow: TextOverflow.ellipsis,
                  style: ProferoText.screenTitle,
                ),
              ),
              ProferoIconButton(
                icon: Icons.search_rounded,
                label: 'Search',
                active: _showSearch,
                onPressed: _toggleSearch,
              ),
              const SizedBox(width: 8),
              ProferoIconButton(
                icon: Icons.filter_list_rounded,
                label: 'Filter',
                active: _showFacetPanel,
                onPressed: () =>
                    setState(() => _showFacetPanel = !_showFacetPanel),
              ),
            ],
          ),
          const SizedBox(height: 10),

          if (_showSearch) ...[
            TextField(
              autofocus: true,
              controller: _searchCtrl,
              onChanged: (v) =>
                  ref.read(lexiconFilterProvider.notifier).setSearchQuery(v),
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Search chunks, meanings, readings, notes…',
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
          ],

          if (_showFacetPanel) ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FacetChip(
                    label: 'New',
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
                  ...LanguageCatalog.registers.map(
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
          ],

          // Segment tabs
          DecoratedBox(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: ProferoColors.subtleBorder),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: segments
                    .map(
                      (s) => _SegmentBtn(
                        label: s.label,
                        count: s.count,
                        active: effectiveSegment == s.id,
                        leadingDotColor: s.leadingDotColor,
                        onTap: () => _selectSegment(s.id),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),

          if (effectiveSegment == 'trap') ...[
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
                children: _radarMetrics(counts.interferenceByType)
                    .map((m) => _RadarCount(label: m.$1, value: m.$2))
                    .toList(),
              ),
            ),
          ],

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
                          track: track,
                          onReviewNow: () => widget.onReviewEntryCard(
                            ReviewStartTarget(entryId: item.entry.id),
                          ),
                        ),
                        behavior: HitTestBehavior.opaque,
                        child: _buildEntryRow(item, effectiveSegment, track),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  List<(String, int)> _radarMetrics(Map<String, int> byType) {
    const core = [
      ('false_friend', 'False Friend'),
      ('preposition', 'Prep'),
      ('calque', 'Calque'),
      ('auxiliary', 'Aux'),
    ];
    final items = <(String, int)>[
      for (final c in core) (c.$2, byType[c.$1] ?? 0),
    ];
    for (final entry in byType.entries) {
      if (core.any((c) => c.$1 == entry.key)) continue;
      if (entry.value > 0) {
        items.add((formatInterferenceType(entry.key), entry.value));
      }
    }
    return items;
  }

  Widget _buildEntryRow(
    LexicalEntryListItem item,
    String segment,
    LanguageTrack track,
  ) {
    final e = item.entry;
    if (segment == 'upgrades' &&
        e.basePhrasing != null &&
        e.basePhrasing!.trim().isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '“${e.basePhrasing}”',
                    style: const TextStyle(
                      fontSize: 13,
                      color: ProferoColors.textMicro,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '“${e.displayChunk}”',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.accentSage,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 16,
              color: ProferoColors.textMicro,
            ),
          ],
        ),
      );
    }

    if (segment == 'trap' && e.isInterference) {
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
                  label: formatInterferenceType(
                    e.interferenceType,
                    fallback: track.interferencePairLabel,
                  ),
                  tone: BadgeTone.terra,
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (e.sourceTransfer != null && e.sourceTransfer!.isNotEmpty)
              Text(
                e.sourceTransfer!,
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
                if (e.naturalTarget != null && e.naturalTarget!.isNotEmpty)
                  Text(
                    e.naturalTarget!,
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

    final tabState = switch (segment) {
      'new' => 'unknown',
      'active' => 'active_used',
      _ => 'passive_recognized',
    };
    final hasReading =
        e.pronunciation != null && e.pronunciation!.trim().isNotEmpty;
    final hasTranslation =
        e.translation != null && e.translation!.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  e.displayChunk,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: ProferoColors.textPrimary,
                  ),
                ),
              ),
              if (e.isInterference || e.state != tabState) ...[
                const SizedBox(width: 8),
                ProferoStateBadge(
                  label: e.isInterference
                      ? track.interferencePairLabel
                      : formatStateShort(e.state),
                  tone: e.isInterference ? BadgeTone.terra : BadgeTone.neutral,
                ),
              ],
              const SizedBox(width: 8),
              Text(
                _dueLabel(item),
                style: const TextStyle(
                  fontSize: 11,
                  color: ProferoColors.textMicro,
                  fontFeatures: ProferoText.tabular,
                ),
              ),
            ],
          ),
          if (hasReading) ...[
            const SizedBox(height: 3),
            Text(
              e.pronunciation!,
              style: ProferoText.mono(
                size: 10.5,
                color: ProferoColors.textMicro,
              ),
            ),
          ],
          if (hasTranslation) ...[
            const SizedBox(height: 6),
            Text(
              e.translation!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                height: 1.45,
                color: ProferoColors.textProse,
              ),
            ),
          ] else if (item.primaryContext != null) ...[
            const SizedBox(height: 8),
            Text(
              item.primaryContext!.sentence,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.5,
                color: ProferoColors.textSecondary,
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

class _SegmentSpec {
  const _SegmentSpec({
    required this.id,
    required this.label,
    required this.count,
    this.leadingDotColor,
  });

  final String id;
  final String label;
  final int count;
  final Color? leadingDotColor;
}

class _SegmentBtn extends StatelessWidget {
  const _SegmentBtn({
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
    this.leadingDotColor,
  });

  final String label;
  final int count;
  final bool active;
  final Color? leadingDotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 13.5,
      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
      color: active ? ProferoColors.textPrimary : ProferoColors.textMicro,
      fontFeatures: ProferoText.tabular,
    );
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 2,
                color: active ? ProferoColors.textPrimary : Colors.transparent,
              ),
            ),
          ),
          child: Row(
            children: [
              if (leadingDotColor != null) ...[
                ProferoDot(color: leadingDotColor!),
                const SizedBox(width: 6),
              ],
              Text(label, style: style),
              const SizedBox(width: 4),
              Text('$count', style: style),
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
