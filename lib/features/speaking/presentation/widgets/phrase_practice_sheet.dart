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
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Practices [phrase] in a bottom sheet: it's read aloud as the sheet
/// opens, then the learner says it and hears how close it came.
Future<void> showPhrasePracticeSheet(
  BuildContext context, {
  required String phrase,
  required PracticeLanguage language,
}) {
  final PhrasePracticeRequest request = (
    phrase: phrase,
    language: language,
    // Tips in the app's language: the one the learner reads best.
    explainIn: Localizations.localeOf(context).toLanguageTag(),
  );
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => PhrasePracticeSheet(request: request),
  );
}

class PhrasePracticeSheet extends StatefulWidget {
  const PhrasePracticeSheet({required this.request, super.key});

  final PhrasePracticeRequest request;

  @override
  State<PhrasePracticeSheet> createState() => _PhrasePracticeSheetState();
}

class _PhrasePracticeSheetState extends State<PhrasePracticeSheet> {
  late final PhrasePracticeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<PhrasePracticeCubit>(param1: widget.request);
    unawaited(_cubit.listen());
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final PhrasePracticeRequest request = widget.request;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.85,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const .fromLTRB(
            AppSpacing.xl,
            AppSpacing.none,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: BlocBuilder<PhrasePracticeCubit, PhrasePracticeState>(
            bloc: _cubit,
            builder: (context, state) {
              final isRecording = state.step == .recording;

              return Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                children: [
                  Text(
                    request.language.nativeName,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const Gap(AppSpacing.sm),
                  Text(request.phrase, style: context.textTheme.headlineSmall),
                  const Gap(AppSpacing.md),
                  Text(
                    l10n.practiceHint,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  const Gap(AppSpacing.xl),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.tonal(
                          label: l10n.practiceListen,
                          icon: AppIcons.volumeUp,
                          expand: true,
                          onPressed: isRecording
                              ? null
                              : () => unawaited(_cubit.listen()),
                        ),
                      ),
                      const Gap(AppSpacing.md),
                      Expanded(
                        child: AppButton(
                          label: isRecording
                              ? l10n.practiceStop
                              : l10n.practiceRecord,
                          icon: isRecording ? AppIcons.stop : AppIcons.mic,
                          expand: true,
                          isLoading: state.step == .checking,
                          onPressed: () => unawaited(_cubit.toggleRecording()),
                        ),
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    alignment: .topCenter,
                    child: _Status(state: state, language: request.language),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Under the buttons: what's happening, what went wrong, or the rating.
class _Status extends StatelessWidget {
  const _Status({required this.state, required this.language});

  final PhrasePracticeState state;
  final PracticeLanguage language;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    final Widget? child = switch (state) {
      PhrasePracticeState(step: .recording) => _Note(
        icon: AppIcons.mic,
        color: context.colors.statusError,
        text: l10n.practiceRecording,
      ),
      PhrasePracticeState(step: .checking) => _Note(
        icon: AppIcons.autoAwesome,
        color: context.colors.textBrand,
        text: l10n.practiceChecking,
      ),
      PhrasePracticeState(isMicrophoneDenied: true) => _Note(
        icon: AppIcons.info,
        color: context.colors.statusWarning,
        text: l10n.practiceMicrophoneDenied,
      ),
      PhrasePracticeState(failure: final QuestionFailure failure?) => _Note(
        icon: AppIcons.cloudOff,
        color: context.colors.statusError,
        text: failure.message(l10n),
      ),
      PhrasePracticeState(feedback: final PronunciationFeedback feedback?) =>
        _FeedbackCard(feedback: feedback),
      PhrasePracticeState(isVoiceMissing: true) => _Note(
        icon: AppIcons.info,
        color: context.colors.statusWarning,
        text: l10n.speechVoiceMissing(language.nativeName),
      ),
      _ => null,
    };

    return switch (child) {
      final Widget child => Padding(
        padding: const .only(top: AppSpacing.xl),
        child: child,
      ),
      null => const SizedBox(width: .infinity),
    };
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Icon(icon, size: 20, color: color),
          const Gap(AppSpacing.md),
          Expanded(child: Text(text, style: context.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({required this.feedback});

  final PronunciationFeedback feedback;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    final (
      IconData icon,
      Color color,
      Color background,
      String title,
    ) = switch (feedback.rating) {
      .good => (
        AppIcons.checkCircle,
        colors.statusSuccess,
        colors.statusSuccessBg,
        l10n.practiceRatingGood,
      ),
      .close => (
        AppIcons.trendingUp,
        colors.statusWarning,
        colors.statusWarningBg,
        l10n.practiceRatingClose,
      ),
      .tryAgain => (
        AppIcons.refresh,
        colors.statusError,
        colors.statusErrorBg,
        l10n.practiceRatingTryAgain,
      ),
    };

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: const .all(.circular(AppSpacing.xl)),
        ),
        child: Padding(
          padding: const .all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              Row(
                children: [
                  Icon(icon, fill: 1, color: color),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(title, style: context.textTheme.titleMedium),
                  ),
                ],
              ),
              const Gap(AppSpacing.md),
              Text(
                feedback.heard.isEmpty
                    ? l10n.practiceHeardNothing
                    : l10n.practiceHeard(feedback.heard),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              for (final String tip in feedback.tips) ...[
                const Gap(AppSpacing.md),
                Row(
                  crossAxisAlignment: .start,
                  children: [
                    Text('•', style: context.textTheme.bodyMedium),
                    const Gap(AppSpacing.md),
                    Expanded(
                      child: Text(tip, style: context.textTheme.bodyMedium),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
