import 'package:deliapp/presentation/theme/colors.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final ThemeData lightTheme = _createLightTheme();

  static ThemeData _createLightTheme() {
    final colors =
        ColorScheme.fromSeed(
          seedColor: AppColors.yellow,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.yellow,
          // onPrimary: AppColors.onPrimary,
          // surface: AppColors.background,
          // onSurface: AppColors.textPrimary,
          // error: AppColors.error,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,

      // Entire page background
      scaffoldBackgroundColor: colors.surface,

      // App bar
      appBarTheme: AppBarTheme(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        centerTitle: false,
      ),

      // Elevated buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),

      // Text fields
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        // fillColor: AppColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
