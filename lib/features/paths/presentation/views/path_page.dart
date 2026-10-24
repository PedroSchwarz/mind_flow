import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/widgets/confirm_dialog.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/paths/presentation/bloc/path_cubit.dart';
import 'package:mindflow/features/paths/presentation/widgets/path_step_tile.dart';
import 'package:mindflow/features/paths/presentation/widgets/practice_language_picker.dart';
import 'package:mindflow/features/study/presentation/quiz/views/quiz_page.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// A learning path: its steps in order, each started as a lesson and passed
/// with its quiz.
class PathPage extends StatefulWidget {
  const PathPage({required String this.pathId, super.key}) : request = null;

  /// Plans a new path for [request] first. Without one (the route was
  /// restored, losing it) there's nothing to show.
  const PathPage.create({required this.request, super.key}) : pathId = null;

  static const String routeName = 'path';
  static const String createRouteName = 'new-path';

  final String? pathId;
  final PathRequest? request;

  @override
  State<PathPage> createState() => _PathPageState();
}

class _PathPageState extends State<PathPage> {
  late final PathCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<PathCubit>();
    switch ((widget.pathId, widget.request)) {
      case (final String id, _):
        _cubit.open(id);
      case (null, final PathRequest request):
        unawaited(_cubit.create(request));
      case (null, null):
        break;
    }
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _startLesson(int index) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.lessonRouteName,
        extra: _cubit.lessonFor(index),
      ),
    );
  }

  void _openLesson(String conversationId) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.routeName,
        pathParameters: {'id': conversationId},
      ),
    );
  }

  void _takeQuiz(String conversationId) {
    unawaited(
      context.pushNamed<void>(
        QuizPage.routeName,
        pathParameters: {'id': conversationId},
      ),
    );
  }

  Future<void> _changePracticeLanguage() async {
    final PracticeLanguageChoice? choice = await showPracticeLanguagePicker(
      context,
      selected: _cubit.state.path?.practiceLanguage,
    );
    if (choice != null) await _cubit.setPracticeLanguage(choice.language);
  }

  Future<void> _delete() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.pathDeleteTitle,
      message: l10n.pathDeleteMessage,
      action: l10n.pathDeleteAction,
    );
    if (confirmed) await _cubit.delete();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<PathCubit, PathState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          !previous.isDeleted && current.isDeleted,
      listener: (context, state) => context.pop(),
      child: BlocBuilder<PathCubit, PathState>(
        bloc: _cubit,
        builder: (context, state) {
          final LearningPath? path = state.path;

          return Scaffold(
            appBar: AppBar(
              title: Text(path?.title ?? widget.request?.goal ?? ''),
              actions: [
                if (path != null)
                  IconButton(
                    tooltip: l10n.pathDelete,
                    icon: const Icon(AppIcons.delete),
                    onPressed: () => unawaited(_delete()),
                  ),
              ],
            ),
            body: ContentWidth(
              maxWidth: AppLayout.readingWidth,
              builder: (context, insets) => switch (state) {
                PathState(isCreating: true) => _Planning(insets: insets),
                PathState(failure: final QuestionFailure failure?) => _Message(
                  icon: AppIcons.cloudOff,
                  message: failure.message(l10n),
                  action: l10n.pathRetry,
                  onAction: () => unawaited(_cubit.retry()),
                ),
                PathState(path: final LearningPath path?) => _PathView(
                  insets: insets,
                  path: path,
                  onStart: _startLesson,
                  onOpenLesson: _openLesson,
                  onTakeQuiz: _takeQuiz,
                  onChangePracticeLanguage: () =>
                      unawaited(_changePracticeLanguage()),
                ),
                // Deleted elsewhere, or a restored route that lost its request.
                _ when state.isLoaded || widget.pathId == null => _Message(
                  icon: AppIcons.route,
                  message: l10n.pathNotFound,
                ),
                _ => const SizedBox.shrink(),
              },
            ),
          );
        },
      ),
    );
  }
}

class _PathView extends StatelessWidget {
  const _PathView({
    required this.insets,
    required this.path,
    required this.onStart,
    required this.onOpenLesson,
    required this.onTakeQuiz,
    required this.onChangePracticeLanguage,
  });

