import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'core/widgets/main_navigation.dart';

class PoplyApp extends StatelessWidget {
  const PoplyApp({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder "escuta" o controller: sempre que o tema
    // escolhido muda, só este trecho é reconstruído com o novo themeMode.
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, themeMode, _) {
        return MaterialApp(
          title: 'Poply',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          home: MainNavigation(themeController: themeController),
        );
      },
    );
  }
}
