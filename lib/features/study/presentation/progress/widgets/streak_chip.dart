import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/progress/widgets/streak_goal_card.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The streak at a glance, with today's goal as a ring around the flame.
class StreakChip extends StatelessWidget {
  const StreakChip({required this.state, required this.onTap, super.key});

  final ProgressState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final AppLocalizations l10n = context.l10n;
    final int streak = state.progress?.streakDays ?? 0;
    final int done = state.progress?.todayActions ?? 0;

    return Semantics(
      button: true,
      label: l10n.progressStreak(streak),
      value: l10n.goalTodayOf(done, state.goal.actions),
      excludeSemantics: true,
      child: Material(
        color: colors.statusWarningBg,
        shape: const StadiumBorder(),
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const .fromLTRB(
              AppSpacing.xs,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                GoalRing(
                  share: state.todayShare,
                  size: AppSpacing.xxxxl,
                  child: Icon(
                    AppIcons.localFireDepartment,
                    size: AppSpacing.xl,
                    fill: streak > 0 ? 1 : 0,
                    color: streak > 0
                        ? colors.statusWarning
                        : colors.textSecondary,
                  ),
                ),
                const Gap(AppSpacing.sm),
                Text('$streak', style: context.textTheme.labelLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
