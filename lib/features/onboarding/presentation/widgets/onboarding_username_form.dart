import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnboardingUsernameForm extends StatefulWidget {
  const OnboardingUsernameForm({
    required this.initialValue,
    required this.onChanged,
    required this.error,
    super.key,
  });

  final String initialValue;
  final ValueChanged<String> onChanged;
  final String? error;

  @override
  State<OnboardingUsernameForm> createState() => _OnboardingUsernameFormState();
}

class _OnboardingUsernameFormState extends State<OnboardingUsernameForm> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = .new(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant OnboardingUsernameForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _controller.text = widget.initialValue;
    }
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
      mainAxisAlignment: .center,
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
            error: widget.error != null ? Text(widget.error!) : null,
          ),
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
