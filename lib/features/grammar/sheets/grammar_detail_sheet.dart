import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/features/grammar/sheets/edit_grammar_sheet.dart';
import 'package:profero/features/grammar/sheets/grammar_prompt_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class GrammarDetailSheet extends ConsumerWidget {
  const GrammarDetailSheet({
    super.key,
    required this.topicId,
    required this.track,
    required this.onDrillTopic,
  });

  final int topicId;
  final LanguageTrack track;
  final ValueChanged<int> onDrillTopic;

  static Future<void> show(
    BuildContext context, {
    required int topicId,
    required LanguageTrack track,
    required ValueChanged<int> onDrillTopic,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: ProferoColors.sheetScrim,
      builder: (_) => GrammarDetailSheet(
        topicId: topicId,
        track: track,
        onDrillTopic: onDrillTopic,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(grammarDetailProvider(topicId));
    final detail = detailAsync.value;
    if (detail == null) {
      return ProferoSheetFrame(
        title: 'GRAMMAR · ${track.targetLangCode.toUpperCase()}',
        closeLabel: 'Close',
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 28),
          child: Center(
            child: Text(
              'Loading rule…',
              style: TextStyle(color: ProferoColors.textSecondary, fontSize: 13),
            ),
          ),
        ),
      );
    }

    final topic = detail.topic;
    final state = GrammarState.fromDb(topic.state);
    final drillCount = detail.cards.length;

    return ProferoSheetFrame(
      title: 'GRAMMAR · ${track.targetLangCode.toUpperCase()}',
      closeLabel: 'Close',
      maxHeightFactor: 0.90,
      footer: Row(
        children: [
          ProferoSecondaryButton(
            label: 'Edit',
            fullWidth: false,
            compact: false,
            onPressed: () {
              EditGrammarSheet.showEdit(context, track, detail);
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ProferoSecondaryButton(
              label: 'Study with LLM',
              onPressed: () {
                GrammarPromptSheet.showStudy(context, track, topic);
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ProferoPrimaryButton(
              label: drillCount > 0 ? 'Drill ($drillCount)' : 'No Drills',
              onPressed: drillCount > 0
                  ? () {
                      Navigator.of(context).pop();
                      onDrillTopic(topic.id);
                    }
                  : null,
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
              children: [
                Expanded(
                  child: Text(
                    topic.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                      color: ProferoColors.textPrimary,
                    ),
                  ),
                ),
                if (topic.cefrLevel.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: ProferoColors.amoled,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(color: ProferoColors.hairline),
                    ),
                    child: Text(
                      topic.cefrLevel,
                      style: ProferoText.mono(
                        size: 10,
                        color: ProferoColors.textProse,
                        tabularFigures: true,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),

            // Progression timeline: Queued -> Studying -> Applied
            _StateTimeline(
              activeState: state,
              onSelectState: (next) => ref
                  .read(databaseProvider)
                  .grammarDao
                  .updateTopicState(topic.id, next.dbValue),
            ),

            if (topic.formula.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('FORMULA', style: ProferoText.microLabel),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: ProferoColors.amoled,
                  borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
                  border: Border.all(color: ProferoColors.hairline),
                ),
                child: Text(
                  topic.formula,
                  style: ProferoText.mono(
                    size: 12.5,
                    color: ProferoColors.textPrimary,
                  ),
                ),
              ),
            ],

            if (topic.summary.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('RULE & USAGE', style: ProferoText.microLabel),
              const SizedBox(height: 6),
              Text(
                topic.summary,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  color: ProferoColors.textProse,
                ),
              ),
            ],

            if (topic.contrastNote.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Row(
                children: [
                  ProferoDot(color: ProferoColors.accentTerracotta),
                  SizedBox(width: 6),
                  Text('WATCH OUT', style: ProferoText.microLabel),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: ProferoColors.amoled,
                  borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
                  border: Border.all(color: const Color(0x40C98A7A)),
                ),
                child: Text(
                  topic.contrastNote,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.48,
                    color: ProferoColors.accentTerracotta,
                  ),
                ),
              ),
            ],

            if (detail.examples.isNotEmpty) ...[
              const SizedBox(height: 18),
              const Text('EXAMPLES', style: ProferoText.microLabel),
              const SizedBox(height: 8),
              ...detail.examples.map((ex) => _ExampleBlock(example: ex)),
            ],

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'DRILL CARDS · $drillCount',
                  style: ProferoText.microLabel,
                ),
                if (detail.dueCount > 0)
                  Text(
                    '${detail.dueCount} due now',
                    style: ProferoText.mono(
                      size: 10,
                      color: ProferoColors.textSecondary,
                      tabularFigures: true,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (detail.cards.isEmpty)
              const Text(
                'Run "Study with LLM" or tap Edit to add drill cards.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: ProferoColors.textMicro,
                ),
              )
            else
              ...detail.cards.map((c) => _DrillPreviewRow(card: c)),
          ],
        ),
      ),
    );
  }
}

