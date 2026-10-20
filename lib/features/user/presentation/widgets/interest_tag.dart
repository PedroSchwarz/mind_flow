import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/design_system.dart';

/// A small pill naming an interest, tinted with its accent.
class InterestTag extends StatelessWidget {
  const InterestTag({required this.label, this.color, super.key});

  final String label;

  /// The interest's translucent accent; `null` for a neutral tag.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: color ?? context.colors.backgroundMuted,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
