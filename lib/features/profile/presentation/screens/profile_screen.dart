import 'package:flutter/material.dart';

import '../../../../core/theme/poply_colors.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/widgets/coming_soon.dart';
import '../../../../core/widgets/neo_icon_button.dart';
import '../../../../core/widgets/screen_header.dart';
import 'settings_screen.dart';

/// Tela de Perfil. A engrenagem no topo abre os Ajustes.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.themeController});

  /// Recebido da navegação só para repassar aos Ajustes.
  final ThemeController themeController;

  void _openSettings(BuildContext context) {
    // Navigator.push "empilha" uma tela nova por cima da atual.
    // O botão de voltar (ou o gesto) "desempilha" e volta para cá.
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(themeController: themeController),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScreenHeader(
            title: 'Perfil',
            trailing: NeoIconButton(
              icon: Icons.settings_outlined,
              tooltip: 'Ajustes',
              onPressed: () => _openSettings(context),
            ),
          ),
          Expanded(
            child: ComingSoon(
              icon: Icons.person_outline,
              color: context.poplyColors.extra,
              message:
                  'Em breve: seus favoritos, números do ano e listas aparecem aqui.',
            ),
          ),
        ],
      ),
    );
  }
}
