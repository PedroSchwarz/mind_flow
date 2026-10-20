import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';

/// An icon on a soft rounded square: leads list rows, cards and empty
/// states.
///
/// Defaults to the quiet selection tone; pass an interest's translucent
/// accent as [background] to name a topic.
class IconTile extends StatelessWidget {
  const IconTile({
    required this.icon,
    this.size = 40,
    this.background,
    this.foreground,
    this.filled = false,
    super.key,
  });

  final IconData icon;

  /// The tile's side; the icon is a bit over half of it.
  final double size;
  final Color? background;
  final Color? foreground;

  /// Fills the icon, for a selected item or a result.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background ?? colors.interactiveSecondary,
          borderRadius: BorderRadius.all(Radius.circular(size * 0.3)),
        ),
        child: Center(
          child: Icon(
            icon,
            size: size * 0.55,
            fill: filled ? 1 : 0,
            color: foreground ?? colors.onInteractiveSecondary,
          ),
        ),
      ),
    );
  }
}
