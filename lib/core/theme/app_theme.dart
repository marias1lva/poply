import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'poply_colors.dart';

/// Define os dois ThemeData do Poply (light e dark), a partir das cores
/// de [AppColors] e das fontes Syne (títulos) + DM Sans (corpo).
class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildTheme(AppColors.light, Brightness.light);

  static ThemeData get dark => _buildTheme(AppColors.dark, Brightness.dark);

  static ThemeData _buildTheme(PoplyColors colors, Brightness brightness) {
    // O ColorScheme é a paleta que os widgets prontos do Material
    // (botões, barra de navegação, etc.) usam. Preenchemos com as nossas
    // cores para que esses widgets também sigam o Poply.
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.accent,
      onSecondary: colors.onPastel,
      surface: colors.background,
      onSurface: colors.text,
      error: Colors.red,
      onError: Colors.white,
      outline: colors.border,
      shadow: colors.shadow,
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
    ).apply(bodyColor: colors.text, displayColor: colors.text);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,
      // Aqui as cores do Poply são "penduradas" no tema, para serem lidas
      // com context.poplyColors.
      extensions: [colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.text,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.syne(
          fontWeight: FontWeight.w800,
          fontSize: 22,
          color: colors.text,
        ),
      ),
    );
  }
}
