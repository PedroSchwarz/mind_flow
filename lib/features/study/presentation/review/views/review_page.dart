import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/learn/presentation/views/learn_page.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/presentation/review/bloc/review_cubit.dart';
import 'package:mindflow/features/study/presentation/review/widgets/flashcard.dart';
import 'package:mindflow/features/study/presentation/review/widgets/grade_buttons.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Spaced repetition: the cards due now, one at a time. Quizzes add them.
class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  static const String routeName = 'review';

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  late final ReviewCubit _cubit;

  /// Cards come due while the app is in the background.
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ReviewCubit>()..load();
    _lifecycle = AppLifecycleListener(onResume: _cubit.refresh);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return ContentWidth(
      maxWidth: AppLayout.readingWidth,
      builder: (context, insets) => Scaffold(
        appBar: AppBar(
          toolbarHeight: 64,
          // Lines up with the card.
          titleSpacing: AppSpacing.xl + insets.left,
          title: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Text(l10n.reviewTitle),
              BlocSelector<ReviewCubit, ReviewState, int?>(
                bloc: _cubit,
                selector: (state) =>
                    state.cards == null ? null : state.dueCards.length,
                builder: (context, dueCount) => Text(
                  dueCount == null ? '' : l10n.reviewDueCount(dueCount),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<ReviewCubit, ReviewState>(
          bloc: _cubit,
          builder: (context, state) {
            final List<ReviewCard>? cards = state.cards;
            final ReviewCard? current = state.current;
            // Not read yet: the database answers within milliseconds, so a
            // spinner would only flash.
            if (cards == null) return const SizedBox.shrink();
            if (cards.isEmpty) {
              return _Message(
                icon: AppIcons.style,
                title: l10n.reviewEmptyTitle,
                message: l10n.reviewEmptyMessage,
                action: AppButton(
                  onPressed: () => context.goNamed(LearnPage.routeName),
                  icon: AppIcons.school,
                  label: l10n.homeQuickLearn,
                ),
              );
            }
            if (current == null) {
              final DateTime? nextDueAt = state.nextDueAt;
              final locale = Localizations.localeOf(context).toString();
              return _Message(
                icon: AppIcons.taskAlt,
                title: l10n.reviewDoneTitle,
                action: AppButton.tonal(
                  onPressed: () => context.goNamed(LearnPage.routeName),
                  icon: AppIcons.school,
                  label: l10n.reviewLearnSomethingNew,
                ),
                message: [
                  if (state.reviewedCount > 0)
                    l10n.reviewSessionCount(state.reviewedCount),
                  if (nextDueAt != null)
                    l10n.reviewNextDue(
                      DateFormat.MMMEd(
                        locale,
                      ).add_jm().format(nextDueAt.toLocal()),
                    ),
                ].join('\n'),
              );
            }
            return _Session(
              insets: insets,
              card: current,
              remaining: state.dueCards.length,
              reviewed: state.reviewedCount,
              state: state,
              onReveal: _cubit.reveal,
              onGrade: (grade) => unawaited(_cubit.grade(grade)),
            );
          },
        ),
      ),
    );
  }
}

class _Session extends StatelessWidget {
  const _Session({
    required this.insets,
    required this.card,
    required this.remaining,
    required this.reviewed,
    required this.state,
    required this.onReveal,
    required this.onGrade,
  });

  /// Added to the sides, to center the session on wide windows.
  final EdgeInsets insets;
  final ReviewCard card;
  final int remaining;

  /// Cards graded in this session, for the progress bar.
  final int reviewed;
  final ReviewState state;
  final VoidCallback onReveal;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    // With a keyboard: space shows the answer, 1 to 4 grade it.
    return CallbackShortcuts(
      bindings: {
        if (!state.isRevealed) ...{
          const SingleActivator(LogicalKeyboardKey.space): onReveal,
          const SingleActivator(LogicalKeyboardKey.enter): onReveal,
        } else
          for (final (int i, ReviewGrade grade) in ReviewGrade.values.indexed)
            SingleActivator(_gradeKeys[i]): () => onGrade(grade),
      },
      child: Focus(
        autofocus: true,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.xl) + insets,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const .all(.circular(AppSpacing.sm)),
                          // Slides to the new value instead of jumping.
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(
                              end: reviewed / (reviewed + remaining),
                            ),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, _) =>
                                LinearProgressIndicator(
                                  value: value,
                                  minHeight: AppSpacing.md,
                                ),
                          ),
                        ),
                      ),
                      const Gap(AppSpacing.lg),
                      Text(
                        l10n.reviewRemaining(remaining),
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const Gap(AppSpacing.xl),
                  // A new key per card, so the next one slides in.
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween(
                          begin: const Offset(0.08, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    ),
                    child: Flashcard(
                      key: ValueKey(card.id),
                      card: card,
                      isRevealed: state.isRevealed,
                      // The whole card reveals the answer: a bigger target.
                      onReveal: state.isRevealed ? null : onReveal,
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding:
                    const EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      AppSpacing.md,
                      AppSpacing.xl,
                      AppSpacing.xl,
                    ) +
                    insets,
                child: state.isRevealed
                    ? GradeButtons(
                        schedule: card.schedule,
                        now: state.now,
                        onGrade: onGrade,
                      )
                    : AppButton(
                        onPressed: onReveal,
                        icon: AppIcons.touchApp,
                        label: l10n.reviewShowAnswer,
                        expand: true,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const List<LogicalKeyboardKey> _gradeKeys = [
    LogicalKeyboardKey.digit1,
    LogicalKeyboardKey.digit2,
    LogicalKeyboardKey.digit3,
    LogicalKeyboardKey.digit4,
  ];
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: EmptyState(
          icon: icon,
          title: title,
          message: message,
          action: action,
        ),
      ),
    );
  }
}
