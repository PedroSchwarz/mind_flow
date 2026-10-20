import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/design_system/components/icon_tile.dart';

/// A centered icon, title and message, pointing to the next [action]: what
/// shows where content will be.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.icon,
    required this.title,
    this.message,
    this.action,
    this.secondaryAction,
    this.compact = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? message;

  /// Usually an `AppButton`.
  final Widget? action;
  final Widget? secondaryAction;

  /// Smaller, for an empty section inside a page.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(compact ? AppSpacing.xl : AppSpacing.xxxl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconTile(icon: icon, size: compact ? 48 : 72),
          Gap(compact ? AppSpacing.lg : AppSpacing.xxl),
          Text(
            title,
            textAlign: TextAlign.center,
            style: compact
                ? context.textTheme.titleMedium
                : context.textTheme.titleLarge,
          ),
          if (message case final String message when message.isNotEmpty) ...[
            const Gap(AppSpacing.md),
            ConstrainedBox(
              // A comfortable line length on wide screens.
              constraints: const BoxConstraints(maxWidth: 360),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          ],
          if (action case final Widget action) ...[
            Gap(compact ? AppSpacing.xl : AppSpacing.xxxl),
            action,
          ],
          if (secondaryAction case final Widget secondaryAction) ...[
            const Gap(AppSpacing.md),
            secondaryAction,
          ],
        ],
      ),
    );
  }
}
