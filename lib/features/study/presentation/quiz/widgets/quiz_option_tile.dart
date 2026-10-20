import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// How an option looks once the right answer is revealed.
enum QuizOptionStatus {
  /// Not revealed yet: it can be picked.
  open,
  correct,

  /// Picked, and wrong.
  wrong,

  /// Neither picked nor right.
  dimmed,
}

/// One answer of a quiz question, labelled A, B, C…
class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    required this.index,
    required this.text,
    required this.status,
    required this.onTap,
    super.key,
  });

  final int index;
  final String text;
  final QuizOptionStatus status;
  final VoidCallback onTap;

  static const BorderRadius _radius = .all(.circular(AppSpacing.lg));

  String? _resultLabel(BuildContext context) => switch (status) {
    .correct => context.l10n.quizOptionCorrect,
    .wrong => context.l10n.quizOptionYours,
    .open || .dimmed => null,
  };

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final (Color background, Color border) = switch (status) {
      .open || .dimmed => (colors.backgroundCard, colors.borderDefault),
      .correct => (colors.statusSuccessBg, colors.statusSuccess),
      .wrong => (colors.statusErrorBg, colors.statusError),
    };

    return AnimatedOpacity(
      opacity: status == .dimmed ? 0.55 : 1,
      duration: const Duration(milliseconds: 200),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: background,
          borderRadius: _radius,
          border: .all(color: border, width: status == .open ? 1 : 2),
        ),
        child: Material(
          type: .transparency,
          child: InkWell(
            borderRadius: _radius,
            onTap: status == .open ? onTap : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const .all(AppSpacing.lg),
                child: Row(
                  children: [
                    _Marker(index: index, status: status),
                    const Gap(AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(text, style: context.textTheme.bodyLarge),
                          // A word too, so the result never rests on color.
                          if (_resultLabel(context) case final String label)
                            Padding(
                              padding: const .only(top: AppSpacing.xs),
                              child: Text(
                                label,
                                style: context.textTheme.labelMedium?.copyWith(
                                  color: status == .correct
                                      ? colors.statusSuccess
                                      : colors.statusError,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Marker extends StatelessWidget {
  const _Marker({required this.index, required this.status});

  final int index;
  final QuizOptionStatus status;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return SizedBox.square(
      dimension: AppSpacing.xxxl + AppSpacing.sm,
      child: switch (status) {
        .correct => Icon(
          AppIcons.checkCircle,
          fill: 1,
          color: colors.statusSuccess,
        ),
        .wrong => Icon(AppIcons.cancel, fill: 1, color: colors.statusError),
        .open || .dimmed => DecoratedBox(
          decoration: BoxDecoration(
            shape: .circle,
            border: .all(color: colors.borderStrong),
          ),
          child: Center(
            child: Text(
              String.fromCharCode('A'.codeUnitAt(0) + index),
              style: context.textTheme.labelLarge?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        ),
      },
    );
  }
}
