import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fsrs/fsrs.dart' as fsrs;
import 'package:profero/core/constants/language_catalog.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/core/utils/canonical_normalizer.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/domain/services/fsrs_service.dart';
import 'package:profero/features/fsrs/widgets/cloze_text.dart';
import 'package:profero/features/grammar/sheets/grammar_detail_sheet.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/providers/app_providers.dart';

class FsrsReviewScreen extends ConsumerStatefulWidget {
  const FsrsReviewScreen({
    super.key,
    required this.initialQueue,
    required this.track,
  });

  final List<UnifiedReviewItem> initialQueue;
  final LanguageTrack track;

  static Future<int> open(
    BuildContext context, {
    required List<UnifiedReviewItem> queue,
    required LanguageTrack track,
  }) async {
    final completed = await Navigator.of(context).push<int>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => FsrsReviewScreen(
          initialQueue: queue,
          track: track,
        ),
      ),
    );
    return completed ?? 0;
  }

  @override
  ConsumerState<FsrsReviewScreen> createState() => _FsrsReviewScreenState();
}

class _FsrsReviewScreenState extends ConsumerState<FsrsReviewScreen> {
  late final UnifiedReviewSessionQueue _session;
  bool _revealed = false;
  bool _showReading = false;
  bool _busy = false;
  bool _requeuedHint = false;

  @override
  void initState() {
    super.initState();
    _session = UnifiedReviewSessionQueue(widget.initialQueue);
  }

  Future<void> _rate(fsrs.Rating rating) async {
    final current = _session.current;
    if (current == null || _busy) return;
    setState(() => _busy = true);

    final service = ref.read(fsrsServiceProvider);
    final db = ref.read(databaseProvider);
    final res = await service.applyUnifiedRating(
      db.fsrsDao,
      db.grammarDao,
      current,
      rating,
    );

    _session.advance(
      updatedItem: res.updatedItem,
      requeueIntraday: res.requeueIntraday,
    );

    if (!mounted) return;
    if (_session.isEmpty) {
      Navigator.of(context).pop(_session.completedCount);
      return;
    }

    setState(() {
      _revealed = false;
      _showReading = false;
      _busy = false;
      _requeuedHint = res.requeueIntraday;
    });
  }

