import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Offers a path to speak a language: lessons that read phrases aloud and
/// check the learner's pronunciation.
class LanguagePathCard extends StatelessWidget {
  const LanguagePathCard({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return AppCard(
      onTap: onTap,
      child: Row(
        children: [
          const IconTile(icon: AppIcons.recordVoiceOver),
          const Gap(AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.learnLanguageTitle,
                  style: context.textTheme.titleSmall,
                ),
                const Gap(AppSpacing.xs),
                Text(
                  l10n.learnLanguageMessage,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Gap(AppSpacing.md),
          Icon(AppIcons.chevronRight, color: context.colors.textSecondary),
        ],
      ),
    );
  }
}
