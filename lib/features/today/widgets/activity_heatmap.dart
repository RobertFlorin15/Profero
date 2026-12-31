import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';

class ActivityHeatmap extends StatelessWidget {
  const ActivityHeatmap({
    super.key,
    required this.levels84,
    required this.rightLabel,
    this.rows = 7,
  });

  final List<int> levels84;
  final String rightLabel;
  final int rows;

  static Color _colorForLevel(int lvl) {
    switch (lvl) {
      case 1:
        return ProferoColors.heat1;
      case 2:
        return ProferoColors.heat2;
      case 3:
        return ProferoColors.heat3;
      case 4:
        return ProferoColors.heat4;
      default:
        return ProferoColors.heat0;
    }
  }

  @override
  Widget build(BuildContext context) {
    const cols = 12;
    final totalCells = cols * rows;
    final padded = List<int>.filled(totalCells, 0);
    final src = levels84;
    if (src.isNotEmpty) {
      final slice = src.length > totalCells
          ? src.sublist(src.length - totalCells)
          : src;
      final offset = totalCells - slice.length;
      for (var i = 0; i < slice.length; i++) {
        padded[offset + i] = slice[i];
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('12 WEEKS', style: ProferoText.microLabel),
            Text(rightLabel, style: ProferoText.microLabel),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: totalCells,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemBuilder: (context, idx) {
            final lvl = padded[idx];
            final color = _colorForLevel(lvl);
            return Container(
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: lvl == 0 ? ProferoColors.hairline : color,
                  width: 1,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 6),
        const Text(
          'Brighter indicates more items promoted to active.',
          style: TextStyle(
            fontSize: 11,
            color: ProferoColors.textMicro,
          ),
        ),
      ],
    );
  }
}