  @override
  Widget build(BuildContext context) {
    final current = _session.current;
    if (current == null) {
      return const Scaffold(backgroundColor: ProferoColors.amoled);
    }

    final track = widget.track;
    final service = ref.watch(fsrsServiceProvider);
    final previews = service.previewUnifiedIntervals(current);

    return Scaffold(
      backgroundColor: ProferoColors.amoled,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Minimal top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () =>
                        Navigator.of(context).pop(_session.completedCount),
                    behavior: HitTestBehavior.opaque,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 6),
                      child: Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: ProferoColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '${_session.completedCount + 1} / ${_session.totalDisplayCount}',
                        style: ProferoText.microLabel.copyWith(
                          fontFeatures: ProferoText.tabular,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: ProferoColors.surface,
                          borderRadius:
                              BorderRadius.circular(ProferoRadii.pill),
                          border: Border.all(color: ProferoColors.hairline),
                        ),
                        child: Text(
                          track.targetLangCode.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                            color: ProferoColors.textProse,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              if (_requeuedHint) ...[
                const SizedBox(height: 8),
                Text(
                  'Re-queued inside this session for active recall.',
                  textAlign: TextAlign.center,
                  style: ProferoText.mono(
                    size: 10,
                    color: ProferoColors.textMicro,
                  ),
                ),
              ],

              // Centered Review Card
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: ProferoColors.surface,
                        borderRadius: BorderRadius.circular(ProferoRadii.card),
                        border: Border.all(
                          color: ProferoColors.subtleBorder,
                          width: 1,
                        ),
                      ),
                      child: switch (current) {
                        LexicalReviewItem(:final item) =>
                          _buildLexicalBody(item.entry, item.card, track),
                        GrammarReviewItem(:final item) =>
                          _buildGrammarBody(item.topic, item.card, track),
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Bottom Action: Reveal or 4 FSRS ratings
              if (!_revealed)
                ProferoPrimaryButton(
                  label: 'Reveal',
                  onPressed: () => setState(() => _revealed = true),
                )
              else
                Row(
                  children: List.generate(previews.length, (idx) {
                    final p = previews[idx];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: idx < previews.length - 1 ? 8 : 0,
                        ),
                        child: GestureDetector(
                          onTap: _busy ? null : () => _rate(p.rating),
                          behavior: HitTestBehavior.opaque,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: ProferoColors.buttonBorder,
                                width: 1,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  p.label,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: ProferoColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  p.intervalText,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: ProferoColors.textMicro,
                                    fontFeatures: ProferoText.tabular,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLexicalBody(
    LexicalEntry entry,
    FsrsCard card,
    LanguageTrack track,
  ) {
    final isTerra = card.accentKind == 'terra' || entry.isInterference;
    final dotColor = isTerra
        ? ProferoColors.accentTerracotta
        : card.accentKind == 'sage'
            ? ProferoColors.accentSage
            : null;
    final categoryLabel = isTerra
        ? '${track.interferencePairLabel} · ${formatInterferenceType(entry.interferenceType, fallback: track.interferencePairLabel)}'
        : '${formatCategoryLabel(entry.category)} · ${entry.register.toUpperCase()}';
    final hasReading =
        entry.pronunciation != null && entry.pronunciation!.trim().isNotEmpty;
    final hasTranslation =
        entry.translation != null && entry.translation!.trim().isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (dotColor != null) ...[
              ProferoDot(color: dotColor),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                categoryLabel,
                style: ProferoText.microLabel,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClozeText(
          prompt: card.prompt,
          answer: card.answer,
          revealed: _revealed,
          accentKind: isTerra ? 'terra' : card.accentKind,
        ),
        if (!_revealed && hasReading) ...[
          const SizedBox(height: 12),
          _readingToggle(),
          if (_showReading) ...[
            const SizedBox(height: 8),
            Text(
              entry.pronunciation!,
              style: ProferoText.mono(
                size: 11.5,
                color: ProferoColors.textSecondary,
              ),
            ),
          ],
        ],
        if (_revealed && hasReading) ...[
          const SizedBox(height: 14),
          Text(
            entry.pronunciation!,
            style: ProferoText.mono(
              size: 11.5,
              color: ProferoColors.textSecondary,
            ),
          ),
        ],
        if (_revealed && hasTranslation) ...[
          const SizedBox(height: 4),
          Text(
            entry.translation!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: ProferoColors.textPrimary,
            ),
          ),
        ],
        if (card.hint.isNotEmpty) ...[
          SizedBox(
            height: _revealed && (hasReading || hasTranslation) ? 8 : 14,
          ),
          Text(
            card.hint,
            style: const TextStyle(
              fontSize: 12.5,
              color: ProferoColors.textMicro,
            ),
          ),
        ],
        if (!_revealed) ...[
          const SizedBox(height: 14),
          Text(
            'STATE: ${formatStateShort(entry.state)} · ${card.reviewCount == 0 ? 'NEW CARD' : 'DUE NOW'}',
            style: ProferoText.mono(
              size: 10,
              color: ProferoColors.textMuted,
            ),
          ),
        ] else if (entry.note.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Divider(height: 1, color: ProferoColors.hairline),
          const SizedBox(height: 14),
          Text(
            entry.note,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isTerra
                  ? ProferoColors.accentTerracotta
                  : card.accentKind == 'sage'
                      ? ProferoColors.accentSage
                      : ProferoColors.textProse,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildGrammarBody(
    GrammarTopic topic,
    GrammarCard card,
    LanguageTrack track,
  ) {
    final exType = GrammarExerciseType.fromDb(card.exerciseType);
    final isClozeLike = exType == GrammarExerciseType.cloze ||
        exType == GrammarExerciseType.conjugate;
    final isTransform = exType == GrammarExerciseType.transform;
    final isErrorFix = exType == GrammarExerciseType.errorFix;

    final dotColor = isTransform
        ? ProferoColors.accentSage
        : isErrorFix
            ? ProferoColors.accentTerracotta
            : ProferoColors.textSecondary;
    final headerText = topic.cefrLevel.isNotEmpty
        ? 'GRAMMAR · ${exType.badgeLabel} · ${topic.cefrLevel}'
        : 'GRAMMAR · ${exType.badgeLabel}';
    final hasReading =
        card.pronunciation != null && card.pronunciation!.trim().isNotEmpty;
    final hasTranslation =
        card.translation != null && card.translation!.trim().isNotEmpty;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ProferoDot(color: dotColor),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                headerText,
                overflow: TextOverflow.ellipsis,
                style: ProferoText.microLabel,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        if (isClozeLike) ...[
          ClozeText(
            prompt: card.prompt,
            answer: card.answer,
            revealed: _revealed,
            accentKind: isTransform ? 'sage' : 'neutral',
          ),
        ] else ...[
          Text(
            card.prompt,
            style: TextStyle(
              fontSize: 19,
              height: 1.42,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.3,
              decoration:
                  _revealed && isErrorFix ? TextDecoration.lineThrough : null,
              color: _revealed && isErrorFix
                  ? ProferoColors.accentTerracotta
                  : ProferoColors.textPrimary,
            ),
          ),
          if (_revealed) ...[
            const SizedBox(height: 14),
            Text(
              isErrorFix ? 'CORRECTED' : 'REWRITTEN',
              style: ProferoText.mono(
                size: 9.5,
                color: isTransform
                    ? ProferoColors.accentSage
                    : ProferoColors.textMicro,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              card.answer,
              style: TextStyle(
                fontSize: 18,
                height: 1.42,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.25,
                color: isTransform
                    ? ProferoColors.accentSage
                    : ProferoColors.textPrimary,
              ),
            ),
          ],
        ],

        if (card.cue.isNotEmpty) ...[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: ProferoColors.amoled,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: ProferoColors.subtleBorder),
            ),
            child: Text(
              card.cue,
              style: const TextStyle(
                fontSize: 12,
                color: ProferoColors.textSecondary,
              ),
            ),
          ),
        ],

        if (!_revealed && hasReading) ...[
          const SizedBox(height: 12),
          _readingToggle(),
          if (_showReading) ...[
            const SizedBox(height: 8),
            Text(
              card.pronunciation!,
              style: ProferoText.mono(
                size: 11.5,
                color: ProferoColors.textSecondary,
              ),
            ),
          ],
        ],

        if (_revealed && hasReading) ...[
          const SizedBox(height: 12),
          Text(
            card.pronunciation!,
            style: ProferoText.mono(
              size: 11.5,
              color: ProferoColors.textSecondary,
            ),
          ),
        ],

        if (_revealed && hasTranslation) ...[
          const SizedBox(height: 4),
          Text(
            card.translation!,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: ProferoColors.textProse,
            ),
          ),
        ],

        if (_revealed && card.explanation.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Divider(height: 1, color: ProferoColors.hairline),
          const SizedBox(height: 14),
          Text(
            card.explanation,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isErrorFix
                  ? ProferoColors.accentTerracotta
                  : isTransform
                      ? ProferoColors.accentSage
                      : ProferoColors.textProse,
            ),
          ),
        ],

        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                'RULE: ${topic.title}',
                overflow: TextOverflow.ellipsis,
                style: ProferoText.mono(
                  size: 10,
                  color: ProferoColors.textMuted,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => GrammarDetailSheet.show(
                context,
                topicId: topic.id,
                track: track,
                onDrillTopic: (_) {},
              ),
              behavior: HitTestBehavior.opaque,
              child: const Text(
                'View Rule ›',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: ProferoColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _readingToggle() {
    return GestureDetector(
      onTap: () => setState(() => _showReading = !_showReading),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
          border: Border.all(color: ProferoColors.hairline),
        ),
        child: Text(
          _showReading ? 'Hide reading' : 'Show reading',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: ProferoColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
