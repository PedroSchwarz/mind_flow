import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Again, Hard, Good and Easy, each with when the card would come back.
///
/// Tonal tiles, 64px tall: each pairs its status tint with a word and the
/// next interval, so the grade never rests on color.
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
              tone: switch (grade) {
                .again => (colors.statusErrorBg, colors.statusError),
                .hard => (colors.statusWarningBg, colors.statusWarning),
                .good => (colors.interactiveSecondary, colors.textBrand),
                .easy => (colors.statusSuccessBg, colors.statusSuccess),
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
    required this.tone,
    required this.onPressed,
  });

  final String label;

  /// When the card comes back with this grade.
  final String delay;

  /// The tile's fill, and its edge's hue; the label stays in primary text
  /// for contrast.
  final (Color background, Color accent) tone;
  final VoidCallback onPressed;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.lg),
  );

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final (Color background, Color accent) = tone;

    return Material(
      color: background,
      shape: RoundedRectangleBorder(
        borderRadius: _radius,
        side: BorderSide(color: accent.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.md,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const Gap(AppSpacing.xs),
                Text(
                  delay,
                  maxLines: 1,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
