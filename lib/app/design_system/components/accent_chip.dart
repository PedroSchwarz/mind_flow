import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';

/// A selectable pill. With an [accent] (an interest's hue) it's tinted
/// 16% at rest and 50% when selected, with primary text on top, so it
/// works in both themes; without one it uses the quiet selection tone.
///
/// Selection never relies on color alone: a selected chip swaps its icon
/// for a check and its label goes bold.
class AccentChip extends StatelessWidget {
  const AccentChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.icon,
    this.accent,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final Color? accent = this.accent;

    final (Color fill, Color border, Color foreground) = switch (accent) {
      final Color hue => (
        hue.withValues(alpha: isSelected ? 0.5 : 0.16),
        Colors.transparent,
        colors.textPrimary,
      ),
      null when isSelected => (
        colors.interactiveSecondary,
        colors.interactiveSecondary,
        colors.onInteractiveSecondary,
      ),
      null => (colors.backgroundCard, colors.borderDefault, colors.textPrimary),
    };
    final IconData? leading = isSelected ? AppIcons.check : icon;

    return Semantics(
      button: true,
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: ShapeDecoration(
          color: fill,
          shape: StadiumBorder(side: BorderSide(color: border)),
        ),
        child: Material(
          type: MaterialType.transparency,
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 40),
              child: Padding(
                padding: EdgeInsets.only(
                  left: leading == null ? AppSpacing.xl : AppSpacing.lg,
                  right: AppSpacing.xl,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (leading case final IconData glyph) ...[
                      Icon(
                        glyph,
                        size: 18,
                        fill: isSelected ? 1 : 0,
                        color: foreground,
                      ),
                      const Gap(AppSpacing.md),
                    ],
                    Text(
                      label,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: foreground,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
