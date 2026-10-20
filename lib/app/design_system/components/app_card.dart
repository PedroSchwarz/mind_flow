import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';

/// A flat card: a 1px subtle outline instead of a shadow, 16px corners.
/// Tappable when [onTap] is set.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
    this.color,
    this.borderColor,
    this.radius = AppSpacing.xl,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  /// Defaults to the card background.
  final Color? color;

  /// Defaults to the subtle border.
  final Color? borderColor;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final Widget content = Padding(padding: padding, child: child);

    return Material(
      color: color ?? colors.backgroundCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        side: BorderSide(color: borderColor ?? colors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: switch (onTap) {
        final VoidCallback onTap => InkWell(
          onTap: onTap,
          overlayColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.pressed)
                ? colors.interactivePrimary.withValues(alpha: 0.10)
                : states.contains(WidgetState.hovered) ||
                      states.contains(WidgetState.focused)
                ? colors.interactivePrimary.withValues(alpha: 0.06)
                : null,
          ),
          child: content,
        ),
        null => content,
      },
    );
  }
}
