import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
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

    return Scaffold(
      appBar: AppBar(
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
              icon: Icons.style_outlined,
              title: l10n.reviewEmptyTitle,
              message: l10n.reviewEmptyMessage,
            );
          }
          if (current == null) {
            final DateTime? nextDueAt = state.nextDueAt;
            final locale = Localizations.localeOf(context).toString();
            return _Message(
              icon: Icons.task_alt,
              title: l10n.reviewDoneTitle,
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
            card: current,
            remaining: state.dueCards.length,
            state: state,
            onReveal: _cubit.reveal,
            onGrade: (grade) => unawaited(_cubit.grade(grade)),
          );
        },
      ),
    );
  }
}

class _Session extends StatelessWidget {
  const _Session({
    required this.card,
    required this.remaining,
    required this.state,
    required this.onReveal,
    required this.onGrade,
  });

  final ReviewCard card;
  final int remaining;
  final ReviewState state;
  final VoidCallback onReveal;
  final ValueChanged<ReviewGrade> onGrade;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const .all(AppSpacing.xl),
            children: [
              Text(
                l10n.reviewRemaining(remaining),
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const Gap(AppSpacing.md),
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
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const .fromLTRB(
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.xl,
              AppSpacing.xl,
            ),
            child: state.isRevealed
                ? GradeButtons(
                    schedule: card.schedule,
                    now: state.now,
                    onGrade: onGrade,
                  )
                : FilledButton(
                    onPressed: onReveal,
                    child: Text(l10n.reviewShowAnswer),
                  ),
          ),
        ),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const .all(AppSpacing.xxxl),
        child: Column(
          mainAxisSize: .min,
          children: [
            Icon(icon, size: 56, color: context.colors.textBrand),
            const Gap(AppSpacing.xl),
            Text(
              title,
              textAlign: .center,
              style: context.textTheme.titleLarge,
            ),
            if (message.isNotEmpty) ...[
              const Gap(AppSpacing.md),
              Text(
                message,
                textAlign: .center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
