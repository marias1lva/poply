import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Define os dois ThemeData do Poply (light e dark), usando as cores
/// centralizadas em [AppColors] e as fontes Syne (títulos) + DM Sans (corpo).
class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildTheme(
        background: AppColors.lightBackground,
        text: AppColors.lightText,
        border: AppColors.borderLight,
        shadow: AppColors.shadowLight,
        brightness: Brightness.light,
      );

  static ThemeData get dark => _buildTheme(
        background: AppColors.darkBackground,
        text: AppColors.darkText,
        border: AppColors.darkText,
        shadow: AppColors.shadowDark,
        brightness: Brightness.dark,
      );

  static ThemeData _buildTheme({
    required Color background,
    required Color text,
    required Color border,
    required Color shadow,
    required Brightness brightness,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.accent,
      onSecondary: AppColors.lightText,
      surface: background,
      onSurface: text,
      error: Colors.red,
      onError: Colors.white,
      outline: border,
      shadow: shadow,
    );

    final textTheme = TextTheme(
      // Syne para títulos: fonte expressiva, usada em headlines e destaques.
      displayLarge: GoogleFonts.syne(fontWeight: FontWeight.w800),
      displayMedium: GoogleFonts.syne(fontWeight: FontWeight.w800),
      headlineLarge: GoogleFonts.syne(fontWeight: FontWeight.w700),
      headlineMedium: GoogleFonts.syne(fontWeight: FontWeight.w700),
      titleLarge: GoogleFonts.syne(fontWeight: FontWeight.w700),
      // DM Sans para corpo: legível em textos longos e labels.
      bodyLarge: GoogleFonts.dmSans(),
      bodyMedium: GoogleFonts.dmSans(),
      labelLarge: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
    ).apply(
      bodyColor: text,
      displayColor: text,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        titleTextStyle: GoogleFonts.syne(
          fontWeight: FontWeight.w800,
          fontSize: 22,
          color: text,
        ),
      ),
    );
  }
}
