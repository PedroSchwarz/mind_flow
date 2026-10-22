import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mindflow/features/speaking/presentation/widgets/practice_feedback.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Answers a spoken quiz question: the learner says [phrase] once, without
/// hearing it first, and [onRated] gets how it went. A check that fails
/// (no network, say) isn't an attempt: they can record again.
class QuizSpokenAnswer extends StatefulWidget {
  const QuizSpokenAnswer({
    required this.phrase,
    required this.language,
    required this.isAnswered,
    required this.onRated,
    required this.onCantSpeak,
    super.key,
  });

  final String phrase;
  final PracticeLanguage language;

  /// The answer is revealed: only the rating stays.
  final bool isAnswered;
  final ValueChanged<PronunciationRating> onRated;

  /// Answers by picking an option instead.
  final VoidCallback onCantSpeak;

  @override
  State<QuizSpokenAnswer> createState() => _QuizSpokenAnswerState();
}

class _QuizSpokenAnswerState extends State<QuizSpokenAnswer> {
  PhrasePracticeCubit? _cubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _cubit ??= locator<PhrasePracticeCubit>(
      param1: (
        phrase: widget.phrase,
        language: widget.language,
        // Tips in the app's language: the one the learner reads best.
        explainIn: Localizations.localeOf(context).toLanguageTag(),
      ),
    );
  }

  @override
  void dispose() {
    unawaited(_cubit?.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocConsumer<PhrasePracticeCubit, PhrasePracticeState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          previous.step != .rated && current.step == .rated,
      listener: (context, state) => widget.onRated(state.feedback!.rating),
      builder: (context, state) {
        final bool isBusy = state.step == .recording || state.step == .checking;
        final Widget? status = switch (state) {
          PhrasePracticeState(step: .recording) => PracticeNote(
            icon: AppIcons.mic,
            color: context.colors.statusError,
            text: l10n.practiceRecording,
          ),
          PhrasePracticeState(step: .checking) => PracticeNote(
            icon: AppIcons.autoAwesome,
            color: context.colors.textBrand,
            text: l10n.practiceChecking,
          ),
          PhrasePracticeState(
            feedback: final PronunciationFeedback feedback?,
          ) =>
            PronunciationFeedbackCard(feedback: feedback),
          PhrasePracticeState(isMicrophoneDenied: true) => PracticeNote(
            icon: AppIcons.info,
            color: context.colors.statusWarning,
            text: l10n.practiceMicrophoneDenied,
          ),
          PhrasePracticeState(failure: final QuestionFailure failure?) =>
            PracticeNote(
              icon: AppIcons.cloudOff,
              color: context.colors.statusError,
              text: failure.message(l10n),
            ),
          _ => null,
        };

        return Column(
          crossAxisAlignment: .stretch,
          children: [
            if (!widget.isAnswered) ...[
              AppButton(
                label: state.step == .recording
                    ? l10n.practiceStop
                    : l10n.practiceRecord,
                icon: state.step == .recording ? AppIcons.stop : AppIcons.mic,
                expand: true,
                isLoading: state.step == .checking,
                onPressed: () => unawaited(_cubit?.toggleRecording()),
              ),
              const Gap(AppSpacing.sm),
              AppButton.text(
                label: l10n.quizCantSpeak,
                onPressed: isBusy ? null : widget.onCantSpeak,
              ),
            ],
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              alignment: .topCenter,
              child: switch (status) {
                final Widget status => Padding(
                  padding: const .only(top: AppSpacing.md),
                  child: status,
                ),
                null => const SizedBox(width: .infinity),
              },
            ),
          ],
        );
      },
    );
  }
}
