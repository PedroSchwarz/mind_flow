import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The streak, today's goal as a ring, and the last 7 days with the ones
/// that reached it.
class StreakGoalCard extends StatelessWidget {
  const StreakGoalCard({
    required this.state,
    required this.onChangeGoal,
    this.today,
    super.key,
  });

  final ProgressState state;
  final VoidCallback onChangeGoal;

  /// Overrides today, for tests.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;
    final int streak = state.progress?.streakDays ?? 0;
    final int done = state.progress?.todayActions ?? 0;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.statusWarningBg,
        borderRadius: const .all(.circular(AppSpacing.xxl)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Row(
              children: [
                Icon(
                  AppIcons.localFireDepartment,
                  size: 48,
                  // Filled once there's a streak; secondary text when there
                  // isn't, so the icon keeps 3:1 on the amber card.
                  fill: streak > 0 ? 1 : 0,
                  color: streak > 0
                      ? colors.statusWarning
                      : colors.textSecondary,
                ),
                const Gap(AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        l10n.progressStreak(streak),
                        style: context.textTheme.titleLarge,
                      ),
                      const Gap(AppSpacing.xs),
                      Text(
                        done >= state.goal.actions
                            ? l10n.goalReachedToday
                            : l10n.goalRemaining(state.goal.actions - done),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(AppSpacing.md),
                GoalRing(
                  share: state.todayShare,
                  size: 56,
                  child: Text(
                    '$done/${state.goal.actions}',
                    style: context.textTheme.labelMedium,
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.xl),
            _Week(
              goalMet: state.weekGoalMet,
              actions: state.progress?.weekActions ?? const [],
              today: today ?? DateTime.now(),
            ),
            const Gap(AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.goalDescription(state.goal.actions),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ),
                AppButton.text(onPressed: onChangeGoal, label: l10n.goalChange),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Today's progress toward the goal, filling clockwise around [child].
class GoalRing extends StatelessWidget {
  const GoalRing({
    required this.share,
    required this.size,
    this.child,
    super.key,
  });

  /// From 0 to 1.
  final double share;
  final double size;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        fit: .expand,
        children: [
          // Slides to the new value as actions come in.
          TweenAnimationBuilder<double>(
            tween: Tween(end: share),
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => CircularProgressIndicator(
              value: value,
              strokeWidth: size / 10,
              strokeCap: .round,
              color: colors.statusWarning,
              backgroundColor: colors.statusWarning.withValues(alpha: 0.2),
            ),
          ),
          if (child case final Widget child) Center(child: child),
        ],
      ),
    );
  }
}

class _Week extends StatelessWidget {
  const _Week({
    required this.goalMet,
    required this.actions,
    required this.today,
  });

  /// Oldest first: the last is today.
  final List<bool> goalMet;
  final List<int> actions;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        for (var index = 0; index < goalMet.length; index++)
          _Day(
            day: DateTime(
              today.year,
              today.month,
              today.day - (goalMet.length - 1 - index),
            ),
            isToday: index == goalMet.length - 1,
            goalMet: goalMet[index],
            actions: actions[index],
          ),
      ],
    );
  }
}

/// A weekday letter over a dot: filled when the goal was met, outlined when
/// there was some learning.
class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.isToday,
    required this.goalMet,
    required this.actions,
  });

  final DateTime day;
  final bool isToday;
  final bool goalMet;
  final int actions;

  static const double _dot = 32;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final AppLocalizations l10n = context.l10n;
    final String locale = Localizations.localeOf(context).toLanguageTag();

    return Semantics(
      label: DateFormat.EEEE(locale).format(day),
      value: goalMet ? l10n.goalDayMet : l10n.goalDayActions(actions),
      excludeSemantics: true,
      child: Column(
        children: [
          Text(
            // The narrow form: one letter.
            DateFormat.EEEEE(locale).format(day),
            style: context.textTheme.labelMedium?.copyWith(
              color: isToday ? colors.textPrimary : colors.textSecondary,
              fontWeight: isToday ? FontWeight.bold : null,
            ),
          ),
          const Gap(AppSpacing.sm),
          Container(
            width: _dot,
            height: _dot,
            decoration: BoxDecoration(
              shape: .circle,
              color: goalMet ? colors.statusWarning : colors.backgroundCard,
              border: Border.all(
                color: actions > 0 || isToday
                    ? colors.statusWarning
                    : colors.borderSubtle,
                width: 2,
              ),
            ),
            child: goalMet
                ? Icon(
                    AppIcons.check,
                    size: AppSpacing.xl,
                    color: colors.backgroundCard,
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

/// Picks the daily goal in a bottom sheet; `null` when dismissed.
Future<DailyGoal?> showDailyGoalPicker(
  BuildContext context, {
  required DailyGoal selected,
}) {
  return showModalBottomSheet<DailyGoal>(
    context: context,
    showDragHandle: true,
    // As tall as its options, not capped at 9/16 of the screen: on a short
    // one (a phone on its side) they'd overflow. Scrolls past full height.
    isScrollControlled: true,
    builder: (context) {
      final AppLocalizations l10n = context.l10n;
      return SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const .fromLTRB(
              AppSpacing.xl,
              AppSpacing.none,
              AppSpacing.xl,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                PageHeading(
                  title: l10n.goalPickerTitle,
                  message: l10n.goalPickerMessage,
                ),
                const Gap(AppSpacing.xl),
                for (final DailyGoal goal in DailyGoal.values) ...[
                  if (goal != DailyGoal.values.first) const Gap(AppSpacing.md),
                  OptionCard(
                    icon: switch (goal) {
                      .casual => AppIcons.spa,
                      .regular => AppIcons.directionsWalk,
                      .serious => AppIcons.directionsRun,
                    },
                    title: switch (goal) {
                      .casual => l10n.goalCasual,
                      .regular => l10n.goalRegular,
                      .serious => l10n.goalSerious,
                    },
                    description: l10n.goalActionsPerDay(goal.actions),
                    isSelected: goal == selected,
                    onTap: () => Navigator.of(context).pop(goal),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}
