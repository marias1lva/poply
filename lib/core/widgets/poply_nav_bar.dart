import 'package:flutter/material.dart';

import '../theme/poply_colors.dart';
import 'neo_brutalist_box.dart';

/// Um item da barra de navegação.
class PoplyNavItem {
  const PoplyNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

/// Barra de navegação inferior no estilo do Poply.
///
/// Feita "na mão" porque a NavigationBar pronta do Material não aceita
/// borda grossa e sombra sólida. A aba ativa vira uma pílula com o nome;
/// as outras mostram só o ícone.
class PoplyNavBar extends StatelessWidget {
  const PoplyNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<PoplyNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          top: BorderSide(
            color: colors.border,
            width: NeoBrutalistBox.borderWidth,
          ),
        ),
      ),
      // SafeArea evita a barrinha de gestos do celular (embaixo da tela).
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < items.length; i++)
                _NavButton(
                  item: items[i],
                  selected: i == selectedIndex,
                  onTap: () => onSelected(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final PoplyNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.poplyColors;

    // Semantics descreve o botão para leitores de tela (acessibilidade).
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12),
          decoration: selected
              ? BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: colors.border,
                    width: NeoBrutalistBox.borderWidth,
                  ),
                  boxShadow: [
                    BoxShadow(color: colors.shadow, offset: const Offset(3, 3)),
                  ],
                )
              : const BoxDecoration(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                item.icon,
                size: 22,
                color: selected ? colors.onPrimary : colors.text,
              ),
              if (selected) ...[
                const SizedBox(width: 8),
                Text(
                  item.label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