class _StateTimeline extends StatelessWidget {
  const _StateTimeline({
    required this.activeState,
    required this.onSelectState,
  });

  final GrammarState activeState;
  final ValueChanged<GrammarState> onSelectState;

  @override
  Widget build(BuildContext context) {
    final stages = GrammarState.values;
    final activeIdx = stages.indexOf(activeState);

    return Row(
      children: List.generate(stages.length, (idx) {
        final s = stages[idx];
        final isCurrent = idx == activeIdx;
        final isReached = idx <= activeIdx;
        final isApplied = s == GrammarState.applied && isCurrent;
        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => onSelectState(s),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? (isApplied
                              ? const Color(0x268FB59B)
                              : ProferoColors.activeChip)
                          : ProferoColors.amoled,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                      border: Border.all(
                        color: isCurrent
                            ? (isApplied
                                ? ProferoColors.accentSage
                                : ProferoColors.strongBorder)
                            : ProferoColors.subtleBorder,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      s.displayLabel,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight:
                            isCurrent ? FontWeight.w600 : FontWeight.w500,
                        color: isApplied
                            ? ProferoColors.accentSage
                            : isReached
                                ? ProferoColors.textPrimary
                                : ProferoColors.textMicro,
                      ),
                    ),
                  ),
                ),
              ),
              if (idx < stages.length - 1)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    '→',
                    style: TextStyle(
                      fontSize: 11,
                      color: ProferoColors.textMuted,
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _ExampleBlock extends StatelessWidget {
  const _ExampleBlock({required this.example});
  final GrammarExample example;

  @override
  Widget build(BuildContext context) {
    final isContrast =
        example.kind == 'contrast' && example.wrongSentence != null;
    final isUser = example.kind == 'user_produced';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: ProferoColors.amoled,
        borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
        border: Border.all(color: ProferoColors.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isContrast) ...[
            Text(
              example.wrongSentence!,
              style: const TextStyle(
                fontSize: 12.5,
                decoration: TextDecoration.lineThrough,
                color: ProferoColors.accentTerracotta,
              ),
            ),
            const SizedBox(height: 3),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isUser) ...[
                const Padding(
                  padding: EdgeInsets.only(top: 6, right: 6),
                  child: ProferoDot(color: ProferoColors.accentSage, size: 5.5),
                ),
              ],
              Expanded(
                child: Text(
                  example.sentence,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.4,
                    fontWeight: isContrast ? FontWeight.w600 : FontWeight.w500,
                    color: isUser
                        ? ProferoColors.accentSage
                        : ProferoColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (example.pronunciation != null &&
              example.pronunciation!.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              example.pronunciation!,
              style: ProferoText.mono(
                size: 11,
                color: ProferoColors.textSecondary,
              ),
            ),
          ],
          if (example.translation != null &&
              example.translation!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              example.translation!,
              style: const TextStyle(
                fontSize: 12,
                color: ProferoColors.textSecondary,
              ),
            ),
          ],
          if (example.note.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              example.note,
              style: const TextStyle(
                fontSize: 11.5,
                color: ProferoColors.textMicro,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DrillPreviewRow extends StatelessWidget {
  const _DrillPreviewRow({required this.card});
  final GrammarCard card;

  @override
  Widget build(BuildContext context) {
    final type = GrammarExerciseType.fromDb(card.exerciseType);
    final tone = switch (type) {
      GrammarExerciseType.transform => BadgeTone.sage,
      GrammarExerciseType.errorFix => BadgeTone.terra,
      _ => BadgeTone.neutral,
    };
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
          ProferoStateBadge(label: type.badgeLabel, tone: tone),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.prompt,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: ProferoColors.textProse,
                  ),
                ),
                if (card.cue.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    card.cue,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: ProferoColors.textMicro,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
