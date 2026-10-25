import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';

part 'conversation_thread_cubit.freezed.dart';
part 'conversation_thread_state.dart';

/// One conversation thread: follows it in the database and sends replies
/// with the whole thread as context. It can also start the thread, as a new
/// lesson, on its own or as a step of a learning path.
class ConversationThreadCubit extends Cubit<ConversationThreadState> {
  ConversationThreadCubit({
    required ConversationRepository conversationRepository,
    required PathRepository pathRepository,
  }) : _conversationRepository = conversationRepository,
       _pathRepository = pathRepository,
       super(
         const ConversationThreadState(
           isLoaded: false,
           thread: null,
           draft: '',
         ),
       );

  final ConversationRepository _conversationRepository;
  final PathRepository _pathRepository;
  StreamSubscription<ConversationThread?>? _threadSubscription;
  String? _conversationId;

  /// Follows conversation [conversationId]. With [ask], sends it as a reply
  /// once the thread is read.
  void open(String conversationId, {String? ask}) {
    if (_threadSubscription != null) return;
    _conversationId = conversationId;
    String? question = ask?.trim();
    _threadSubscription = _conversationRepository
        .watchThread(conversationId)
        .listen((thread) {
          emit(state.copyWith(isLoaded: true, thread: thread));
          if (thread != null && question != null && question!.isNotEmpty) {
            unawaited(askFollowUp(question!));
            question = null;
          }
        }, onError: addError);
  }

  /// Writes the lesson's first answer, saves it as a conversation and then
  /// follows that conversation. A lesson on an attachment with nothing
  /// typed first gets its topic from the attachment.
  Future<void> startLesson(LessonRequest request) async {
    if (_conversationId != null || state.isSending) return;
    var lesson = request;

    emit(
      state.copyWith(
        isLoaded: true,
        lesson: lesson,
        pending: lesson.topic,
        sendingAttachment: lesson.attachment,
        partialAnswer: '',
        failure: null,
      ),
    );

    final Conversation conversation;
    try {
      if (lesson.attachment case final attachment?
          when lesson.topic.trim().isEmpty) {
        final String topic = await _conversationRepository.nameAttachment(
          attachment,
        );
        if (isClosed) return;
        // Kept on the lesson, so a retry doesn't name it again.
        lesson = lesson.copyWith(topic: topic);
        emit(state.copyWith(lesson: lesson, pending: topic));
      }
      final String answer = await _conversationRepository.generateAnswer(
        lesson.topic,
        interest: lesson.interest,
        level: lesson.level,
        curriculum: lesson.curriculum,
        practiceLanguage: lesson.practiceLanguage,
        attachment: lesson.attachment,
        onPartial: _onPartial,
      );
      if (isClosed) return;
      conversation = await _conversationRepository.save(
        question: lesson.topic,
        answer: answer,
        interest: lesson.interest,
        level: lesson.level,
        practiceLanguage: lesson.practiceLanguage,
      );
      if (lesson.pathStepId case final String stepId?) {
        await _pathRepository.linkLesson(stepId, conversation.id);
      }
    } on QuestionException catch (e, st) {
      addError(e, st);
      _failLesson(e.failure);
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      _failLesson(.unknown);
      return;
    }

    if (isClosed) return;
    // The saved thread replaces the pending bubbles in one frame; the
    // database then emits the same thread: a no-op.
    emit(
      state.copyWith(
        thread: ConversationThread(conversation: conversation, replies: []),
        pending: null,
        sendingAttachment: null,
        partialAnswer: '',
        lesson: null,
        // The opening question shows it while the thread stays open.
        sent: {
          if (lesson.attachment case final Attachment attachment)
            '${conversation.id}-question': attachment,
        },
      ),
    );
    open(conversation.id);
    await _writeNotes();
  }

  void _failLesson(QuestionFailure failure) {
    if (isClosed) return;
    emit(
      state.copyWith(
        pending: null,
        sendingAttachment: null,
        partialAnswer: '',
        failure: failure,
      ),
    );
  }

  void draftChanged(String draft) {
    emit(state.copyWith(draft: draft));
  }

  /// Puts [attachment] in the composer, or takes it off with `null`.
  void attachmentChanged(Attachment? attachment) {
    emit(state.copyWith(attachment: attachment));
  }

  /// Sends what's in the composer: the text, the attachment or both.
  Future<void> send() async {
    if (!state.canSend) return;
    await _reply(
      state.draft.trim(),
      attachment: state.attachment,
      draft: '',
      composerAttachment: null,
    );
  }

  /// Sends [question], e.g. a suggested follow-up, leaving the composer as
  /// it is.
  Future<void> askFollowUp(String question) async {
    if (state.thread == null || state.isSending) return;
    await _reply(
      question.trim(),
      draft: state.draft,
      composerAttachment: state.attachment,
    );
  }

  /// Sends [text] with [attachment], leaving [draft] and
  /// [composerAttachment] in the composer. With only an attachment, its
  /// subject is named first, as the question.
  Future<void> _reply(
    String text, {
    required String draft,
    required Attachment? composerAttachment,
    Attachment? attachment,
  }) async {
    final String? conversationId = _conversationId;
    if (conversationId == null || (text.isEmpty && attachment == null)) {
      return;
    }

    emit(
      state.copyWith(
        draft: draft,
        attachment: composerAttachment,
        pending: text,
        sendingAttachment: attachment,
        partialAnswer: '',
        failure: null,
      ),
    );

    final ConversationThread thread;
    var question = text;
    try {
      if (attachment != null && question.isEmpty) {
        question = await _conversationRepository.nameAttachment(attachment);
        if (isClosed) return;
        emit(state.copyWith(pending: question));
      }
      thread = await _conversationRepository.reply(
        conversationId,
        question,
        attachment: attachment,
        onPartial: _onPartial,
      );
    } on QuestionException catch (e, st) {
      addError(e, st);
      _restore(text, attachment, e.failure);
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      _restore(text, attachment, .unknown);
      return;
    }

    if (isClosed) return;
    // The question just stored, to show the attachment on while the thread
    // stays open.
    final String questionId = thread.replies[thread.replies.length - 2].id;
    // Together, so the pending bubble is replaced by the stored messages in
    // one frame. The database stream then emits the same thread: a no-op.
    emit(
      state.copyWith(
        thread: thread,
        pending: null,
        sendingAttachment: null,
        partialAnswer: '',
        sent: {...state.sent, questionId: ?attachment},
      ),
    );
    await _writeNotes();
  }

  void _onPartial(String answer) {
    if (isClosed || !state.isSending) return;
    emit(state.copyWith(partialAnswer: answer));
  }

  /// Gives the failed message back to the composer, with its attachment.
  void _restore(String text, Attachment? attachment, QuestionFailure failure) {
    if (isClosed) return;
    emit(
      state.copyWith(
        pending: null,
        sendingAttachment: null,
        partialAnswer: '',
        draft: text,
        attachment: attachment ?? state.attachment,
        failure: failure,
      ),
    );
  }

  /// Study notes for the latest answer. They reach the thread through the
  /// database; without them the answer is still complete.
  Future<void> _writeNotes() async {
    final String? conversationId = _conversationId;
    if (conversationId == null) return;

    emit(state.copyWith(isWritingNotes: true));
    try {
      await _conversationRepository.addInsights(conversationId);
    } on Exception catch (e, st) {
      addError(e, st);
    }
    if (isClosed) return;
    emit(state.copyWith(isWritingNotes: false));
  }

  @override
  Future<void> close() async {
    await _threadSubscription?.cancel();
    return super.close();
  }
}
