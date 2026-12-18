import 'package:flutter/material.dart';

/// Cabeçalho padrão das telas principais: título grande em Syne à
/// esquerda e, opcionalmente, um botão à direita.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          // O "?" só coloca o botão na linha se ele existir.
          ?trailing,
        ],
      ),
    );
  }
}
