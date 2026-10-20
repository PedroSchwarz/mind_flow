import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Owns the text while the user types; [initialValue] is only read once, so
/// coming back to this step restores the name without fighting the cursor.
class UsernameForm extends StatefulWidget {
  const UsernameForm({
    required this.initialValue,
    required this.onChanged,
    required this.error,
    this.onSubmitted,
    this.autofocus = false,
    super.key,
  });

  /// Long enough for a full name, short enough for the Home greeting.
  static const int maxLength = 30;

  final String initialValue;
  final ValueChanged<String> onChanged;
  final String? error;

  /// The keyboard's done key.
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;

  @override
  State<UsernameForm> createState() => _UsernameFormState();
}

class _UsernameFormState extends State<UsernameForm> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = .new(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return AppTextField(
      controller: _controller,
      label: l10n.onboardingUsernamePrompt,
      hint: l10n.onboardingUsernameHint,
      errorText: widget.error,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      autofocus: widget.autofocus,
      textCapitalization: TextCapitalization.words,
      textInputAction: TextInputAction.done,
      maxLength: UsernameForm.maxLength,
    );
  }
}