  /// Added to the sides, to center the path on wide windows.
  final EdgeInsets insets;
  final LearningPath path;
  final ValueChanged<int> onStart;
  final ValueChanged<String> onOpenLesson;
  final ValueChanged<String> onTakeQuiz;
  final VoidCallback onChangePracticeLanguage;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return ListView(
      padding:
          const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xxxxl,
          ) +
          insets,
      children: [
        AppCard(
          padding: const .all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              // The title is in the app bar: the card says where it leads.
              if (path.summary.isNotEmpty) ...[
                Text(
                  path.summary,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const Gap(AppSpacing.xl),
              ],
              if (path.practiceLanguage
                  case final PracticeLanguage language) ...[
                Align(
                  alignment: .centerLeft,
                  child: AccentChip(
                    label: l10n.speakingPracticeChip(language.nativeName),
                    icon: AppIcons.recordVoiceOver,
                    isSelected: false,
                    onTap: onChangePracticeLanguage,
                  ),
                ),
                const Gap(AppSpacing.xl),
              ],
              _Progress(path: path),
            ],
          ),
        ),
        const Gap(AppSpacing.xxl),
        for (final (int index, PathStep step) in path.steps.indexed)
          PathStepTile(
            number: index + 1,
            step: step,
            status: path.statusOf(index),
            isLast: index == path.steps.length - 1,
            passScore: PathRepository.passScore,
            onStart: () => onStart(index),
            onOpenLesson: onOpenLesson,
            onTakeQuiz: onTakeQuiz,
          ),
        if (path.isComplete) ...[
          const Gap(AppSpacing.xl),
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.statusSuccessBg,
              borderRadius: const .all(.circular(AppSpacing.xl)),
            ),
            child: Padding(
              padding: const .all(AppSpacing.xl),
              child: Row(
                children: [
                  Icon(
                    AppIcons.emojiEvents,
                    fill: 1,
                    color: context.colors.statusSuccess,
                  ),
                  const Gap(AppSpacing.lg),
                  Expanded(
                    child: Text(
                      l10n.pathCompleteMessage,
                      style: context.textTheme.titleSmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.path});

  final LearningPath path;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        ClipRRect(
          borderRadius: const .all(.circular(AppSpacing.sm)),
          // Slides to the new value as steps are passed.
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: path.passedCount / path.steps.length),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) =>
                LinearProgressIndicator(value: value, minHeight: AppSpacing.md),
          ),
        ),
        const Gap(AppSpacing.md),
        Text(
          path.isComplete
              ? context.l10n.pathComplete
              : context.l10n.pathStepsPassed(
                  path.passedCount,
                  path.steps.length,
                ),
          style: context.textTheme.labelLarge?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}

/// Stands in for the path while the model plans it.
class _Planning extends StatelessWidget {
  const _Planning({required this.insets});

  final EdgeInsets insets;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    // Opaque masks: the shimmer only paints where they are.
    Widget bar(double height, {double widthFactor = 1}) => FractionallySizedBox(
      widthFactor: widthFactor,
      child: SizedBox(
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.backgroundCard,
            borderRadius: const .all(.circular(AppSpacing.sm)),
          ),
        ),
      ),
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl) + insets,
      children: [
        Row(
          children: [
            const SizedBox.square(
              dimension: AppSpacing.xl,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const Gap(AppSpacing.lg),
            Text(
              context.l10n.pathPlanning,
              style: context.textTheme.titleMedium,
            ),
          ],
        ),
        const Gap(AppSpacing.xxl),
        // The shimmer repaints every frame; keep that inside the skeleton.
        RepaintBoundary(
          child: ExcludeSemantics(
            child: Shimmer.fromColors(
              baseColor: colors.borderSubtle,
              highlightColor: colors.borderDefault,
              child: Column(
                children: [
                  for (var i = 0; i < 4; i++)
                    Padding(
                      padding: const .only(bottom: AppSpacing.xl),
                      child: Row(
                        crossAxisAlignment: .start,
                        children: [
                          SizedBox.square(
                            dimension: AppSpacing.xxxxl,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: colors.backgroundCard,
                                shape: .circle,
                              ),
                            ),
                          ),
                          const Gap(AppSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: .start,
                              children: [
                                bar(AppSpacing.xl),
                                const Gap(AppSpacing.md),
                                bar(AppSpacing.lg, widthFactor: 0.7),
                                const Gap(AppSpacing.md),
                                bar(AppSpacing.lg, widthFactor: 0.5),
                              ],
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
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    required this.icon,
    required this.message,
    this.action,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: EmptyState(
          icon: icon,
          title: message,
          action: switch ((action, onAction)) {
            (final String label?, final VoidCallback retry?) => AppButton.tonal(
              onPressed: retry,
              icon: AppIcons.refresh,
              label: label,
            ),
            _ => null,
          },
        ),
      ),
    );
  }
}
