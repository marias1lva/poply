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
///
/// Paleta atual: "Papel & Tinta", um caderno de colecionador. Papel creme,
/// tinta índigo no lugar do preto puro e cores de adesivo.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // 1. Paleta crua
  // ---------------------------------------------------------------------------

  // Base
  static const Color _ink = Color(0xFF1F1B3A); // tinta: índigo bem escuro
  static const Color _paper = Color(0xFFFBF5E9); // papel creme
  static const Color _foldedPaper = Color(0xFFF2E8D2); // papel dobrado
  static const Color _inkMuted = Color(0xFF5E5878); // texto secundário

  // Cores vivas
  static const Color _tomato = Color(0xFFFF6A3D); // tomate
  static const Color _mustard = Color(0xFFFFC83D); // mostarda
  static const Color _indigo = Color(0xFF7A86F5); // anil

  // Categorias
  static const Color _peach = Color(0xFFFFC6AE); // Filmes
  static const Color _lightIndigo = Color(0xFFC3CBFF); // Séries
  static const Color _sage = Color(0xFFCDE5B0); // Livros
  static const Color _lilac = Color(0xFFE3CCFF); // Músicas

  // Dark: "noite de cinema"
  static const Color _night = Color(0xFF16132B); // fundo dark
  static const Color _charcoal = Color(0xFF252140); // card dark
  static const Color _nightInk = Color(0xFF0A0816); // borda dark (opção A)
  static const Color _paperMuted = Color(0xFFB9B3D6); // texto secundário dark

  // ---------------------------------------------------------------------------
  // 2. Papéis no light e no dark
  // ---------------------------------------------------------------------------

  static const PoplyColors light = PoplyColors(
    background: _paper,
    card: _foldedPaper,
    text: _ink,
    textMuted: _inkMuted,
    border: _ink,
    shadow: _ink,
    primary: _tomato,
    // Tinta em cima do tomate: o branco não tem contraste suficiente.
    onPrimary: _ink,
    accent: _mustard,
    extra: _indigo,
    movies: _peach,
    series: _lightIndigo,
    books: _sage,
    music: _lilac,
    onPastel: _ink,
  );

  static const PoplyColors dark = PoplyColors(
    background: _night,
    card: _charcoal,
    text: _paper,
    textMuted: _paperMuted,
    // Borda escura também no dark: os cards parecem adesivos e a sombra
    // tomate faz o contorno.
    border: _nightInk,
    shadow: _tomato,
    primary: _tomato,
    onPrimary: _ink,
    accent: _mustard,
    extra: _indigo,
    movies: _peach,
    series: _lightIndigo,
    books: _sage,
    music: _lilac,
    onPastel: _ink,
  );
}
