import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:profero/core/theme/profero_tokens.dart';

class ProferoHeader extends StatelessWidget {
  const ProferoHeader({
    super.key,
    required this.activeLanguage,
    required this.onLanguageChanged,
    required this.onOpenSettings,
  });

  final String activeLanguage;
  final ValueChanged<String> onLanguageChanged;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/svg/profero_mark.svg',
                width: 24,
                height: 24,
                semanticsLabel: 'Profero logo',
              ),
              const SizedBox(width: 10),
              const Text('PROFERO', style: ProferoText.brandWordmark),
            ],
          ),
          Row(
            children: [
              LangSegmentedToggle(
                activeLanguage: activeLanguage,
                onChanged: onLanguageChanged,
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onOpenSettings,
                behavior: HitTestBehavior.opaque,
                child: Semantics(
                  button: true,
                  label: 'Settings',
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: ProferoColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ProferoColors.subtleBorder,
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.tune_rounded,
                      size: 14,
                      color: ProferoColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class LangSegmentedToggle extends StatelessWidget {
  const LangSegmentedToggle({
    super.key,
    required this.activeLanguage,
    required this.onChanged,
    this.compact = false,
  });

  final String activeLanguage;
  final ValueChanged<String> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 2 : 3),
      decoration: BoxDecoration(
        color: ProferoColors.surface,
        borderRadius: BorderRadius.circular(ProferoRadii.pill),
        border: Border.all(color: ProferoColors.subtleBorder, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LangButton(
            label: 'EN',
            active: activeLanguage == 'en',
            compact: compact,
            onTap: () => onChanged('en'),
          ),
          const SizedBox(width: 2),
          _LangButton(
            label: 'IT',
            active: activeLanguage == 'it',
            compact: compact,
            onTap: () => onChanged('it'),
          ),
        ],
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  const _LangButton({
    required this.label,
    required this.active,
    required this.compact,
    required this.onTap,
  });

  final String label;
  final bool active;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 9 : 11,
          vertical: compact ? 3.5 : 5,
        ),
        decoration: BoxDecoration(
          color: active ? ProferoColors.activeChip : Colors.transparent,
          borderRadius: BorderRadius.circular(ProferoRadii.pill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: compact ? 9.5 : 10.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.84,
            color: active
                ? ProferoColors.textPrimary
                : ProferoColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
