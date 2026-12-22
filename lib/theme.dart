import 'package:flutter/material.dart';

/// Al-Qaswa brand colours, taken from alqaswa.app.
class AppColors {
  static const paper = Color(0xFFFBF6EA);
  static const paperRaised = Color(0xFFFFFDF6);
  static const paperDeep = Color(0xFFF1E8D2);
  static const ink = Color(0xFF1F1A12);
  static const inkSoft = Color(0xFF4A4235);
  static const inkMute = Color(0xFF6B604C);
  static const line = Color(0xFFE7DBBB);
  static const lineStrong = Color(0xFFC9B77C);
  static const brand = Color(0xFFB77A56);
  static const brandDeep = Color(0xFF8E5C40);
  static const brandTint = Color(0xFFF3E2D2);
  static const teal = Color(0xFF2E6E64);
  static const tealTint = Color(0xFFE3EFEC);
  static const night = Color(0xFF121A18);
  static const nightSky = Color(0xFF22302D);
  static const like = Color(0xFFA8432F);
}

class AppText {
  /// Display serif for headings (falls back to the platform serif).
  static const serif = 'serif';

  static const arabic = TextStyle(
    fontFamily: 'serif',
    fontSize: 28,
    height: 1.6,
    color: AppColors.ink,
  );

  static const urdu = TextStyle(
    fontSize: 16,
    height: 1.9,
    color: AppColors.inkSoft,
  );

  static const sectionLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
    color: AppColors.inkMute,
  );
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.brand,
    primary: AppColors.brandDeep,
    secondary: AppColors.teal,
    surface: AppColors.paper,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.paper,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.paper,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: AppText.serif,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
    ),
    dividerColor: AppColors.line,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.paperRaised,
      hintStyle: const TextStyle(color: AppColors.inkMute),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lineStrong),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lineStrong),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.brandDeep, width: 1.6),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
