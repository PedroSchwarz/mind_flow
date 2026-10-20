import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';

/// A text field with its label above, 52px tall, that shows focus with a
/// brand border and a soft halo.
class AppTextField extends StatefulWidget {
  const AppTextField({
    this.controller,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.onChanged,
    this.onSubmitted,
    this.minLines = 1,
    this.maxLines = 1,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.autofocus = false,
    this.suffix,
    this.maxLength,
    super.key,
  });

  final TextEditingController? controller;

  /// Shown above the field.
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final int minLines;
  final int maxLines;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final bool autofocus;

  /// Inside the field, at the end: e.g. a send button.
  final Widget? suffix;

  /// Caps the text and shows a "12/30" counter under the field.
  final int? maxLength;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_hasFocus == _focusNode.hasFocus) return;
    setState(() => _hasFocus = _focusNode.hasFocus);
  }

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    // The halo wraps the whole field, error line included, so an error
    // shows with its red border alone.
    final bool showHalo = _hasFocus && widget.errorText == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label case final String label) ...[
          Text(
            label,
            style: context.textTheme.labelLarge?.copyWith(
              color: colors.textSecondary,
            ),
          ),
          const Gap(AppSpacing.md),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(
              Radius.circular(AppSpacing.lg),
            ),
            boxShadow: [
              if (showHalo)
                BoxShadow(
                  color: colors.interactivePrimary.withValues(alpha: 0.16),
                  spreadRadius: AppSpacing.sm,
                ),
            ],
          ),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            onChanged: widget.onChanged,
            onSubmitted: widget.onSubmitted,
            onTapOutside: (_) => _focusNode.unfocus(),
            autofocus: widget.autofocus,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            textCapitalization: widget.textCapitalization,
            textInputAction: widget.textInputAction,
            maxLength: widget.maxLength,
            style: context.textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintMaxLines: 2,
              errorText: widget.errorText,
              helperText: widget.helperText,
              suffixIcon: widget.suffix,
            ),
          ),
        ),
      ],
    );
  }
}
