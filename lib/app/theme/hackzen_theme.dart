import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';

class HackZenTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: HackZenColors.violet,
      scaffoldBackgroundColor: HackZenColors.background,
      cardColor: HackZenColors.backgroundCard,
      colorScheme: const ColorScheme.dark(
        primary: HackZenColors.violet,
        secondary: HackZenColors.cyan,
        surface: HackZenColors.backgroundCard,
        error: HackZenColors.pink,
      ),
      textTheme: TextTheme(
        displayLarge: HackZenTypography.brandHero,
        headlineLarge: HackZenTypography.heading1,
        headlineMedium: HackZenTypography.heading2,
        bodyLarge: HackZenTypography.bodyLarge,
        bodyMedium: HackZenTypography.bodyMedium,
        bodySmall: HackZenTypography.bodySmall,
        labelLarge: HackZenTypography.label,
      ),
      useMaterial3: true,
    );
  }
}
