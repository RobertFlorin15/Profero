import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';

/// Floating text-only 4-tab bottom navigation pill matching Altius & Profero contract.
class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.activeIndex,
    required this.onSelected,
  });

  final int activeIndex;
  final ValueChanged<int> onSelected;

  static const _tabs = ['Today', 'Inbox', 'Grammar', 'Lexicon'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: ProferoColors.surface,
            borderRadius: BorderRadius.circular(ProferoRadii.pill),
            border: Border.all(color: ProferoColors.subtleBorder, width: 1),
          ),
          child: Row(
            children: List.generate(_tabs.length, (idx) {
              final active = idx == activeIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onSelected(idx),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? ProferoColors.textPrimary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(ProferoRadii.pill),
                    ),
                    alignment: Alignment.center,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _tabs[idx],
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight:
                              active ? FontWeight.w600 : FontWeight.w500,
                          color: active
                              ? ProferoColors.amoled
                              : ProferoColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
