import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';

/// A form page's question and why it's asked: opens onboarding steps and
/// the pages that edit the same answers later.
class PageHeading extends StatelessWidget {
  const PageHeading({required this.title, this.message, super.key});

  final String title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final String? message = this.message;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.textTheme.headlineSmall),
        ),
        if (message != null) ...[
          const Gap(AppSpacing.md),
          Text(
            message,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}
