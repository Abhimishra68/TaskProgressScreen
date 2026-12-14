import 'package:flutter/material.dart';

class AppColors {
  static const bgDeep = Color(0xFF0D1025);
  static const bgMid = Color(0xFF171B3A);
  static const bgTop = Color(0xFF211E4D);

  static const surface = Color(0xFF1D2247);
  static const surfaceElevated = Color(0xFF262B58);
  static const border = Color(0xFF343B73);

  static const primary = Color(0xFF7C5CFF);
  static const accentPink = Color(0xFFFF5C93);
  static const accentCyan = Color(0xFF38BDF8);
  static const accentEmerald = Color(0xFF34D399);
  static const accentAmber = Color(0xFFFBBF24);

  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFFA5B0D6);
  static const textMuted = Color(0xFF747FA8);

  static const backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgDeep, bgMid, bgTop],
  );

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accentPink],
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.bgDeep,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accentPink,
      surface: AppColors.surface,
      onPrimary: Colors.white,
      onSurface: AppColors.textPrimary,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.border, width: 1),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.bgDeep.withValues(alpha: 0.65),
      hintStyle: const TextStyle(color: AppColors.textMuted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.accentCyan, width: 1.5),
      ),
    ),
  );
}
