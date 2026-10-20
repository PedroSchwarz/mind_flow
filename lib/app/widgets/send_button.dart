import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';

/// The action of a text field, at its end: fills in with the brand color
/// once there's something to send. Instead of a floating button that sits
/// greyed out over the content until then.
class SendButton extends StatelessWidget {
  const SendButton({
    required this.tooltip,
    required this.onPressed,
    this.icon = Icons.arrow_upward,
    super.key,
  });

  /// Says what sending does, for screen readers and long presses.
  final String tooltip;

  /// `null` disables the button.
  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onPressed = this.onPressed;
    final AppColorScheme colors = context.colors;
    return Padding(
      padding: const .all(AppSpacing.sm),
      child: IconButton.filled(
        tooltip: tooltip,
        onPressed: onPressed == null
            ? null
            : () {
                unawaited(HapticFeedback.lightImpact());
                onPressed();
              },
        style: IconButton.styleFrom(
          backgroundColor: colors.interactivePrimary,
          foregroundColor: colors.onInteractivePrimary,
          disabledBackgroundColor: colors.interactiveDisabled,
          disabledForegroundColor: colors.onInteractiveDisabled,
        ),
        icon: Icon(icon),
      ),
    );
  }
}
