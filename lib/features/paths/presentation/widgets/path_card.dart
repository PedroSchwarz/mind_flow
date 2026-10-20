import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/l10n/l10n.dart';

/// A learning path at a glance: how far along it is and what comes next.
class PathCard extends StatelessWidget {
  const PathCard({required this.path, required this.onTap, super.key});

  final LearningPath path;
  final VoidCallback onTap;

  static const double width = 248;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;
    final int? current = path.currentIndex;

    return SizedBox(
      width: width,
      child: AppCard(
        onTap: onTap,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconTile(
                  icon: path.isComplete ? AppIcons.emojiEvents : AppIcons.route,
                  size: 36,
                  filled: path.isComplete,
                ),
                const Gap(AppSpacing.md),
                Expanded(
                  child: Text(
                    path.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              switch (current) {
                final int index => l10n.learnPathNext(path.steps[index].title),
                null => l10n.pathComplete,
              },
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodySmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
            const Gap(AppSpacing.md),
            ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(AppSpacing.xs),
              ),
              child: LinearProgressIndicator(
                value: path.passedCount / path.steps.length,
                minHeight: AppSpacing.sm,
              ),
            ),
            const Gap(AppSpacing.sm),
            Text(
              l10n.pathStepsPassed(path.passedCount, path.steps.length),
              style: context.textTheme.labelSmall?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
