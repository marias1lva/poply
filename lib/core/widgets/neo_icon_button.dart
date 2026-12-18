import 'package:flutter/material.dart';

import '../theme/poply_colors.dart';
import 'neo_brutalist_box.dart';

/// Botão quadrado só com ícone, com borda e sombra sólida.
/// Usado em cabeçalhos (ex.: a engrenagem que abre os Ajustes).
class NeoIconButton extends StatelessWidget {
  const NeoIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;

  /// Texto que aparece ao segurar o botão e que leitores de tela anunciam.
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: GestureDetector(
          onTap: onPressed,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: colors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colors.border,
                width: NeoBrutalistBox.borderWidth,
              ),
              boxShadow: [
                BoxShadow(color: colors.shadow, offset: const Offset(3, 3)),
              ],
            ),
            child: Icon(icon, size: 22, color: colors.text),
          ),
        ),
      ),
    );
  }
}
