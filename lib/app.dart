import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/widgets/main_navigation.dart';

class PoplyApp extends StatefulWidget {
  const PoplyApp({super.key});

  @override
  State<PoplyApp> createState() => _PoplyAppState();
}

class _PoplyAppState extends State<PoplyApp> {
  // Começa seguindo o tema do celular (ThemeMode.system).
  ThemeMode _themeMode = ThemeMode.system;

  /// Troca para o modo oposto ao que está NA TELA agora.
  ///
  /// Quando o modo é "system", olhamos o tema do celular para saber o que
  /// o usuário está vendo. Sem isso, o primeiro toque poderia "trocar" de
  /// dark para dark e parecer que o botão não funciona.
  void _toggleTheme() {
    final platformBrightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;

    final isDarkNow = switch (_themeMode) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => platformBrightness == Brightness.dark,
    };

    setState(() {
      _themeMode = isDarkNow ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poply',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: MainNavigation(onToggleTheme: _toggleTheme),
    );
  }
}
