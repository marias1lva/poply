import 'package:flutter/material.dart';

import '../theme/poply_colors.dart';

/// Caixa base do estilo neo-brutalist: borda sólida e sombra deslocada
/// sem blur. As cores vêm do tema, então funcionam no light e no dark.
class NeoBrutalistBox extends StatelessWidget {
  const NeoBrutalistBox({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 16,
    this.shadowOffset = const Offset(3, 3),
  });

  final Widget child;

  /// Cor de fundo. Se não for passada, usa a cor de card do tema.
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Offset shadowOffset;

  /// Espessura da borda, igual em todo o app.
  static const double borderWidth = 2.5;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.card,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: colors.border, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: colors.shadow,
            offset: shadowOffset,
            blurRadius: 0, // sem blur: a sombra é um bloco sólido
          ),
        ],
      ),
      child: child,
    );
  }
}
