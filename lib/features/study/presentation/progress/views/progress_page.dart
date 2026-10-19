import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_icon.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The streak, what was asked, quizzed and memorized, and the topics
/// explored most.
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

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.progressTitle)),
      body: BlocBuilder<ProgressCubit, StudyProgress?>(
        bloc: _cubit,
        builder: (context, progress) {
          // Not read yet: the database answers within milliseconds, so a
          // spinner would only flash.
          if (progress == null) return const SizedBox.shrink();
          final double? accuracy = progress.quizAccuracy;

          return ListView(
            padding: const .all(AppSpacing.xl),
            children: [
              _StreakCard(days: progress.streakDays),
              const Gap(AppSpacing.xl),
              _StatGrid(
                stats: [
                  (
                    icon: Icons.chat_bubble_outline,
                    value: '${progress.questionCount}',
                    label: l10n.progressQuestions,
                  ),
                  (
                    icon: Icons.school_outlined,
                    value: '${progress.lessonCount}',
                    label: l10n.progressLessons,
                  ),
                  (
                    icon: Icons.quiz_outlined,
                    value: '${progress.quizCount}',
                    label: l10n.progressQuizzes,
                  ),
                  (
                    icon: Icons.track_changes,
                    value: accuracy == null
                        ? '–'
                        : '${(accuracy * 100).round()}%',
                    label: l10n.progressAccuracy,
                  ),
                  (
                    icon: Icons.workspace_premium_outlined,
                    value: l10n.progressMasteredOf(
                      progress.masteredCardCount,
                      progress.cardCount,
                    ),
                    label: l10n.progressCardsMastered,
                  ),
                  (
                    icon: Icons.style_outlined,
                    value: '${progress.dueCardCount}',
                    label: l10n.progressCardsDue,
                  ),
                ],
              ),
              const Gap(AppSpacing.xxxl),
              Text(l10n.progressByTopic, style: context.textTheme.titleMedium),
              const Gap(AppSpacing.lg),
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
                    share: count / progress.conversationsByInterest.first.count,
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.statusWarningBg,
        borderRadius: const .all(.circular(AppSpacing.xxl)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: Row(
          children: [
            Icon(
              Icons.local_fire_department,
              size: 48,
              color: days > 0 ? colors.statusWarning : colors.textTertiary,
            ),
            const Gap(AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    l10n.progressStreak(days),
                    style: context.textTheme.titleLarge,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    l10n.progressStreakMessage,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: const .all(.circular(AppSpacing.xl)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Icon(stat.icon, color: context.colors.textBrand),
            const Gap(AppSpacing.md),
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
              Icon(interest.icon, size: AppSpacing.xl),
              const Gap(AppSpacing.md),
              Expanded(
                child: Text(
                  interest.label(context.l10n),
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
                color: interest.color,
                backgroundColor: interest.unselectedColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
