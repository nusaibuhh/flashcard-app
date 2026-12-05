import 'package:flutter/material.dart';

/// Pastel pixel-art color palette inspired by the PixelStudy design.
class PixelColors {
  PixelColors._();

  // Surfaces & Backgrounds
  static const Color background = Color(0xFFFAF7FF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceTinted = Color(0xFFF3EEFD);
  static const Color surfaceLavender = Color(0xFFEDE6FA);

  // Borders & Shadows
  static const Color cardBorder = Color(0xFFE0D5F3);
  static const Color cardShadow = Color(0x143E2D6B);
  static const Color pixelOutline = Color(0xFF3E2B56);

  // Typography
  static const Color textPrimary = Color(0xFF332556);
  static const Color textSecondary = Color(0xFF726391);
  static const Color textMuted = Color(0xFF9C8EB8);

  // Primary Coral Pink CTA
  static const Color coralPrimary = Color(0xFFF3708A);
  static const Color coralHighlight = Color(0xFFFA93A8);
  static const Color coralShadow = Color(0xFFD6516E);
  static const Color coralBorder = Color(0xFF8C3B56);

  // Secondary Lavender Accent
  static const Color lavenderPrimary = Color(0xFF8F76D9);
  static const Color lavenderDark = Color(0xFF6B53B5);
  static const Color lavenderBorder = Color(0xFFA996DC);

  // Progress Bars
  static const Color mintBar = Color(0xFF70CCA0);
  static const Color mintHighlight = Color(0xFF9BE0BE);
  static const Color mintTrack = Color(0xFFE7F5ED);
  static const Color mintBorder = Color(0xFF9FD3B8);

  static const Color blueBar = Color(0xFF69A4E8);
  static const Color blueHighlight = Color(0xFF96C2F2);
  static const Color blueTrack = Color(0xFFE9F1FB);

  // Streak Badge
  static const Color streakBg = Color(0xFFFFF4DC);
  static const Color streakBorder = Color(0xFFF2D28B);
  static const Color streakText = Color(0xFFD68222);

  // Landing Backdrop
  static const Color skyTop = Color(0xFFB5C5F4);
  static const Color skyMid = Color(0xFFDFD5F9);
  static const Color skyBottom = Color(0xFFFCE0EC);
  static const Color grassLight = Color(0xFF85B87B);
  static const Color grassMid = Color(0xFF689D67);
  static const Color grassDark = Color(0xFF4C7A52);
}

/// Application theme configuration for PixelStudy.
class PixelTheme {
  PixelTheme._();

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: PixelColors.lavenderPrimary,
        surface: PixelColors.background,
      ),
      scaffoldBackgroundColor: PixelColors.background,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        headlineMedium: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: PixelColors.textPrimary,
          letterSpacing: -0.3,
        ),
        titleLarge: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: PixelColors.textPrimary,
          letterSpacing: -0.2,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: PixelColors.textPrimary,
        ),
        bodyLarge: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: PixelColors.textSecondary,
        ),
        bodyMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: PixelColors.textSecondary,
        ),
        labelLarge: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: PixelColors.textPrimary,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: PixelColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: PixelColors.cardBorder, width: 1.5),
        ),
      ),
    );
  }
}
