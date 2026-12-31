import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';
import 'package:profero/data/db/daos/fsrs_dao.dart';

class DotMatrixChart extends StatefulWidget {
  const DotMatrixChart({
    super.key,
    required this.points,
    this.height = 84,
  });

  final List<DayActivityPoint> points;
  final double height;

  @override
  State<DotMatrixChart> createState() => _DotMatrixChartState();
}

class _DotMatrixChartState extends State<DotMatrixChart> {
  int? _selectedIdx;

  @override
  Widget build(BuildContext context) {
    final points = widget.points;
    if (points.isEmpty) return const SizedBox.shrink();

    final effectiveIdx = (_selectedIdx ?? points.length - 1).clamp(0, points.length - 1);
    final active = points[effectiveIdx];
    final maxReviews = points
        .map((p) => p.reviews)
        .fold<int>(1, (acc, v) => v > acc ? v : acc);
    final maxDots = ((widget.height - 6) / 6.5).floor().clamp(6, 14);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              child: Text(
                '14 DAYS · FSRS + OUTPUT',
                overflow: TextOverflow.ellipsis,
                style: ProferoText.microLabel,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                '${active.label} · ${active.reviews} rev · ${active.sessions} sess',
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontSize: 11,
                  color: ProferoColors.textProse,
                  fontFeatures: ProferoText.tabular,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: widget.height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(points.length, (idx) {
              final pt = points[idx];
              final isToday = idx == points.length - 1;
              final isSelected = idx == effectiveIdx && !isToday;
              final isEmpty = pt.reviews == 0;
              final dotCount = isEmpty
                  ? 1
                  : ((pt.reviews / maxReviews) * maxDots).ceil().clamp(1, maxDots);

              final dotColor = isEmpty
                  ? ProferoColors.subtleBorder
                  : isToday
                      ? ProferoColors.textPrimary
                      : isSelected
                          ? ProferoColors.heat3
                          : ProferoColors.textMuted;

              return GestureDetector(
                onTap: () => setState(() => _selectedIdx = idx),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.max,
                    children: List.generate(dotCount, (_) {
                      return Container(
                        width: 4.5,
                        height: 4.5,
                        margin: const EdgeInsets.only(top: 2.2),
                        decoration: BoxDecoration(
                          color: dotColor,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
