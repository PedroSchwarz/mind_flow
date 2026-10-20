import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_starters.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Before the first conversation: a few questions from the learner's
/// interests, each asked with one tap, so an empty Home still has somewhere
/// to start.
class StarterQuestions extends StatelessWidget {
  const StarterQuestions({
    required this.interests,
    required this.onAsk,
    super.key,
  });

  final Set<UserInterest> interests;

  /// Called with the tapped question and the interest it's about.
  final void Function(String question, UserInterest interest) onAsk;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final List<StarterQuestion> starters = starterQuestionsFor(
      interests,
      TopicScope.of(context),
      l10n,
    );
    if (starters.isEmpty) return const SizedBox.shrink();

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconTile(icon: AppIcons.autoAwesome, filled: true),
              const Gap(AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.homeStarterTitle,
                      style: context.textTheme.titleMedium,
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      l10n.homeStarterMessage,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(AppSpacing.lg),
          for (final (int index, StarterQuestion starter)
              in starters.indexed) ...[
            if (index > 0) const Gap(AppSpacing.md),
            _StarterRow(
              starter: starter,
              onTap: () => onAsk(starter.question, starter.interest),
            ),
          ],
        ],
      ),
    );
  }
}

/// One question on its interest's tint, with the interest's icon.
class _StarterRow extends StatelessWidget {
  const _StarterRow({required this.starter, required this.onTap});

  final StarterQuestion starter;
  final VoidCallback onTap;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.lg),
  );

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Material(
      color: starter.interest.unselectedColor(context),
      borderRadius: _radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Icon(
                  starter.interest.icon(context),
                  size: 20,
                  color: colors.textPrimary,
                ),
                const Gap(AppSpacing.md),
                Expanded(
                  child: Text(
                    starter.question,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Gap(AppSpacing.md),
                Icon(AppIcons.send, size: 18, color: colors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
