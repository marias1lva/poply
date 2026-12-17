import 'package:flutter/material.dart';

/// As cores do Poply organizadas por PAPEL (para que a cor serve), e não
/// pelo nome da cor.
///
/// Este arquivo só define a "forma" das cores. Os VALORES ficam em
/// `app_colors.dart`, que é o único arquivo a editar para trocar a paleta.
///
/// Por ser uma [ThemeExtension], este objeto fica pendurado dentro do
/// [ThemeData]. Assim qualquer widget lê as cores certas para o modo atual
/// (light ou dark) com `context.poplyColors`, sem precisar perguntar
/// "estou no dark mode?".
@immutable
class PoplyColors extends ThemeExtension<PoplyColors> {
  const PoplyColors({
    required this.background,
    required this.card,
    required this.text,
    required this.textMuted,
    required this.border,
    required this.shadow,
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.extra,
    required this.movies,
    required this.series,
    required this.books,
    required this.music,
    required this.onPastel,
  });

  /// Fundo das telas.
  final Color background;

  /// Fundo de cards e caixas "neutras" (sem cor de categoria).
  final Color card;

  /// Texto principal, usado sobre [background] e [card].
  final Color text;

  /// Texto secundário (datas, legendas), mais clarinho que [text].
  final Color textMuted;

  /// Contorno sólido do estilo neo-brutalist.
  final Color border;

  /// Sombra deslocada (sem blur) do estilo neo-brutalist.
  final Color shadow;

  /// Cor principal da marca (botões, destaques).
  final Color primary;

  /// Texto e ícones desenhados em cima de [primary].
  final Color onPrimary;

  /// Cor de acento (selos de nota, etiquetas).
  final Color accent;

  /// Cor extra para variar os destaques.
  final Color extra;

  /// Cores de cada categoria.
  final Color movies;
  final Color series;
  final Color books;
  final Color music;

  /// "Tinta" para texto, ícones e bordas desenhados em cima de uma cor
  /// clara/viva: as cores de categoria e o [accent]. Essas cores não mudam
  /// entre light e dark, então o que fica em cima delas também não muda.
  final Color onPastel;

  /// Obrigatório em toda ThemeExtension: cria uma cópia trocando só
  /// algumas cores.
  @override
  PoplyColors copyWith({
    Color? background,
    Color? card,
    Color? text,
    Color? textMuted,
    Color? border,
    Color? shadow,
    Color? primary,
    Color? onPrimary,
    Color? accent,
    Color? extra,
    Color? movies,
    Color? series,
    Color? books,
    Color? music,
    Color? onPastel,
  }) {
    return PoplyColors(
      background: background ?? this.background,
      card: card ?? this.card,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      border: border ?? this.border,
      shadow: shadow ?? this.shadow,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      extra: extra ?? this.extra,
      movies: movies ?? this.movies,
      series: series ?? this.series,
      books: books ?? this.books,
      music: music ?? this.music,
      onPastel: onPastel ?? this.onPastel,
    );
  }

  /// Obrigatório em toda ThemeExtension: mistura duas paletas. É o que faz
  /// a troca light ⇄ dark acontecer com uma animação suave, em vez de um
  /// "pulo" de cor.
  @override
  PoplyColors lerp(PoplyColors? other, double t) {
    if (other == null) return this;
    return PoplyColors(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      border: Color.lerp(border, other.border, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      extra: Color.lerp(extra, other.extra, t)!,
      movies: Color.lerp(movies, other.movies, t)!,
      series: Color.lerp(series, other.series, t)!,
      books: Color.lerp(books, other.books, t)!,
      music: Color.lerp(music, other.music, t)!,
      onPastel: Color.lerp(onPastel, other.onPastel, t)!,
    );
  }
}

/// Atalho para ler as cores: `context.poplyColors.border`.
extension PoplyColorsContext on BuildContext {
  PoplyColors get poplyColors => Theme.of(this).extension<PoplyColors>()!;
}
