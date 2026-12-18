import 'package:flutter/material.dart';

import '../../features/collection/presentation/screens/collection_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../theme/theme_controller.dart';
import 'poply_nav_bar.dart';

/// "Casca" do app: a barra de baixo e as 4 telas principais.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.themeController});

  /// Repassado ao Perfil, que leva aos Ajustes.
  final ThemeController themeController;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const _items = [
    PoplyNavItem(icon: Icons.home_outlined, label: 'Início'),
    PoplyNavItem(icon: Icons.search, label: 'Buscar'),
    PoplyNavItem(icon: Icons.confirmation_number_outlined, label: 'Coleção'),
    PoplyNavItem(icon: Icons.person_outline, label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack mantém as 4 telas "vivas" e mostra só a escolhida:
      // ao voltar para uma aba, ela continua onde estava (ex.: a rolagem).
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const HomeScreen(),
          const SearchScreen(),
          const CollectionScreen(),
          ProfileScreen(themeController: widget.themeController),
        ],
      ),
      bottomNavigationBar: PoplyNavBar(
        items: _items,
        selectedIndex: _selectedIndex,
        onSelected: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}
