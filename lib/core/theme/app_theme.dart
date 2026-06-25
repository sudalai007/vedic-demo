import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

/// AppTheme manages the creation of Light and Dark ThemeData.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.bgLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.accentGold,
        error: AppColors.error,
        surface: AppColors.cardLight,
        onPrimary: AppColors.white,
        onSecondary: AppColors.black,
        onError: AppColors.white,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardLight,
        elevation: AppDimensions.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          side: const BorderSide(color: AppColors.dividerLight, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerLight,
        thickness: 1,
      ),
      textTheme: _textTheme(Brightness.light),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.bgDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        secondary: AppColors.accentGold,
        error: AppColors.error,
        surface: AppColors.cardDark,
        onPrimary: AppColors.white,
        onSecondary: AppColors.black,
        onError: AppColors.white,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardDark,
        elevation: AppDimensions.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          side: const BorderSide(color: AppColors.dividerDark, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerDark,
        thickness: 1,
      ),
      textTheme: _textTheme(Brightness.dark),
    );
  }

  static TextTheme _textTheme(Brightness brightness) {
    final baseTextTheme = brightness == Brightness.light
        ? ThemeData.light().textTheme
        : ThemeData.dark().textTheme;

    final primaryTextColor = brightness == Brightness.light
        ? AppColors.textLightPrimary
        : AppColors.textDarkPrimary;

    final secondaryTextColor = brightness == Brightness.light
        ? AppColors.textLightSecondary
        : AppColors.textDarkSecondary;

    return GoogleFonts.outfitTextTheme(baseTextTheme).copyWith(
      headlineLarge: GoogleFonts.outfit(
        textStyle: baseTextTheme.headlineLarge,
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: primaryTextColor,
      ),
      headlineMedium: GoogleFonts.outfit(
        textStyle: baseTextTheme.headlineMedium,
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      titleLarge: GoogleFonts.outfit(
        textStyle: baseTextTheme.titleLarge,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: primaryTextColor,
      ),
      titleMedium: GoogleFonts.outfit(
        textStyle: baseTextTheme.titleMedium,
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
      ),
      bodyLarge: GoogleFonts.outfit(
        textStyle: baseTextTheme.bodyLarge,
        fontSize: 15,
        fontWeight: FontWeight.normal,
        color: primaryTextColor,
      ),
      bodyMedium: GoogleFonts.outfit(
        textStyle: baseTextTheme.bodyMedium,
        fontSize: 13,
        fontWeight: FontWeight.normal,
        color: secondaryTextColor,
      ),
      bodySmall: GoogleFonts.outfit(
        textStyle: baseTextTheme.bodySmall,
        fontSize: 11,
        fontWeight: FontWeight.normal,
        color: secondaryTextColor,
      ),
      labelLarge: GoogleFonts.outfit(
        textStyle: baseTextTheme.labelLarge,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: primaryTextColor,
      ),
    );
  }
}
