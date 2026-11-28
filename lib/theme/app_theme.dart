import 'package:flutter/material.dart';

class AppColors {
  static const Color paperBg = Color(0xFFF7F6EE);
  static const Color paperSurface = Color(0xFFFFFDF7);
  static const Color paperGrid = Color(0xFFE7E2D3);
  static const Color ink = Color(0xFF3D3D3A);
  static const Color inkMuted = Color(0xFF7A776E);
  static const Color accentOrange = Color(0xFFE89E09);
  static const Color accentCoral = Color(0xFFFF7A59);
  static const Color accentMint = Color(0xFF4CC9B0);
  static const Color accentLavender = Color(0xFF8277DB);
  static const Color accentSky = Color(0xFF4CD9E8);
  static const Color border = Color(0xFFE3DEC9);
  static const Color playheadLine = Color(0xFFFF6B57);
}

class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.accentOrange,
      surface: AppColors.paperBg,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.paperBg,
      fontFamily: 'ComicRelief',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paperBg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'ComicRelief',
          fontWeight: FontWeight.w700,
          fontSize: 22,
          color: AppColors.ink,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.paperSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accentOrange,
          foregroundColor: Colors.white,
          textStyle: const TextStyle(
            fontFamily: 'ComicRelief',
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.paperSurface,
        selectedColor: AppColors.accentOrange.withValues(alpha: 0.2),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        labelStyle: const TextStyle(
          fontFamily: 'ComicRelief',
          color: AppColors.ink,
          fontSize: 13,
        ),
      ),
    );
  }
}
