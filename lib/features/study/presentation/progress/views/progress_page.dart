import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/progress/widgets/streak_goal_card.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The streak and daily goal, what was asked, quizzed and memorized, and
/// the topics explored most.
class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  static const String routeName = 'progress';

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  late final ProgressCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ProgressCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  Future<void> _changeGoal() async {
    final DailyGoal? goal = await showDailyGoalPicker(
      context,
      selected: _cubit.state.goal,
    );
    if (goal != null) await _cubit.setGoal(goal);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final double safeAreaBottom = MediaQuery.viewPaddingOf(context).bottom;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.progressTitle)),
      body: ContentWidth(
        maxWidth: AppLayout.readingWidth,
        builder: (context, insets) => BlocBuilder<ProgressCubit, ProgressState>(
          bloc: _cubit,
          builder: (context, state) {
            // Not read yet: the database answers within milliseconds, so a
            // spinner would only flash.
            final StudyProgress? progress = state.progress;
            if (progress == null) return const SizedBox.shrink();
            final double? accuracy = progress.quizAccuracy;

            return ListView(
              padding: const EdgeInsets.all(AppSpacing.xl) + insets,
              children: [
                StreakGoalCard(
                  state: state,
                  onChangeGoal: () => unawaited(_changeGoal()),
                ),
                const Gap(AppSpacing.xl),
                _StatGrid(
                  stats: [
                    (
                      icon: AppIcons.chatBubble,
                      value: '${progress.questionCount}',
                      label: l10n.progressQuestions,
                    ),
                    (
                      icon: AppIcons.school,
                      value: '${progress.lessonCount}',
                      label: l10n.progressLessons,
                    ),
                    (
                      icon: AppIcons.quiz,
                      value: '${progress.quizCount}',
                      label: l10n.progressQuizzes,
                    ),
                    (
                      icon: AppIcons.trackChanges,
                      value: accuracy == null
                          ? '–'
                          : '${(accuracy * 100).round()}%',
                      label: l10n.progressAccuracy,
                    ),
                    (
                      icon: AppIcons.workspacePremium,
                      value: l10n.progressMasteredOf(
                        progress.masteredCardCount,
                        progress.cardCount,
                      ),
                      label: l10n.progressCardsMastered,
                    ),
                    (
                      icon: AppIcons.style,
                      value: '${progress.dueCardCount}',
                      label: l10n.progressCardsDue,
                    ),
                  ],
                ),
                const Gap(AppSpacing.xxxl),
                SectionHeader(
                  title: l10n.progressByTopic,
                  padding: EdgeInsets.zero,
                ),
                const Gap(AppSpacing.sm),
                if (progress.conversationsByInterest.isEmpty)
                  Text(
                    l10n.progressNoTopics,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  )
                else
                  for (final (:interest, :count)
                      in progress.conversationsByInterest)
                    _TopicBar(
                      interest: interest,
                      count: count,
                      // Most first: the first bar is full.
                      share:
                          count / progress.conversationsByInterest.first.count,
                    ),
                Gap(safeAreaBottom),
              ],
            );
          },
        ),
      ),
    );
  }
}

typedef _Stat = ({IconData icon, String value, String label});

/// Two tiles per row, each row as tall as its tallest tile.
class _StatGrid extends StatelessWidget {
  const _StatGrid({required this.stats});

  final List<_Stat> stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < stats.length; i += 2) ...[
          if (i > 0) const Gap(AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(child: _StatTile(stat: stats[i])),
                const Gap(AppSpacing.md),
                Expanded(
                  child: i + 1 < stats.length
                      ? _StatTile(stat: stats[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.stat});

  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          IconTile(icon: stat.icon, size: 36),
          const Gap(AppSpacing.lg),
          Text(stat.value, style: context.textTheme.headlineSmall),
          const Gap(AppSpacing.xs),
          Text(
            stat.label,
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TopicBar extends StatelessWidget {
  const _TopicBar({
    required this.interest,
    required this.count,
    required this.share,
  });

  final UserInterest interest;
  final int count;

  /// Of the longest bar, from 0 to 1.
  final double share;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Icon(interest.icon(context), size: AppSpacing.xl),
              const Gap(AppSpacing.md),
              Expanded(
                child: Text(
                  interest.label(context),
                  style: context.textTheme.labelLarge,
                ),
              ),
              Text(
                '$count',
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          const Gap(AppSpacing.sm),
          ClipRRect(
            borderRadius: const .all(.circular(AppSpacing.sm)),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: share),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: AppSpacing.md,
                color: interest.color(context),
                backgroundColor: interest.unselectedColor(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
