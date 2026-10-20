import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Asks the user to confirm [action] in a dialog with a cancel button.
///
/// Returns `true` only when they confirmed: dismissing the dialog by tapping
/// outside counts as cancel.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String action,
}) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => context.pop(false),
          child: Text(context.l10n.cancel),
        ),
        // Every confirmation here is destructive: the action says so.
        TextButton(
          onPressed: () => context.pop(true),
          style: TextButton.styleFrom(
            foregroundColor: context.colors.statusError,
          ),
          child: Text(action),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
