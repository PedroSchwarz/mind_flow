import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Owns the text while the user types; [initialValue] is only read once, so
/// coming back to this step restores the name without fighting the cursor.
class UsernameForm extends StatefulWidget {
  const UsernameForm({
    required this.initialValue,
    required this.onChanged,
    required this.error,
    super.key,
  });

  final String initialValue;
  final ValueChanged<String> onChanged;
  final String? error;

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

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(l10n.onboardingUsernamePrompt),
        const Gap(AppSpacing.md),
        TextField(
          controller: _controller,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          decoration: .new(
            hint: Text(l10n.onboardingUsernameHint),
            errorText: widget.error,
          ),
          textCapitalization: .words,
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
