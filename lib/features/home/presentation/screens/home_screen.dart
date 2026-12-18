import 'package:flutter/material.dart';

import '../../../../core/widgets/screen_header.dart';
import '../../../movies/data/movie.dart';
import '../../../movies/presentation/widgets/movie_card.dart';

/// Tela de Início. Por enquanto mostra filmes escritos à mão; na etapa do
/// TMDB ela passa a mostrar o que está "Em Alta" de verdade.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _fakeMovies = [
    Movie(
      title: 'Cidade de Deus',
      year: '2002',
      rating: 8.6,
      overview:
          'Dois meninos crescendo na violência da favela carioca seguem '
          'caminhos opostos: um vira fotógrafo, o outro traficante.',
    ),
    Movie(
      title: 'Parasita',
      year: '2019',
      rating: 8.5,
      overview:
          'Uma família pobre se infiltra aos poucos na casa de uma '
          'família rica em Seul, até o plano sair de controle.',
    ),
    Movie(
      title: 'Duna: Parte Dois',
      year: '2024',
      rating: 8.2,
      overview:
          'Paul Atreides se une aos Fremen para vingar sua família '
          'e evitar o futuro terrível que só ele consegue prever.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ScreenHeader(title: 'Poply'),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: _fakeMovies.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) =>
                  MovieCard(movie: _fakeMovies[index]),
            ),
          ),
        ],
      ),
    );
  }
}
