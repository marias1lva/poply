import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Guarda qual tema o usuário escolheu (sistema, claro ou escuro) e salva
/// essa escolha no celular.
///
/// É um [ValueNotifier]: uma "caixinha" com um valor dentro ([value]) que
/// avisa quem estiver ouvindo sempre que o valor muda. O `PoplyApp` ouve
/// essa caixinha e redesenha o app com o tema novo.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController(this._prefs) : super(_readSaved(_prefs));

  /// Nome da "gaveta" onde a escolha fica salva no celular.
  static const storageKey = 'theme_mode';

  final SharedPreferences _prefs;

  /// Lê a escolha salva. Se não houver nada salvo (primeira vez abrindo o
  /// app) ou o valor for desconhecido, segue o tema do celular.
  static ThemeMode _readSaved(SharedPreferences prefs) {
    final saved = prefs.getString(storageKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  /// Troca o tema na hora e salva a escolha no celular.
  Future<void> setMode(ThemeMode mode) async {
    value = mode; // avisa o app imediatamente
    await _prefs.setString(storageKey, mode.name); // 'system', 'light', 'dark'
  }
}
