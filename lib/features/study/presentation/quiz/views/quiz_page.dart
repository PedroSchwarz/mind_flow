import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/features/conversation/presentation/widgets/speakable_phrase.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/reminders/presentation/widgets/reminder_offer.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/study/presentation/quiz/bloc/quiz_cubit.dart';
import 'package:mindflow/features/study/presentation/quiz/widgets/quiz_option_tile.dart';
import 'package:mindflow/features/study/presentation/quiz/widgets/quiz_spoken_answer.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// A multiple-choice quiz on one conversation, one question at a time, with
/// the right answer and why after each pick. In a lesson practicing a
/// language, a question or two is answered by saying the phrase aloud.
class QuizPage extends StatefulWidget {
  const QuizPage({required this.conversationId, super.key});

  static const String routeName = 'quiz';

  final String conversationId;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late final QuizCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<QuizCubit>();
    unawaited(_cubit.start(widget.conversationId));
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.quizTitle)),
      // One question at a time reads best as a column, not a wide sheet.
      body: CenteredContent(
        maxWidth: AppLayout.readingWidth,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            // Outside the scroll view and the per-question fade, so it stays
            // put while the questions change under it.
            BlocSelector<
              QuizCubit,
              QuizState,
              ({int index, int total, bool isRevealed})?
            >(
              bloc: _cubit,
              selector: (state) => switch (state) {
                QuizAnswering(
                  :final int index,
                  :final Quiz quiz,
                  :final bool isRevealed,
                ) =>
                  (
                    index: index,
                    total: quiz.questions.length,
                    isRevealed: isRevealed,
                  ),
                _ => null,
              },
              builder: (context, progress) => progress == null
                  ? const SizedBox.shrink()
                  : _QuizProgress(
                      index: progress.index,
                      total: progress.total,
                      isRevealed: progress.isRevealed,
                    ),
            ),
            Expanded(
              child: BlocBuilder<QuizCubit, QuizState>(
                bloc: _cubit,
                builder: (context, state) {
                  // Fades between loading, questions and results.
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: switch (state) {
                      QuizLoading() => const _QuizSkeleton(),
                      QuizFailure(:final QuestionFailure failure) =>
                        _QuizFailed(
                          failure: failure,
                          onRetry: () => unawaited(_cubit.retry()),
                        ),
                      final QuizAnswering answering => _QuestionView(
                        // A new key per question, so each one fades in.
                        key: ValueKey(answering.index),
                        state: answering,
                        onSelect: _cubit.select,
                        onSpoken: _cubit.answerSpoken,
                        onCantSpeak: _cubit.cantSpeak,
                        onNext: () => unawaited(_cubit.next()),
                      ),
                      final QuizFinished finished => _Results(
                        state: finished,
                        onDone: context.pop,
                        onRetake: () => unawaited(_cubit.retry()),
                        // Missed questions are due right away: go review them.
                        onReview: () => context.goNamed(ReviewPage.routeName),
                      ),
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The progress bar and "Question x of y", pinned above the question.
class _QuizProgress extends StatelessWidget {
  const _QuizProgress({
    required this.index,
    required this.total,
    required this.isRevealed,
  });

  final int index;
  final int total;
  final bool isRevealed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.xl,
        AppSpacing.md,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          ClipRRect(
            borderRadius: const .all(.circular(AppSpacing.sm)),
            // Slides to the new value instead of jumping.
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: (index + (isRevealed ? 1 : 0)) / total),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: AppSpacing.md,
              ),
            ),
          ),
          const Gap(AppSpacing.lg),
          Text(
            context.l10n.quizProgress(index + 1, total),
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionView extends StatelessWidget {
  const _QuestionView({
    required this.state,
    required this.onSelect,
    required this.onSpoken,
    required this.onCantSpeak,
    required this.onNext,
    super.key,
  });

  final QuizAnswering state;
  final ValueChanged<int> onSelect;
  final ValueChanged<PronunciationRating> onSpoken;
  final VoidCallback onCantSpeak;

  /// A light tap for a right answer, a heavier one for a wrong one: felt
  /// together with the colors.
  void _select(int index, int correctIndex) {
    unawaited(
      index == correctIndex
          ? HapticFeedback.lightImpact()
          : HapticFeedback.heavyImpact(),
    );
    onSelect(index);
  }

  void _spoken(PronunciationRating rating) {
    unawaited(
      rating == .tryAgain
          ? HapticFeedback.heavyImpact()
          : HapticFeedback.lightImpact(),
    );
    onSpoken(rating);
  }

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final QuizQuestion question = state.question;
    final int? selected = state.selected;
    final PracticeLanguage? language = state.quiz.practiceLanguage;
    final bool isSpoken = question.isSpoken && language != null;

    // With a keyboard: A to D (or 1 to 4) answer, Enter goes on.
    return CallbackShortcuts(
      bindings: {
        if (selected == null && !isSpoken)
          for (final (int index, _) in question.options.indexed.take(4)) ...{
            SingleActivator(_letterKeys[index]): () =>
                _select(index, question.correctIndex),
            SingleActivator(_digitKeys[index]): () =>
                _select(index, question.correctIndex),
          },
        if (state.isRevealed)
          const SingleActivator(LogicalKeyboardKey.enter): onNext,
      },
      child: Focus(
        autofocus: true,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Expanded(
              child: ListView(
                // No top padding: the pinned progress header above has it.
                padding: const .fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.none,
                  AppSpacing.xl,
                  AppSpacing.xl,
                ),
                children: [
                  Text(question.question, style: context.textTheme.titleLarge),
                  if (isSpoken) ...[
                    const Gap(AppSpacing.md),
                    Text(
                      l10n.quizSayIt,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                    const Gap(AppSpacing.xxl),
                    QuizSpokenAnswer(
                      phrase: question.correctAnswer,
                      language: language,
                      isAnswered: selected != null,
                      onRated: _spoken,
                      onCantSpeak: onCantSpeak,
                    ),
                  ] else
                    const Gap(AppSpacing.xxl),
                  for (final (int index, String option)
                      in isSpoken
                          ? const <(int, String)>[]
                          : question.options.indexed) ...[
                    QuizOptionTile(
                      index: index,
                      text: option,
                      status: switch (selected) {
                        null => .open,
                        _ when index == question.correctIndex => .correct,
                        _ when index == selected => .wrong,
                        _ => .dimmed,
                      },
                      onTap: () => _select(index, question.correctIndex),
                    ),
                    const Gap(AppSpacing.md),
                  ],
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    alignment: .topCenter,
                    child: selected == null
                        ? const SizedBox(width: .infinity)
                        : Padding(
                            padding: const .only(top: AppSpacing.md),
                            child: _Feedback(
                              isCorrect: selected == question.correctIndex,
                              // A spoken answer shows the phrase, to hear and
                              // practice again.
                              explanation: isSpoken
                                  ? '[${question.correctAnswer}](speak:)\n\n'
                                        '${question.explanation}'
                                  : question.explanation,
                              language: language,
                            ),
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
                child: AppButton(
                  onPressed: state.isRevealed ? onNext : null,
                  icon: state.isLast ? AppIcons.taskAlt : AppIcons.arrowForward,
                  label: state.isLast ? l10n.quizFinish : l10n.quizNext,
                  expand: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const List<LogicalKeyboardKey> _letterKeys = [
    LogicalKeyboardKey.keyA,
    LogicalKeyboardKey.keyB,
    LogicalKeyboardKey.keyC,
    LogicalKeyboardKey.keyD,
  ];
  static const List<LogicalKeyboardKey> _digitKeys = [
    LogicalKeyboardKey.digit1,
    LogicalKeyboardKey.digit2,
    LogicalKeyboardKey.digit3,
    LogicalKeyboardKey.digit4,
  ];
}

class _Feedback extends StatelessWidget {
  const _Feedback({
    required this.isCorrect,
    required this.explanation,
    this.language,
  });

  final bool isCorrect;

  /// Markdown; phrases marked to be spoken open practice in [language].
  final String explanation;
  final PracticeLanguage? language;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final Color accent = isCorrect ? colors.statusSuccess : colors.statusError;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isCorrect ? colors.statusSuccessBg : colors.statusErrorBg,
        borderRadius: const .all(.circular(AppSpacing.lg)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? AppIcons.checkCircle : AppIcons.lightbulb,
                  fill: 1,
                  color: accent,
                ),
                const Gap(AppSpacing.md),
                Text(
                  isCorrect
                      ? context.l10n.quizCorrect
                      : context.l10n.quizIncorrect,
                  style: context.textTheme.titleSmall?.copyWith(color: accent),
                ),
              ],
            ),
            const Gap(AppSpacing.md),
            SpeakableMarkdown(
              data: explanation,
              language: language,
              styleSheet: MarkdownStyleSheet.fromTheme(
                Theme.of(context),
              ).copyWith(p: context.textTheme.bodyLarge),
            ),
          ],
        ),
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results({
    required this.state,
    required this.onDone,
    required this.onRetake,
    required this.onReview,
  });

  final QuizFinished state;
  final VoidCallback onDone;
  final VoidCallback onRetake;

  /// Opens Review, where the missed questions wait as cards.
  final VoidCallback onReview;

  static const double _scoreSize = 160;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final int correct = state.correctCount;
    final int total = state.quiz.questions.length;
    final double ratio = correct / total;
    final int missed = total - correct;

    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const .all(AppSpacing.xxxl),
          child: Column(
            mainAxisSize: .min,
            children: [
              // Fills up to the score.
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: ratio),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => SizedBox.square(
                  dimension: _scoreSize,
                  child: Stack(
                    fit: .expand,
                    children: [
                      CircularProgressIndicator(
                        value: value,
                        strokeWidth: AppSpacing.lg,
                        strokeCap: .round,
                        color: ratio >= 0.8
                            ? context.colors.statusSuccess
                            : context.colors.interactivePrimary,
                        backgroundColor: context.colors.backgroundMuted,
                      ),
                      Center(child: child),
                    ],
                  ),
                ),
                child: Text(
                  '$correct/$total',
                  style: context.textTheme.displaySmall,
                ),
              ),
              const Gap(AppSpacing.xxxl),
              Text(
                l10n.quizScore(correct, total),
                style: context.textTheme.titleLarge,
              ),
              const Gap(AppSpacing.md),
              Text(
                switch (ratio) {
                  >= 0.8 => l10n.quizResultGreat,
                  >= 0.5 => l10n.quizResultGood,
                  _ => l10n.quizResultLow,
                },
                textAlign: .center,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const Gap(AppSpacing.xl),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: context.colors.interactiveSecondary,
                  shape: const StadiumBorder(),
                ),
                child: Padding(
                  padding: const .symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        AppIcons.style,
                        size: 18,
                        color: context.colors.onInteractiveSecondary,
                      ),
                      const Gap(AppSpacing.md),
                      Flexible(
                        child: Text(
                          l10n.quizCardsAdded(total),
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.onInteractiveSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Reminders make the most sense now that cards are waiting.
              const ReminderOffer(),
              // Arrives once the result is stored.
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                child: switch (state.pathOutcome) {
                  final PathStepOutcome outcome => Padding(
                    padding: const .only(top: AppSpacing.xl),
                    child: _PathOutcome(outcome: outcome),
                  ),
                  null => const SizedBox(width: .infinity),
                },
              ),
              const Gap(AppSpacing.xxxl),
              // With misses, reviewing them is the next step; otherwise done.
              if (missed > 0) ...[
                AppButton(
                  onPressed: onReview,
                  icon: AppIcons.style,
                  label: l10n.quizReviewMissed(missed),
                  expand: true,
                ),
                const Gap(AppSpacing.md),
                AppButton.outlined(
                  onPressed: onDone,
                  label: l10n.quizDone,
                  expand: true,
                ),
              ] else
                AppButton(
                  onPressed: onDone,
                  label: l10n.quizDone,
                  expand: true,
                ),
              const Gap(AppSpacing.sm),
              AppButton.text(
                onPressed: onRetake,
                icon: AppIcons.refresh,
                label: l10n.quizRetake,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizSkeleton extends StatelessWidget {
  const _QuizSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget bar(double height, {double width = .infinity}) => SizedBox(
      height: height,
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          // Opaque mask: the shimmer only paints where this is.
          color: context.colors.backgroundCard,
          borderRadius: const .all(.circular(AppSpacing.lg)),
        ),
      ),
    );

    return ListView(
      padding: const .all(AppSpacing.xl),
      children: [
        Text(
          context.l10n.quizLoading,
          style: context.textTheme.labelLarge?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const Gap(AppSpacing.xl),
        // The shimmer repaints every frame; keep that inside the skeleton.
        RepaintBoundary(
          child: ExcludeSemantics(
            child: Shimmer.fromColors(
              baseColor: context.colors.borderSubtle,
              highlightColor: context.colors.borderDefault,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  bar(AppSpacing.xxxl),
                  const Gap(AppSpacing.md),
                  bar(AppSpacing.xxxl, width: 200),
                  const Gap(AppSpacing.xxxl),
                  for (int i = 0; i < 4; i++) ...[
                    bar(56),
                    const Gap(AppSpacing.md),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuizFailed extends StatelessWidget {
  const _QuizFailed({required this.failure, required this.onRetry});

  final QuestionFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Center(
      child: Padding(
        padding: const .all(AppSpacing.xxxl),
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              failure.message(l10n),
              textAlign: .center,
              style: context.textTheme.bodyLarge,
            ),
            const Gap(AppSpacing.xl),
            AppButton.tonal(
              onPressed: onRetry,
              icon: AppIcons.refresh,
              label: l10n.quizRetry,
            ),
          ],
        ),
      ),
    );
  }
}

/// What the quiz did for the learning path its lesson belongs to.
class _PathOutcome extends StatelessWidget {
  const _PathOutcome({required this.outcome});

  final PathStepOutcome outcome;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;
    // Passing is good news in the success tone; not passing yet is a quiet
    // card with a flag, never an error.
    final (
      IconData icon,
      String message,
      Color background,
      Color accent,
    ) = switch (outcome) {
      (isPathComplete: true, passed: _, nextStep: _) => (
        AppIcons.emojiEvents,
        l10n.quizPathComplete,
        colors.statusSuccessBg,
        colors.statusSuccess,
      ),
      (passed: true, nextStep: final String next, isPathComplete: _) => (
        AppIcons.lockOpen,
        l10n.quizPathStepPassed(next),
        colors.statusSuccessBg,
        colors.statusSuccess,
      ),
      (passed: true, nextStep: null, isPathComplete: _) => (
        AppIcons.checkCircle,
        l10n.quizPathStepPassedAlone,
        colors.statusSuccessBg,
        colors.statusSuccess,
      ),
      (passed: false, nextStep: _, isPathComplete: _) => (
        AppIcons.flag,
        l10n.quizPathNotPassed((PathRepository.passScore * 100).round()),
        colors.backgroundCard,
        colors.textSecondary,
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: const .all(.circular(AppSpacing.lg)),
        border: .all(color: colors.borderSubtle),
      ),
      child: Padding(
        padding: const .all(AppSpacing.lg),
        child: Row(
          children: [
            Icon(icon, fill: 1, color: accent),
            const Gap(AppSpacing.md),
            Expanded(child: Text(message, style: context.textTheme.bodyMedium)),
          ],
        ),
      ),
    );
  }
}
