import 'package:flutter/material.dart';

/// Strict OLED monochrome palette with only two surgical semantic accents (<5% of UI).
/// Zero gradients, zero drop shadows, zero neon glows.
abstract final class ProferoColors {
  static const Color amoled = Color(0xFF000000);
  static const Color backdrop = Color(0xFF070708);
  static const Color surface = Color(0xFF121214);
  static const Color surfaceHover = Color(0xFF18181B);
  static const Color activeChip = Color(0xFF27272A);

  static const Color hairline = Color(0xFF242426);
  static const Color subtleBorder = Color(0xFF1C1C1E);
  static const Color buttonBorder = Color(0xFF27272A);
  static const Color strongBorder = Color(0xFF3F3F46);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textProse = Color(0xFFE4E4E7);
  static const Color textSecondary = Color(0xFF8E8E93);
  static const Color textMicro = Color(0xFF71717A);
  static const Color textMuted = Color(0xFF52525B);

  // Surgical semantic accents
  static const Color accentSage = Color(0xFF8FB59B); // EN C1 upgrades & Passive -> Active
  static const Color accentTerracotta = Color(0xFFC98A7A); // RO -> IT interferences

  // Heatmap levels
  static const Color heat0 = Color(0xFF000000);
  static const Color heat1 = Color(0xFF27272A);
  static const Color heat2 = Color(0xFF52525B);
  static const Color heat3 = Color(0xFFA1A1AA);
  static const Color heat4 = Color(0xFFFFFFFF);

  static const Color sheetScrim = Color(0xB8000000);
}

abstract final class ProferoRadii {
  static const double card = 16;
  static const double innerBlock = 12;
  static const double sheet = 24;
  static const double pill = 999;
}

abstract final class ProferoFonts {
  static const String sans = 'Inter';
  static const String mono = 'JetBrainsMono';
}

abstract final class ProferoText {
  static const List<FontFeature> tabular = [FontFeature.tabularFigures()];

  static const TextStyle microLabel = TextStyle(
    fontFamily: ProferoFonts.sans,
    fontSize: 10.5,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.26, // ~0.12em
    color: ProferoColors.textMicro,
  );

  static const TextStyle prose = TextStyle(
    fontFamily: ProferoFonts.sans,
    fontSize: 14,
    height: 1.55,
    color: ProferoColors.textProse,
  );

  static const TextStyle screenTitle = TextStyle(
    fontFamily: ProferoFonts.sans,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.4,
    color: ProferoColors.textPrimary,
  );

  static const TextStyle brandWordmark = TextStyle(
    fontFamily: ProferoFonts.sans,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    letterSpacing: 2.86, // ~0.22em
    color: ProferoColors.textPrimary,
  );

  static TextStyle mono({
    double size = 11,
    Color color = ProferoColors.textProse,
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
    bool tabularFigures = false,
  }) {
    return TextStyle(
      fontFamily: ProferoFonts.mono,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
      fontFeatures: tabularFigures ? tabular : null,
    );
  }
}
