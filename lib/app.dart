import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/widgets/main_navigation.dart';

class PoplyApp extends StatefulWidget {
  const PoplyApp({super.key});

  @override
  State<PoplyApp> createState() => _PoplyAppState();
}

class _PoplyAppState extends State<PoplyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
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
      home: const MainNavigation(),
    );
  }
}
