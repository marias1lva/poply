import 'package:flutter/material.dart';

import '../../../../core/theme/poply_colors.dart';
import '../../../../core/widgets/neo_brutalist_box.dart';
import '../../data/movie.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = context.poplyColors;

    return NeoBrutalistBox(
      backgroundColor: colors.movies,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 100,
            decoration: BoxDecoration(
              color: colors.card,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colors.onPastel, width: 2),
            ),
            child: Icon(Icons.movie_outlined, color: colors.text),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.onPastel,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      movie.year,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onPastel,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _RatingBadge(rating: movie.rating),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  movie.overview,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onPastel,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      decoration: BoxDecoration(
        color: colors.accent,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: colors.onPastel, width: 2),
      ),
      child: Text(
        '★ ${rating.toStringAsFixed(1)}',
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: colors.onPastel, fontSize: 12),
      ),
    );
  }
}
