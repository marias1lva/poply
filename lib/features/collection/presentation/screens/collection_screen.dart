import 'package:flutter/material.dart';

import '../../../../core/widgets/coming_soon.dart';
import '../../../../core/widgets/screen_header.dart';

/// Tela da Coleção (estante, diário e listas chegam nas próximas etapas).
class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: 'Coleção'),
          Expanded(
            child: ComingSoon(
              icon: Icons.confirmation_number_outlined,
              message:
                  'Em breve: tudo que você favoritar e registrar fica aqui.',
            ),
          ),
        ],
      ),
    );
  }
}
