import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/l10n/l10n.dart';

/// One step of a learning path on its timeline: a marker joined to the next
/// step, what it teaches, and what can be done with it now.
class PathStepTile extends StatelessWidget {
  const PathStepTile({
    required this.number,
    required this.step,
    required this.status,
    required this.isLast,
    required this.passScore,
    required this.onStart,
    required this.onOpenLesson,
    required this.onTakeQuiz,
    super.key,
  });

  /// From 1.
  final int number;
  final PathStep step;
  final PathStepStatus status;

  /// No line down to a next step.
  final bool isLast;

  /// Share of the quiz to get right to pass, from 0 to 1.
  final double passScore;
  final VoidCallback onStart;
  final ValueChanged<String> onOpenLesson;
  final ValueChanged<String> onTakeQuiz;

  static const double _markerSize = AppSpacing.xxxxl;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final isLocked = status == .locked;

    return Semantics(
      label: context.l10n.pathStepLabel(number),
      container: true,
      // Stretches the line down the whole tile.
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: .stretch,
          children: [
            Column(
              children: [
                _Marker(number: number, status: status, size: _markerSize),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const .symmetric(vertical: AppSpacing.sm),
                      color: status == .passed
                          ? colors.interactivePrimary
                          : colors.borderDefault,
                    ),
                  ),
              ],
            ),
            const Gap(AppSpacing.lg),
            Expanded(
              child: Padding(
                padding: .only(bottom: isLast ? 0 : AppSpacing.xxxl),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    // Lines up with the middle of the marker.
                    const Gap(AppSpacing.sm),
                    Text(
                      step.title,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: isLocked ? colors.textTertiary : null,
                      ),
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      step.objective,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: isLocked
                            ? colors.textTertiary
                            : colors.textSecondary,
                      ),
                    ),
                    const Gap(AppSpacing.md),
                    _Actions(
                      step: step,
                      status: status,
                      passScore: passScore,
                      onStart: onStart,
                      onOpenLesson: onOpenLesson,
                      onTakeQuiz: onTakeQuiz,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Marker extends StatelessWidget {
  const _Marker({
    required this.number,
    required this.status,
    required this.size,
  });

  final int number;
  final PathStepStatus status;
  final double size;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final (Color fill, Color? border, Widget child) = switch (status) {
      .passed => (
        colors.interactivePrimary,
        null,
        Icon(
          Icons.check,
          size: AppSpacing.xl,
          color: colors.onInteractivePrimary,
        ),
      ),
      .available => (
        colors.backgroundCard,
        colors.textBrand,
        Text(
          '$number',
          style: context.textTheme.labelLarge?.copyWith(
            color: colors.textBrand,
          ),
        ),
      ),
      .locked => (
        colors.backgroundMuted,
        null,
        Icon(
          Icons.lock_outline,
          size: AppSpacing.xl,
          color: colors.textTertiary,
        ),
      ),
    };

    return Container(
      width: size,
      height: size,
      alignment: .center,
      decoration: BoxDecoration(
        color: fill,
        shape: .circle,
        border: border == null ? null : Border.all(color: border, width: 2),
      ),
      child: child,
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.step,
    required this.status,
    required this.passScore,
    required this.onStart,
    required this.onOpenLesson,
    required this.onTakeQuiz,
  });

  final PathStep step;
  final PathStepStatus status;
  final double passScore;
  final VoidCallback onStart;
  final ValueChanged<String> onOpenLesson;
  final ValueChanged<String> onTakeQuiz;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final int passPercent = (passScore * 100).round();
    final TextStyle? note = context.textTheme.labelMedium?.copyWith(
      color: context.colors.textSecondary,
    );

    return switch ((status, step.conversationId)) {
      (.locked, _) => Text(l10n.pathLocked, style: note),

      (.passed, final String? lesson) => Row(
        children: [
          Expanded(
            child: Text(
              l10n.pathPassedWith(((step.bestScore ?? 1) * 100).round()),
              style: note?.copyWith(color: context.colors.textBrand),
            ),
          ),
          if (lesson != null)
            TextButton(
              onPressed: () => onOpenLesson(lesson),
              child: Text(l10n.pathOpenLesson),
            ),
        ],
      ),

      (.available, null) => Column(
        crossAxisAlignment: .start,
        children: [
          FilledButton.icon(
            onPressed: onStart,
            icon: const Icon(Icons.school_outlined),
            label: Text(l10n.pathStartLesson),
          ),
          const Gap(AppSpacing.md),
          Text(l10n.pathPassHint(passPercent), style: note),
        ],
      ),

      (.available, final String lesson) => Column(
        crossAxisAlignment: .start,
        children: [
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              FilledButton.icon(
                onPressed: () => onTakeQuiz(lesson),
                icon: const Icon(Icons.quiz_outlined),
                label: Text(l10n.pathTakeQuiz),
              ),
              OutlinedButton(
                onPressed: () => onOpenLesson(lesson),
                child: Text(l10n.pathContinueLesson),
              ),
            ],
          ),
          const Gap(AppSpacing.md),
          Text(switch (step.bestScore) {
            final double best => l10n.pathBestScore(
              (best * 100).round(),
              passPercent,
            ),
            null => l10n.pathPassHint(passPercent),
          }, style: note),
        ],
      ),
    };
  }
}
