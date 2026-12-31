import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';

class ClozeText extends StatelessWidget {
  const ClozeText({
    super.key,
    required this.prompt,
    required this.answer,
    required this.revealed,
    required this.accentKind,
  });

  final String prompt;
  final String answer;
  final bool revealed;
  final String accentKind; // 'sage' | 'terra' | 'neutral'

  @override
  Widget build(BuildContext context) {
    const marker = '_____';
    final idx = prompt.indexOf(marker);
    final before = idx >= 0 ? prompt.substring(0, idx) : prompt;
    final after = idx >= 0 ? prompt.substring(idx + marker.length) : '';

    final (Color answerColor, Color underlineColor) = switch (accentKind) {
      'terra' => (
          ProferoColors.accentTerracotta,
          const Color(0x73C98A7A),
        ),
      'sage' => (
          ProferoColors.accentSage,
          const Color(0x738FB59B),
        ),
      _ => (
          ProferoColors.textPrimary,
          ProferoColors.strongBorder,
        ),
    };

    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontFamily: ProferoFonts.sans,
          fontSize: 18,
          height: 1.6,
          color: ProferoColors.textProse,
        ),
        children: [
          TextSpan(text: before),
          if (!revealed)
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: Container(
                width: 92,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: ProferoColors.textPrimary,
                      width: 1.5,
                    ),
                  ),
                ),
                child: const SizedBox(height: 18),
              ),
            )
          else
            TextSpan(
              text: answer,
              style: TextStyle(
                color: answerColor,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: underlineColor,
                decorationThickness: 1.5,
              ),
            ),
          if (idx >= 0) TextSpan(text: after),
        ],
      ),
    );
  }
}
