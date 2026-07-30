import 'package:flutter/material.dart';

class NeoBrutalistBox extends StatelessWidget {
  const NeoBrutalistBox({
    super.key,
    required this.child,
    this.backgroundColor,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 16,
    this.shadowOffset = const Offset(3, 3),
  });

  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Offset shadowOffset;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: colorScheme.outline, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow,
            offset: shadowOffset,
            blurRadius:
                0,
          ),
        ],
      ),
      child: child,
    );
  }
}
