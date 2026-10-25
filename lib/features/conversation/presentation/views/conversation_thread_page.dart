import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:mindflow/features/conversation/presentation/bloc/lesson_export_cubit.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/features/conversation/presentation/widgets/thread_composer.dart';
import 'package:mindflow/features/conversation/presentation/widgets/thread_message_list.dart';
import 'package:mindflow/features/study/presentation/quiz/views/quiz_page.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Continues a saved conversation; the model gets the whole thread as
/// context. Opened with a [lesson] instead, it starts that lesson first.
class ConversationThreadPage extends StatefulWidget {
  const ConversationThreadPage({
    required String this.conversationId,
    this.ask,
    super.key,
  }) : lesson = null;

  /// [lesson] is `null` when the route was restored without it.
  const ConversationThreadPage.lesson({required this.lesson, super.key})
    : conversationId = null,
      ask = null;

  static const String routeName = 'conversation';
  static const String lessonRouteName = 'lesson';

  /// Query parameter of [routeName] with a question to send on opening.
  static const String askParameter = 'ask';

  final String? conversationId;

  /// Sent as a reply once the thread is read.
  final String? ask;
  final LessonRequest? lesson;

  @override
  State<ConversationThreadPage> createState() => _ConversationThreadPageState();
}

class _ConversationThreadPageState extends State<ConversationThreadPage> {
  late final ConversationThreadCubit _cubit;
  late final LessonExportCubit _exportCubit = locator<LessonExportCubit>();
  final TextEditingController _controller = .new();

  @override
  void initState() {
    super.initState();
    _cubit = locator<ConversationThreadCubit>();
    if (widget.conversationId case final String id?) {
      _cubit.open(id, ask: widget.ask);
    } else if (widget.lesson case final LessonRequest lesson?) {
      unawaited(_cubit.startLesson(lesson));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    unawaited(_cubit.close());
    unawaited(_exportCubit.close());
    super.dispose();
  }

  void _send() {
    unawaited(_cubit.send());
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return MultiBlocListener(
      listeners: [
        BlocListener<ConversationThreadCubit, ConversationThreadState>(
          bloc: _cubit,
          listenWhen: (previous, current) =>
              previous.failure == null && current.failure != null,
          listener: (context, state) {
            // The cubit gave the message back; put it in the field to retry.
            _controller.text = state.draft;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.failure!.message(l10n))),
            );
          },
        ),
        BlocListener<LessonExportCubit, LessonExportStatus>(
          bloc: _exportCubit,
          listenWhen: (previous, current) => current == .failed,
          listener: (context, _) => ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.exportFailed))),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          title:
              BlocSelector<
                ConversationThreadCubit,
                ConversationThreadState,
                String?
              >(
                bloc: _cubit,
                selector: (state) => state.title,
                builder: (context, title) =>
                    Text(title ?? '', maxLines: 1, overflow: .ellipsis),
              ),
          actions: [
            BlocSelector<
              ConversationThreadCubit,
              ConversationThreadState,
              String?
            >(
              bloc: _cubit,
              // Only between replies: a quiz covers the whole thread.
              selector: (state) =>
                  state.isSending ? null : state.thread?.conversation.id,
              // Labelled, not just an icon: quizzing is the next step after
              // a lesson, so it should be easy to find.
              builder: (context, conversationId) => Padding(
                padding: const .only(left: AppSpacing.sm),
                child: AppButton.tonal(
                  onPressed: conversationId == null
                      ? null
                      : () => unawaited(
                          context.pushNamed<void>(
                            QuizPage.routeName,
                            pathParameters: {'id': conversationId},
                          ),
                        ),
                  icon: AppIcons.quiz,
                  label: l10n.quizAction,
                ),
              ),
            ),
            BlocSelector<
              ConversationThreadCubit,
              ConversationThreadState,
              ConversationThread?
            >(
              bloc: _cubit,
              // Between replies, so the PDF has whole exchanges.
              selector: (state) => state.isSending ? null : state.thread,
              builder: (context, thread) =>
                  BlocBuilder<LessonExportCubit, LessonExportStatus>(
                    bloc: _exportCubit,
                    builder: (context, status) => IconButton(
                      tooltip: l10n.exportAction,
                      onPressed: thread == null || status == .exporting
                          ? null
                          : () => unawaited(
                              _exportCubit.export(
                                thread,
                                locale: Localizations.localeOf(context),
                              ),
                            ),
                      icon: status == .exporting
                          ? const SizedBox.square(
                              dimension: AppSpacing.xxl,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(AppIcons.iosShare),
                    ),
                  ),
            ),
            const Gap(AppSpacing.sm),
          ],
        ),
        body: ContentWidth(
          maxWidth: AppLayout.readingWidth,
          builder: (context, insets) => Column(
            children: [
              Expanded(
                child:
                    BlocBuilder<
                      ConversationThreadCubit,
                      ConversationThreadState
                    >(
                      bloc: _cubit,
                      buildWhen: (previous, current) =>
                          previous.isLoaded != current.isLoaded ||
                          previous.thread != current.thread ||
                          previous.pending != current.pending ||
                          previous.sendingAttachment !=
                              current.sendingAttachment ||
                          previous.sent != current.sent ||
                          previous.partialAnswer != current.partialAnswer ||
                          previous.isWritingNotes != current.isWritingNotes ||
                          previous.lessonFailed != current.lessonFailed,
                      builder: (context, state) {
                        if (state.lessonFailed) {
                          return _LessonFailed(
                            failure: state.failure ?? .unknown,
                            onRetry: () =>
                                unawaited(_cubit.startLesson(state.lesson!)),
                          );
                        }
                        // A restored lesson route lost its lesson: there's
                        // nothing to open.
                        final bool isMissing =
                            widget.conversationId == null &&
                            widget.lesson == null;
                        // Not read yet: the database answers within
                        // milliseconds, so a spinner would only flash.
                        if (!state.isLoaded && !isMissing) {
                          return const SizedBox.shrink();
                        }
                        if (state.thread == null && !state.isSending) {
                          return Center(
                            child: Text(
                              l10n.threadNotFound,
                              style: context.textTheme.bodyLarge,
                            ),
                          );
                        }
                        return ThreadMessageList(
                          insets: insets,
                          conversation: state.thread?.conversation,
                          practiceLanguage: state.practiceLanguage,
                          messages: state.thread?.messages ?? const [],
                          pending: state.pending,
                          pendingAttachment: state.sendingAttachment,
                          attachments: state.sent,
                          partialAnswer: state.partialAnswer,
                          isWritingNotes: state.isWritingNotes,
                          onFollowUp: (question) =>
                              unawaited(_cubit.askFollowUp(question)),
                        );
                      },
                    ),
              ),
              BlocSelector<
                ConversationThreadCubit,
                ConversationThreadState,
                ({bool canSend, bool isSending, Attachment? attachment})
              >(
                bloc: _cubit,
                selector: (state) => (
                  canSend: state.canSend,
                  isSending: state.isSending,
                  attachment: state.attachment,
                ),
                builder: (context, composer) => ThreadComposer(
                  insets: insets,
                  controller: _controller,
                  canSend: composer.canSend,
                  canAttach: !composer.isSending,
                  attachment: composer.attachment,
                  onChanged: _cubit.draftChanged,
                  onAttachmentChanged: _cubit.attachmentChanged,
                  onSend: _send,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonFailed extends StatelessWidget {
  const _LessonFailed({required this.failure, required this.onRetry});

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
              label: l10n.lessonRetry,
            ),
          ],
        ),
      ),
    );
  }
}
