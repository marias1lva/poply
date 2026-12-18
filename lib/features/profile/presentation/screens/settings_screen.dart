import 'package:flutter/material.dart';

import '../../../../core/theme/poply_colors.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../core/widgets/neo_brutalist_box.dart';

/// Tela de Ajustes. Por enquanto tem só a seção "Aparência".
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.themeController});

  final ThemeController themeController;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = context.poplyColors;

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Text('Aparência', style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            '"Sistema" segue o modo claro ou escuro do seu celular.',
            style: textTheme.bodyMedium?.copyWith(color: colors.textMuted),
          ),
          const SizedBox(height: 16),
          // Ouve o controller para marcar a opção escolhida na hora.
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeController,
            builder: (context, mode, _) => _ThemeModeSelector(
              selected: mode,
              onChanged: themeController.setMode,
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeModeSelector extends StatelessWidget {
  const _ThemeModeSelector({required this.selected, required this.onChanged});

  final ThemeMode selected;
  final ValueChanged<ThemeMode> onChanged;

  static const _options = [
    (ThemeMode.system, Icons.brightness_auto_outlined, 'Sistema'),
    (ThemeMode.light, Icons.light_mode_outlined, 'Claro'),
    (ThemeMode.dark, Icons.dark_mode_outlined, 'Escuro'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (mode, icon, label) in _options) ...[
          if (mode != ThemeMode.system) const SizedBox(width: 12),
          Expanded(
            child: _ThemeOption(
              icon: icon,
              label: label,
              selected: mode == selected,
              onTap: () => onChanged(mode),
            ),
          ),
        ],
      ],
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;
    // Na opção escolhida o fundo é amarelo, então o texto usa a "tinta"
    // de cima das cores vivas (onPastel).
    final foreground = selected ? colors.onPastel : colors.text;

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? colors.accent : colors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: colors.border,
              width: NeoBrutalistBox.borderWidth,
            ),
            boxShadow: selected
                ? [BoxShadow(color: colors.shadow, offset: const Offset(3, 3))]
                : const [],
          ),
          child: Column(
            children: [
              Icon(icon, color: foreground),
              const SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
