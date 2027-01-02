import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/grammar_dao.dart';
import 'package:profero/features/grammar/sheets/edit_grammar_sheet.dart';
import 'package:profero/features/grammar/sheets/grammar_detail_sheet.dart';
import 'package:profero/features/grammar/sheets/grammar_prompt_sheet.dart';
import 'package:profero/features/handshake/sheets/json_import_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class GrammarScreen extends ConsumerStatefulWidget {
  const GrammarScreen({
    super.key,
    required this.track,
    required this.onDrillAllDue,
    required this.onDrillTopic,
  });

  final LanguageTrack track;
  final VoidCallback onDrillAllDue;
  final ValueChanged<int> onDrillTopic;

  @override
  ConsumerState<GrammarScreen> createState() => _GrammarScreenState();
}

class _GrammarScreenState extends ConsumerState<GrammarScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  bool _showSearch = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() => _showSearch = !_showSearch);
    if (!_showSearch) {
      _searchCtrl.clear();
      ref.read(grammarFilterProvider.notifier).setSearchQuery('');
    }
  }

  Future<void> _showAddMenu() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (ctx) => ProferoSheetFrame(
        title: 'ADD GRAMMAR',
        closeLabel: 'Close',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ActionSheetRow(
              title: 'Generate Roadmap with LLM',
              subtitle:
                  'Copy a structured ${widget.track.targetLangName} roadmap prompt',
              onTap: () {
                Navigator.of(ctx).pop();
                GrammarPromptSheet.showRoadmap(context, widget.track);
              },
            ),
            _ActionSheetRow(
              title: 'Add Rule Manually',
              subtitle: 'Create a custom rule, formula, and drill cards',
              onTap: () {
                Navigator.of(ctx).pop();
                EditGrammarSheet.showCreate(context, widget.track);
              },
            ),
            _ActionSheetRow(
              title: 'Import Grammar JSON',
              subtitle: 'Paste a Schema v2.1 response from your tutor',
              last: true,
              onTap: () {
                Navigator.of(ctx).pop();
                JsonImportSheet.show(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<String?>(activeTrackIdProvider, (prev, next) {
      if (prev != next && mounted) {
        _searchCtrl.clear();
        setState(() => _showSearch = false);
        ref.read(grammarFilterProvider.notifier).reset();
      }
    });

    final track = widget.track;
    final counts = ref.watch(grammarCountsProvider).value ?? GrammarCounts.zero;
    final filter = ref.watch(grammarFilterProvider);
    final items = ref.watch(filteredGrammarTopicsProvider).value ?? const [];

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Grammar',
                  overflow: TextOverflow.ellipsis,
                  style: ProferoText.screenTitle,
                ),
              ),
              ProferoIconButton(
                icon: Icons.search_rounded,
                label: 'Search grammar',
                active: _showSearch,
                onPressed: _toggleSearch,
              ),
              const SizedBox(width: 8),
              ProferoIconButton(
                icon: Icons.add_rounded,
                label: 'Add grammar rule',
                onPressed: _showAddMenu,
              ),
            ],
          ),
          const SizedBox(height: 8),

          if (_showSearch) ...[
            TextField(
              autofocus: true,
              controller: _searchCtrl,
              onChanged: (v) =>
                  ref.read(grammarFilterProvider.notifier).setSearchQuery(v),
              style: const TextStyle(
                fontSize: 13,
                color: ProferoColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'Search rules, formulas, CEFR levels…',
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
                              .read(grammarFilterProvider.notifier)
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

          // Compact progress strip + Drill due button
          if (counts.all > 0) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${counts.applied} applied · ${counts.studying} studying · ${counts.queued} queued',
                    overflow: TextOverflow.ellipsis,
                    style: ProferoText.mono(
                      size: 10.5,
                      color: ProferoColors.textSecondary,
                      tabularFigures: true,
                    ),
                  ),
                ),
                if (counts.dueDrills > 0) ...[
                  const SizedBox(width: 8),
                  ProferoInlineButton(
                    label: 'Drill ${counts.dueDrills} due',
                    onPressed: widget.onDrillAllDue,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),

            // Underline segment tabs
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: ProferoColors.subtleBorder),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _GrammarSegTab(
                      label: 'All',
                      count: counts.all,
                      active: filter.segment == 'all',
                      onTap: () => ref
                          .read(grammarFilterProvider.notifier)
                          .setSegment('all'),
                    ),
                    _GrammarSegTab(
                      label: 'Studying',
                      count: counts.studying,
                      active: filter.segment == 'studying',
                      onTap: () => ref
                          .read(grammarFilterProvider.notifier)
                          .setSegment('studying'),
                    ),
                    _GrammarSegTab(
                      label: 'Applied',
                      count: counts.applied,
                      active: filter.segment == 'applied',
                      leadingDotColor: ProferoColors.accentSage,
                      onTap: () => ref
                          .read(grammarFilterProvider.notifier)
                          .setSegment('applied'),
                    ),
                    _GrammarSegTab(
                      label: 'Queued',
                      count: counts.queued,
                      active: filter.segment == 'queued',
                      onTap: () => ref
                          .read(grammarFilterProvider.notifier)
                          .setSegment('queued'),
                    ),
                  ],
                ),
              ),
            ),
          ],

          // Content list or empty state
          Expanded(
            child: counts.all == 0
                ? _EmptyGrammarState(
                    track: track,
                    onGenerateRoadmap: () =>
                        GrammarPromptSheet.showRoadmap(context, track),
                    onAddManual: () =>
                        EditGrammarSheet.showCreate(context, track),
                  )
                : items.isEmpty
                    ? Center(
                        child: Text(
                          filter.searchQuery.trim().isNotEmpty
                              ? 'No grammar rules match "${filter.searchQuery.trim()}".'
                              : 'No rules in this state yet.',
                          style: const TextStyle(
                            fontSize: 13,
                            color: ProferoColors.textMicro,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 100),
                        itemCount: items.length,
                        itemBuilder: (ctx, idx) {
                          final item = items[idx];
                          return _GrammarTopicRow(
                            item: item,
                            onTap: () => GrammarDetailSheet.show(
                              context,
                              topicId: item.topic.id,
                              track: track,
                              onDrillTopic: widget.onDrillTopic,
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _GrammarSegTab extends StatelessWidget {
  const _GrammarSegTab({
    required this.label,
    required this.count,
    required this.active,
    required this.onTap,
    this.leadingDotColor,
  });

  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;
  final Color? leadingDotColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.only(right: 18, bottom: 9, top: 2),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? ProferoColors.textPrimary : Colors.transparent,
              width: 1.5,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingDotColor != null) ...[
              ProferoDot(color: leadingDotColor!, size: 5.5),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active
                    ? ProferoColors.textPrimary
                    : ProferoColors.textSecondary,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              '$count',
              style: ProferoText.mono(
                size: 10.5,
                color: active
                    ? ProferoColors.textSecondary
                    : ProferoColors.textMuted,
                tabularFigures: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GrammarTopicRow extends StatelessWidget {
  const _GrammarTopicRow({
    required this.item,
    required this.onTap,
  });

  final GrammarTopicListItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final topic = item.topic;
    final state = GrammarState.fromDb(topic.state);
    final badgeTone = switch (state) {
      GrammarState.applied => BadgeTone.sage,
      GrammarState.studying => BadgeTone.neutral,
      GrammarState.queued => BadgeTone.muted,
    };
    final metaParts = <String>[
      topic.category.replaceAll('_', ' '),
      if (item.drillCount > 0)
        '${item.drillCount} drill${item.drillCount == 1 ? '' : 's'}'
      else
        'No drills yet',
      if (item.dueCount > 0) '${item.dueCount} due',
    ];

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: ProferoColors.subtleBorder),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (topic.cefrLevel.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: ProferoColors.surface,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: ProferoColors.hairline),
                    ),
                    child: Text(
                      topic.cefrLevel,
                      style: ProferoText.mono(
                        size: 9.5,
                        color: ProferoColors.textProse,
                        tabularFigures: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    topic.title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ProferoStateBadge(
                  label: state.shortLabel,
                  tone: badgeTone,
                ),
              ],
            ),
            if (topic.formula.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                topic.formula,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ProferoText.mono(
                  size: 11.5,
                  color: ProferoColors.textProse,
                ),
              ),
            ],
            const SizedBox(height: 5),
            Row(
              children: [
                if (item.dueCount > 0) ...[
                  const ProferoDot(color: ProferoColors.textPrimary, size: 5),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: Text(
                    metaParts.join(' · '),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: ProferoColors.textMicro,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyGrammarState extends StatelessWidget {
  const _EmptyGrammarState({
    required this.track,
    required this.onGenerateRoadmap,
    required this.onAddManual,
  });

  final LanguageTrack track;
  final VoidCallback onGenerateRoadmap;
  final VoidCallback onAddManual;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 72),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ProferoColors.surface,
            borderRadius: BorderRadius.circular(ProferoRadii.card),
            border: Border.all(color: ProferoColors.subtleBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${track.targetLangCode.toUpperCase()} GRAMMAR · ${track.currentLevel} → ${track.targetLevel}',
                style: ProferoText.microLabel,
              ),
              const SizedBox(height: 10),
              Text(
                'No grammar rules yet for ${track.targetLangName}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                  color: ProferoColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Generate a tailored roadmap with your LLM tutor, then study rules 1-on-1 and lock them in with multi-exercise FSRS drills.',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: ProferoColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              ProferoPrimaryButton(
                label: 'Generate Roadmap',
                onPressed: onGenerateRoadmap,
              ),
              const SizedBox(height: 8),
              ProferoSecondaryButton(
                label: 'Add Rule Manually',
                onPressed: onAddManual,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionSheetRow extends StatelessWidget {
  const _ActionSheetRow({
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.last = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          border: last
              ? null
              : const Border(
                  bottom: BorderSide(color: ProferoColors.subtleBorder),
                ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: ProferoColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: ProferoColors.textMicro,
            ),
          ],
        ),
      ),
    );
  }
}
