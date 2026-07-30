import 'package:flutter/material.dart';

import '../../data/movie.dart';
import '../widgets/movie_card.dart';

class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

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
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _fakeMovies.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) => MovieCard(movie: _fakeMovies[index]),
    );
  }
}
