import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Again, Hard, Good and Easy, each with when the card would come back.
class GradeButtons extends StatelessWidget {
  const GradeButtons({
    required this.schedule,
    required this.now,
    required this.onGrade,
    super.key,
  });

  /// The card's current schedule, to preview each grade's next one.
  final CardSchedule schedule;
  final DateTime now;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    return Row(
      children: [
        for (final ReviewGrade grade in ReviewGrade.values) ...[
          if (grade != ReviewGrade.values.first) const Gap(AppSpacing.md),
          Expanded(
            child: _GradeButton(
              label: switch (grade) {
                .again => l10n.reviewAgain,
                .hard => l10n.reviewHard,
                .good => l10n.reviewGood,
                .easy => l10n.reviewEasy,
              },
              delay: _delay(l10n, schedule.next(grade, now)),
              color: switch (grade) {
                .again => colors.statusError,
                .hard => colors.statusWarning,
                .good => colors.interactivePrimary,
                .easy => colors.statusSuccess,
              },
              onPressed: () => onGrade(grade),
            ),
          ),
        ],
      ],
    );
  }

  String _delay(AppLocalizations l10n, CardSchedule next) {
    if (next.intervalDays > 0) return l10n.reviewInDays(next.intervalDays);
    return l10n.reviewInMinutes(next.dueAt.difference(now).inMinutes);
  }
}

class _GradeButton extends StatelessWidget {
  const _GradeButton({
    required this.label,
    required this.delay,
    required this.color,
    required this.onPressed,
  });

  final String label;

  /// When the card comes back with this grade.
  final String delay;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
        padding: const .symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(label, maxLines: 1, overflow: .ellipsis),
          Text(
            delay,
            maxLines: 1,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
