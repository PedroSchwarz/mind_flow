import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The page's full-width save action. Disabled when [onPressed] is `null`;
/// a spinner while [isSaving].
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
    return AppButton(
      onPressed: onPressed,
      isLoading: isSaving,
      icon: AppIcons.check,
      label: context.l10n.profileSave,
      expand: true,
    );
  }
}
