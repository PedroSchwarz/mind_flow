import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// The key takeaways of an answer and, with [onFollowUp], the questions to
/// ask next.
class StudyNotes extends StatelessWidget {
  const StudyNotes({
    required this.insights,
    this.onFollowUp,
    this.initiallyExpanded = true,
    super.key,
  });

  final AnswerInsights insights;

  /// Called with the tapped question. The questions are hidden without it.
  final ValueChanged<String>? onFollowUp;

  /// Whether the takeaways start open; collapsed, only their header shows.
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (insights.takeaways.isNotEmpty)
          _Takeaways(
            takeaways: insights.takeaways,
            initiallyExpanded: initiallyExpanded,
          ),
        if (onFollowUp case final ValueChanged<String> onFollowUp?
            when insights.followUps.isNotEmpty) ...[
          const Gap(AppSpacing.xl),
          Text(
            l10n.insightsKeepExploring,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const Gap(AppSpacing.md),
          for (final String question in insights.followUps) ...[
            _FollowUpButton(
              question: question,
              onPressed: () => onFollowUp(question),
            ),
            if (question != insights.followUps.last) const Gap(AppSpacing.md),
          ],
        ],
      ],
    );
  }
}

/// Shown where the study notes will appear while they're being written.
class StudyNotesPlaceholder extends StatelessWidget {
  const StudyNotesPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.textTertiary;

    return Row(
      children: [
        Icon(Icons.auto_awesome_outlined, size: AppSpacing.xl, color: color),
        const Gap(AppSpacing.md),
        // The shimmer repaints every frame; keep that inside this line.
        RepaintBoundary(
          child: Shimmer.fromColors(
            baseColor: color,
            highlightColor: context.colors.textPrimary,
            child: Text(
              context.l10n.insightsWriting,
              style: context.textTheme.labelMedium,
            ),
          ),
        ),
      ],
    );
  }
}

class _Takeaways extends StatefulWidget {
  const _Takeaways({required this.takeaways, required this.initiallyExpanded});

  final List<String> takeaways;
  final bool initiallyExpanded;

  @override
  State<_Takeaways> createState() => _TakeawaysState();
}

class _TakeawaysState extends State<_Takeaways> {
  late bool _expanded = widget.initiallyExpanded;

  static const BorderRadius _radius = .all(.circular(AppSpacing.lg));
  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final Color accent = context.colors.textBrand;

    return Material(
      color: context.colors.backgroundMuted,
      borderRadius: _radius,
      clipBehavior: .antiAlias,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const .all(AppSpacing.lg),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: AppSpacing.xxl,
                    color: accent,
                  ),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(
                      context.l10n.insightsTakeaways,
                      style: context.textTheme.labelLarge,
                    ),
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: _duration,
                    child: Icon(
                      Icons.expand_more,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: _duration,
            curve: Curves.easeOut,
            alignment: .topCenter,
            child: _expanded
                ? Padding(
                    padding: const .fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.none,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        for (final String takeaway in widget.takeaways)
                          Padding(
                            padding: const .only(top: AppSpacing.md),
                            child: Row(
                              crossAxisAlignment: .start,
                              children: [
                                Padding(
                                  // Centers the icon on the first line.
                                  padding: const .only(top: AppSpacing.xs),
                                  child: Icon(
                                    Icons.check_circle_outline,
                                    size: AppSpacing.xl,
                                    color: accent,
                                  ),
                                ),
                                const Gap(AppSpacing.md),
                                Expanded(
                                  child: Text(
                                    takeaway,
                                    style: context.textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  )
                : const SizedBox(width: .infinity),
          ),
        ],
      ),
    );
  }
}

class _FollowUpButton extends StatelessWidget {
  const _FollowUpButton({required this.question, required this.onPressed});

  final String question;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        alignment: .centerLeft,
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        textStyle: context.textTheme.bodyMedium,
      ),
      child: Row(
        children: [
          Expanded(child: Text(question)),
          const Gap(AppSpacing.md),
          const Icon(Icons.north_east, size: AppSpacing.xl),
        ],
      ),
    );
  }
}
