import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/l10n/l10n.dart';

/// A line of status under the practice buttons, read out when it appears.
class PracticeNote extends StatelessWidget {
  const PracticeNote({
    required this.icon,
    required this.color,
    required this.text,
    super.key,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Icon(icon, size: 20, color: color),
          const Gap(AppSpacing.md),
          Expanded(child: Text(text, style: context.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

/// How an attempt at a phrase went: the rating, what was heard and what to
/// fix.
class PronunciationFeedbackCard extends StatelessWidget {
  const PronunciationFeedbackCard({required this.feedback, super.key});

  final PronunciationFeedback feedback;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    final (
      IconData icon,
      Color color,
      Color background,
      String title,
    ) = switch (feedback.rating) {
      .good => (
        AppIcons.checkCircle,
        colors.statusSuccess,
        colors.statusSuccessBg,
        l10n.practiceRatingGood,
      ),
      .close => (
        AppIcons.trendingUp,
        colors.statusWarning,
        colors.statusWarningBg,
        l10n.practiceRatingClose,
      ),
      .tryAgain => (
        AppIcons.refresh,
        colors.statusError,
        colors.statusErrorBg,
        l10n.practiceRatingTryAgain,
      ),
    };

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: const .all(.circular(AppSpacing.xl)),
        ),
        child: Padding(
          padding: const .all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  Icon(icon, fill: 1, color: color),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(title, style: context.textTheme.titleMedium),
                  ),
                ],
              ),
              const Gap(AppSpacing.md),
              Text(
                feedback.heard.isEmpty
                    ? l10n.practiceHeardNothing
                    : l10n.practiceHeard(feedback.heard),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              for (final String tip in feedback.tips) ...[
                const Gap(AppSpacing.md),
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    Text('•', style: context.textTheme.bodyMedium),
                    const Gap(AppSpacing.md),
                    Expanded(
                      child: Text(tip, style: context.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
