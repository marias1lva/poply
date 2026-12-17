import 'package:flutter/material.dart';

import '../../features/books/presentation/screens/books_screen.dart';
import '../../features/movies/presentation/screens/movies_screen.dart';
import '../../features/music/presentation/screens/music_screen.dart';
import '../../features/series/presentation/screens/series_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.onToggleTheme});

  /// Chamado quando o usuário toca no botão de sol/lua.
  final VoidCallback onToggleTheme;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const _screens = [
    MoviesScreen(),
    SeriesScreen(),
    BooksScreen(),
    MusicScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Poply'),
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            // Mostra o ícone do modo para o qual o botão vai levar.
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: isDark
                ? 'Mudar para modo claro'
                : 'Mudar para modo escuro',
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie),
            label: 'Filmes',
          ),
          NavigationDestination(
            icon: Icon(Icons.tv_outlined),
            selectedIcon: Icon(Icons.tv),
            label: 'Séries',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Livros',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note_outlined),
            selectedIcon: Icon(Icons.music_note),
            label: 'Músicas',
          ),
        ],
      ),
    );
  }
}
