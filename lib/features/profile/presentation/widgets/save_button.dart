import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Disabled when [onPressed] is `null`; a spinner while [isSaving].
class SaveButton extends StatelessWidget {
  const SaveButton({
    required this.onPressed,
    required this.isSaving,
    super.key,
  });

  final VoidCallback? onPressed;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: isSaving
          ? CircularProgressIndicator(
              color: context.colors.onInteractivePrimary,
            )
          : Text(context.l10n.profileSave),
    );
  }
}
