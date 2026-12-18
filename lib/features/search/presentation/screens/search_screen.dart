import 'package:flutter/material.dart';

import '../../../../core/widgets/coming_soon.dart';
import '../../../../core/widgets/screen_header.dart';

/// Tela de Busca (conteúdo chega na etapa de busca nas APIs).
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(title: 'Buscar'),
          Expanded(
            child: ComingSoon(
              icon: Icons.search,
              message: 'Em breve: busca em filmes, séries, livros e músicas.',
            ),
          ),
        ],
      ),
    );
  }
}
