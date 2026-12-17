import 'package:flutter/material.dart';

import 'poply_colors.dart';

/// ÚNICO lugar com os valores das cores do Poply.
///
/// Para trocar a paleta, edite só este arquivo:
///   1. Os valores "crus" da paleta (a parte de cima).
///   2. Qual valor cru vai em cada papel, no light e no dark (a parte de baixo).
///
/// Nenhum widget deve usar `AppColors.algumaCor` direto: os widgets leem
/// `context.poplyColors`, que já entrega a versão certa para o modo atual.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // 1. Paleta crua
  // ---------------------------------------------------------------------------

  static const Color _pink = Color(0xFFFF5C8A); // rosa pop
  static const Color _yellow = Color(0xFFFFD84D); // amarelo vivo
  static const Color _purple = Color(0xFFA855F7); // roxo vibrante
  static const Color _ink = Color(0xFF1A1A1A); // preto
  static const Color _white = Color(0xFFFFFFFF);

  static const Color _babyBlue = Color(0xFFB5E2FA); // Filmes
  static const Color _lavender = Color(0xFFCFBAF0); // Séries
  static const Color _mint = Color(0xFFB8F0CF); // Livros
  static const Color _lightPink = Color(0xFFFFD6E7); // Músicas

  static const Color _paper = Color(0xFFFAFAF7); // fundo light
  static const Color _sand = Color(0xFFF0EDE6); // card light
  static const Color _night = Color(0xFF0F0F13); // fundo dark
  static const Color _graphite = Color(0xFF1A1A22); // card dark
  static const Color _bone = Color(0xFFF0EEE8); // texto dark

  // ---------------------------------------------------------------------------
  // 2. Papéis no light e no dark
  // ---------------------------------------------------------------------------

  static const PoplyColors light = PoplyColors(
    background: _paper,
    card: _sand,
    text: _ink,
    border: _ink,
    shadow: _ink,
    primary: _pink,
    onPrimary: _white,
    accent: _yellow,
    extra: _purple,
    movies: _babyBlue,
    series: _lavender,
    books: _mint,
    music: _lightPink,
    onPastel: _ink,
  );

  static const PoplyColors dark = PoplyColors(
    background: _night,
    card: _graphite,
    text: _bone,
    border: _bone,
    shadow: _pink, // no dark, a sombra vira rosa
    primary: _pink,
    onPrimary: _white,
    accent: _yellow,
    extra: _purple,
    movies: _babyBlue,
    series: _lavender,
    books: _mint,
    music: _lightPink,
    onPastel: _ink,
  );
}
