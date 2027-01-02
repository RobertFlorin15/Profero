import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/app_database.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';
import 'package:profero/domain/models/track_extensions.dart';
import 'package:profero/features/shared/profero_widgets.dart';
import 'package:profero/features/today/widgets/activity_heatmap.dart';
import 'package:profero/features/today/widgets/clipboard_banner.dart';
import 'package:profero/features/today/widgets/dot_matrix_chart.dart';
import 'package:profero/providers/app_providers.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({
    super.key,
    required this.track,
    required this.onOpenFsrs,
    required this.onOpenInbox,
    required this.onCopyBrief,
    required this.onOpenJsonImport,
    required this.onReviewClipboard,
    required this.onDismissClipboard,
  });

  final LanguageTrack track;
  final VoidCallback onOpenFsrs;
  final VoidCallback onOpenInbox;
  final VoidCallback onCopyBrief;
  final VoidCallback onOpenJsonImport;
  final ValueChanged<ClipboardCandidate> onReviewClipboard;
  final VoidCallback onDismissClipboard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final telemetryAsync = ref.watch(todayTelemetryProvider);
    final inboxCount = ref.watch(pendingInboxCountProvider).value ?? 0;
    final clipCandidate = ref.watch(clipboardCandidateProvider);
    final hasClip = clipCandidate != null;

    final telemetry = telemetryAsync.value ?? TodayTelemetry.empty();
    final scenario = track.learningScenario;
    final showTraps = track.trackInterference;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 98),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hasClip)
            ClipboardDetectedBanner(
              candidate: clipCandidate,
              onReview: () => onReviewClipboard(clipCandidate),
              onDismiss: onDismissClipboard,
            ),

          // Hero activation metric
          Text(scenario.heroMetricLabel, style: ProferoText.microLabel),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${telemetry.activated30d}',
                style: TextStyle(
                  fontSize: hasClip ? 38 : 44,
                  fontWeight: FontWeight.w600,
                  height: 1,
                  letterSpacing: -1.4,
                  color: ProferoColors.textPrimary,
                  fontFeatures: ProferoText.tabular,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'chunks',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: ProferoColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const ProferoDot(color: ProferoColors.accentSage),
              const SizedBox(width: 7),
              Flexible(
                child: RichText(
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: const TextStyle(
                      fontFamily: ProferoFonts.sans,
                      fontSize: 12.5,
                      color: ProferoColors.textSecondary,
                      fontFeatures: ProferoText.tabular,
                    ),
                    children: [
                      const TextSpan(text: 'Passive → Active conversion: '),
                      TextSpan(
                        text: '${telemetry.conversionPct}%',
                        style: const TextStyle(
                          color: ProferoColors.accentSage,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (showTraps) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                const ProferoDot(color: ProferoColors.accentTerracotta),
                const SizedBox(width: 7),
                Flexible(
                  child: RichText(
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      style: const TextStyle(
                        fontFamily: ProferoFonts.sans,
                        fontSize: 12.5,
                        color: ProferoColors.textSecondary,
                        fontFeatures: ProferoText.tabular,
                      ),
                      children: [
                        TextSpan(
                          text: '${telemetry.activeTrapsCount}',
                          style: const TextStyle(
                            color: ProferoColors.accentTerracotta,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text:
                              ' active ${track.interferencePairLabel} traps tracked',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],

          SizedBox(height: hasClip ? 12 : 14),

          // 14-day dot-matrix chart
          DotMatrixChart(
            points: telemetry.last14Days,
            height: hasClip ? 58 : (showTraps ? 68 : 80),
          ),

          SizedBox(height: hasClip ? 12 : 14),

          // 12-week monochrome heatmap
          ActivityHeatmap(
            levels84: telemetry.heatmap84Days,
            rightLabel: scenario.heatmapLabel,
            rows: hasClip ? 5 : 7,
          ),

          SizedBox(height: hasClip ? 12 : 14),

          // Two-column stat cards
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'DUE FSRS',
                  value: telemetry.dueFsrsCount,
                  hint: 'Review →',
                  onTap: onOpenFsrs,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  label: 'INBOX',
                  value: inboxCount,
                  hint: inboxCount == 0 ? 'Capture →' : 'Select →',
                  onTap: onOpenInbox,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Action stack
          ProferoPrimaryButton(
            label: 'Copy Session Brief',
            onPressed: onCopyBrief,
          ),
          if (!hasClip) ...[
            const SizedBox(height: 8),
            ProferoSecondaryButton(
              label: '+ Import LLM JSON',
              onPressed: onOpenJsonImport,
            ),
          ],
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.hint,
    required this.onTap,
  });

  final String label;
  final int value;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: ProferoColors.surface,
          borderRadius: BorderRadius.circular(ProferoRadii.card),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: ProferoText.microLabel),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$value',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    height: 1,
                    letterSpacing: -0.6,
                    color: ProferoColors.textPrimary,
                    fontFeatures: ProferoText.tabular,
                  ),
                ),
                Text(
                  hint,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ProferoColors.textSecondary,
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
