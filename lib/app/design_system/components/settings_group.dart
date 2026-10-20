import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/design_system/components/app_card.dart';
import 'package:mindflow/app/design_system/components/icon_tile.dart';

/// Rows of settings in one card, divided by hairlines that start after the
/// icons, so they read as a single list.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.children, this.title, super.key});

  /// Usually [SettingsRow]s.
  final List<Widget> children;

  /// Above the card, quieter.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final Widget card = AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Column(
        children: [
          for (final (int index, Widget row) in children.indexed) ...[
            if (index > 0) const Divider(indent: 72, endIndent: AppSpacing.xl),
            row,
          ],
        ],
      ),
    );

    final String? title = this.title;
    if (title == null) return card;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xs,
            AppSpacing.none,
            AppSpacing.xs,
            AppSpacing.md,
          ),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ),
        card,
      ],
    );
  }
}

/// One setting: an icon tile, a title and a line of detail, and what's at
/// the end (a chevron when it opens a page, a switch, a spinner…).
///
/// A [destructive] row is red, tile included, so deleting never looks like
/// any other setting.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
    this.enabled = true,
    this.showChevron = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  /// Replaces the chevron.
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;
  final bool enabled;

  /// Shows that the row opens another page.
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final Color? accent = destructive ? colors.statusError : null;
    final String? subtitle = this.subtitle;

    return ListTile(
      enabled: enabled,
      onTap: onTap,
      shape: const RoundedRectangleBorder(),
      leading: IconTile(
        icon: icon,
        background: destructive ? colors.statusErrorBg : null,
        foreground: accent,
      ),
      title: Text(
        title,
        style: context.textTheme.titleSmall?.copyWith(color: accent),
      ),
      subtitle: subtitle == null
          ? null
          : Text(
              subtitle,
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
      trailing:
          trailing ??
          (showChevron
              ? Icon(AppIcons.chevronRight, color: colors.textSecondary)
              : null),
    );
  }
}
