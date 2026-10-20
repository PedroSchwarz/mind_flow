import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';

enum AppButtonVariant {
  /// The one main action on a screen: filled with the brand color.
  primary,

  /// A secondary action next to a primary one: the quiet selection tone.
  tonal,

  /// An alternative that shouldn't compete with the primary action.
  outlined,

  /// The lightest action, for inline or tertiary choices.
  text,
}

/// The app's button: a verb naming the outcome ("Start lesson", "Quiz me"),
/// 48px tall with a 20px icon.
///
/// While [isLoading] it shows a spinner in place of the icon and ignores
/// taps, keeping its color so the layout doesn't flash disabled.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    super.key,
  }) : variant = AppButtonVariant.primary;

  const AppButton.tonal({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    super.key,
  }) : variant = AppButtonVariant.tonal;

  const AppButton.outlined({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    super.key,
  }) : variant = AppButtonVariant.outlined;

  const AppButton.text({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.expand = false,
    super.key,
  }) : variant = AppButtonVariant.text;

  final String label;

  /// `null` disables the button.
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  /// Fills the available width, for a screen's main action.
  final bool expand;
  final AppButtonVariant variant;

  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final bool enabled = onPressed != null;

    final Color foreground = switch (variant) {
      _ when !enabled => colors.onInteractiveDisabled,
      AppButtonVariant.primary => colors.onInteractivePrimary,
      AppButtonVariant.tonal => colors.onInteractiveSecondary,
      AppButtonVariant.outlined || AppButtonVariant.text => colors.textBrand,
    };

    final Widget? leading = isLoading
        ? SizedBox.square(
            dimension: _iconSize - 4,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: foreground,
            ),
          )
        : switch (icon) {
            final IconData icon => Icon(icon, size: _iconSize),
            null => null,
          };

    final Widget child = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );

    // The tonal fill isn't in the theme: the filled-button theme also
    // applies to FilledButton.tonal, so it's set here.
    final ButtonStyle? style = switch (variant) {
      AppButtonVariant.tonal => FilledButton.styleFrom(
        backgroundColor: colors.interactiveSecondary,
        foregroundColor: colors.onInteractiveSecondary,
        disabledBackgroundColor: colors.interactiveDisabled,
        disabledForegroundColor: colors.onInteractiveDisabled,
      ),
      _ => null,
    };

    final Widget button = switch (variant) {
      AppButtonVariant.primary || AppButtonVariant.tonal => switch (leading) {
        final Widget lead => FilledButton.icon(
          onPressed: onPressed,
          style: style,
          icon: lead,
          label: child,
        ),
        null => FilledButton(onPressed: onPressed, style: style, child: child),
      },
      AppButtonVariant.outlined => switch (leading) {
        final Widget lead => OutlinedButton.icon(
          onPressed: onPressed,
          icon: lead,
          label: child,
        ),
        null => OutlinedButton(onPressed: onPressed, child: child),
      },
      AppButtonVariant.text => switch (leading) {
        final Widget lead => TextButton.icon(
          onPressed: onPressed,
          icon: lead,
          label: child,
        ),
        null => TextButton(onPressed: onPressed, child: child),
      },
    };

    final Widget guarded = IgnorePointer(ignoring: isLoading, child: button);
    if (!expand) return guarded;
    return SizedBox(width: double.infinity, child: guarded);
  }
}
