import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/gen/assets.gen.dart';
import 'package:mindflow/l10n/l10n.dart';

/// A button per sign-in method, styled the way Google and Apple ask for
/// theirs: the logos and colors are part of what the learner looks for.
class SignInButtons extends StatelessWidget {
  const SignInButtons({
    required this.methods,
    required this.onSignIn,
    this.signingInWith,
    this.isEnabled = true,
    super.key,
  });

  final List<SignInMethod> methods;
  final ValueChanged<SignInMethod> onSignIn;

  /// The method being signed in with: its button spins, and all of them
  /// wait.
  final SignInMethod? signingInWith;

  /// `false` while something else is going on, such as saving after a
  /// sign-in.
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final SignInMethod method in methods) ...[
          if (method != methods.first) const Gap(AppSpacing.lg),
          _SignInButton(
            method: method,
            isLoading: signingInWith == method,
            onPressed: isEnabled && signingInWith == null
                ? () => onSignIn(method)
                : null,
          ),
        ],
      ],
    );
  }
}

class _SignInButton extends StatelessWidget {
  const _SignInButton({
    required this.method,
    required this.isLoading,
    required this.onPressed,
  });

  final SignInMethod method;
  final bool isLoading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final isDark = Theme.of(context).brightness == .dark;

    // Google: white with a grey outline, or near-black in dark mode. Apple:
    // black, or white in dark mode.
    final (
      Color background,
      Color foreground,
      Color? border,
    ) = switch (method) {
      .google =>
        isDark
            ? (
                const Color(0xFF131314),
                const Color(0xFFE3E3E3),
                const Color(0xFF8E918F),
              )
            : (Colors.white, const Color(0xFF1F1F1F), const Color(0xFF747775)),
      .apple =>
        isDark
            ? (Colors.white, Colors.black, null)
            : (Colors.black, Colors.white, null),
    };

    final Widget logo = isLoading
        ? SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        : switch (method) {
            .google => Assets.brand.googleG.svg(width: 20, height: 20),
            // The Apple logo is a character in Apple's system font; this
            // button only shows on Apple's platforms.
            .apple => Text(
              '',
              style: TextStyle(
                fontFamily: '.AppleSystemUIFont',
                fontSize: 20,
                height: 1,
                color: foreground,
              ),
            ),
          };

    return SizedBox(
      width: double.infinity,
      child: IgnorePointer(
        ignoring: isLoading,
        child: FilledButton.icon(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: background,
            foregroundColor: foreground,
            disabledBackgroundColor: background.withValues(alpha: 0.6),
            disabledForegroundColor: foreground.withValues(alpha: 0.6),
            side: switch (border) {
              final Color border => BorderSide(color: border),
              null => null,
            },
          ),
          icon: logo,
          label: Text(
            switch (method) {
              .google => l10n.signInWithGoogle,
              .apple => l10n.signInWithApple,
            },
            maxLines: 1,
            overflow: .ellipsis,
          ),
        ),
      ),
    );
  }
}
