import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme =
  ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor:
    AppColors.background,
    colorScheme:
    ColorScheme.fromSeed(
      seedColor: AppColors.primary,
    ),
    textTheme:
    GoogleFonts.dmSansTextTheme(),
    appBarTheme:
    const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor:
      Colors.white,
      foregroundColor:
      AppColors.textPrimary,
    ),
    inputDecorationTheme:
    InputDecorationTheme(
      filled: true,
      fillColor:
      AppColors.surface,
      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),
        borderSide:
        const BorderSide(
          color: AppColors.border,
        ),
      ),
      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),
        borderSide:
        const BorderSide(
          color: AppColors.border,
        ),
      ),
      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),
        borderSide:
        const BorderSide(
          color: AppColors.primary,
        ),
      ),
    ),
  );
}