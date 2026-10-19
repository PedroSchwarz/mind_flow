import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/presentation/extensions/learning_level_label.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Why a level is suggested, from the learner's own quiz results. Offers to
/// switch to it when another level is [selected].
class LevelSuggestion extends StatelessWidget {
  const LevelSuggestion({
    required this.recommendation,
    required this.selected,
    required this.onUse,
    super.key,
  });

  final LevelRecommendation recommendation;
  final LearningLevel selected;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final LevelRecommendation(
      :LearningLevel level,
      :LearningLevel basedOn,
      :int quizCount,
    ) = recommendation;
    final int percent = (recommendation.accuracy * 100).round();
    final String message = switch (recommendation.change) {
      .stepUp => l10n.levelSuggestionStepUp(
        percent,
        quizCount,
        basedOn.label(l10n),
        level.label(l10n),
      ),
      .stepDown => l10n.levelSuggestionStepDown(
        percent,
        quizCount,
        basedOn.label(l10n),
        level.label(l10n),
      ),
      .keep => l10n.levelSuggestionKeep(percent, quizCount, level.label(l10n)),
      .reviewFirst => l10n.levelSuggestionReviewFirst(
        percent,
        level.label(l10n),
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundMuted,
        borderRadius: const .all(.circular(AppSpacing.lg)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            Icon(
              Icons.auto_awesome_outlined,
              size: AppSpacing.xxl,
              color: context.colors.textBrand,
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    l10n.levelSuggestionTitle,
                    style: context.textTheme.labelLarge,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    message,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  if (selected != level) ...[
                    const Gap(AppSpacing.sm),
                    TextButton(
                      onPressed: onUse,
                      style: TextButton.styleFrom(
                        padding: const .symmetric(horizontal: AppSpacing.md),
                        visualDensity: .compact,
                      ),
                      child: Text(l10n.levelSuggestionUse(level.label(l10n))),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
