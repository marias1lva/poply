import 'package:flutter/material.dart';

import '../theme/poply_colors.dart';
import 'neo_brutalist_box.dart';

/// Aviso de "em breve" para telas que ainda não têm conteúdo.
class ComingSoon extends StatelessWidget {
  const ComingSoon({
    super.key,
    required this.icon,
    required this.message,
    this.color,
  });

  final IconData icon;
  final String message;

  /// Cor de fundo do card (ex.: a cor de uma categoria).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;
    final background = color ?? colors.accent;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: NeoBrutalistBox(
          backgroundColor: background,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: colors.onPastel),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: colors.onPastel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
