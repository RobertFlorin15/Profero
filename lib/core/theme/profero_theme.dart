import 'package:flutter/material.dart';
import 'package:profero/core/theme/profero_tokens.dart';

abstract final class ProferoTheme {
  static ThemeData dark() {
    const colorScheme = ColorScheme.dark(
      brightness: Brightness.dark,
      primary: ProferoColors.textPrimary,
      onPrimary: ProferoColors.amoled,
      secondary: ProferoColors.accentSage,
      onSecondary: ProferoColors.amoled,
      error: ProferoColors.accentTerracotta,
      onError: ProferoColors.amoled,
      surface: ProferoColors.surface,
      onSurface: ProferoColors.textPrimary,
      outline: ProferoColors.hairline,
      outlineVariant: ProferoColors.subtleBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      fontFamily: ProferoFonts.sans,
      scaffoldBackgroundColor: ProferoColors.amoled,
      canvasColor: ProferoColors.amoled,
      dividerColor: ProferoColors.subtleBorder,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      shadowColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: ProferoColors.amoled,
        foregroundColor: ProferoColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        shadowColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: ProferoColors.surface,
        elevation: 0,
        modalElevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ProferoRadii.sheet),
          ),
          side: BorderSide(color: ProferoColors.hairline, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ProferoColors.amoled,
        hintStyle: const TextStyle(
          color: ProferoColors.textMicro,
          fontSize: 13,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
          borderSide: const BorderSide(color: ProferoColors.hairline, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
          borderSide: const BorderSide(color: ProferoColors.strongBorder, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProferoRadii.innerBlock),
          borderSide: const BorderSide(color: ProferoColors.accentTerracotta, width: 1),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: ProferoColors.surface,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ProferoRadii.card),
          side: const BorderSide(color: ProferoColors.hairline, width: 1),
        ),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: ProferoColors.textPrimary,
        selectionColor: Color(0x408FB59B),
        selectionHandleColor: ProferoColors.textPrimary,
      ),
    );
  }
}
