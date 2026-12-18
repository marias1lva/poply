import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/theme/theme_controller.dart';

Future<void> main() async {
  // Necessário antes de usar plugins (como o shared_preferences) no main:
  // garante que o Flutter já está pronto para conversar com o celular.
  WidgetsFlutterBinding.ensureInitialized();

  // Abre o armazenamento do celular uma vez só, antes de desenhar o app,
  // para o tema salvo já valer na primeira tela.
  final prefs = await SharedPreferences.getInstance();

  runApp(PoplyApp(themeController: ThemeController(prefs)));
}
