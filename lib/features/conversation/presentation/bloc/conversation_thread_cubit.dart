import 'dart:async';

import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation_thread.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_thread_cubit.freezed.dart';
part 'conversation_thread_state.dart';

/// One conversation thread: follows it in the database and sends replies
/// with the whole thread as context.
class ConversationThreadCubit extends Cubit<ConversationThreadState> {
  ConversationThreadCubit({
    required String conversationId,
    required ConversationRepository conversationRepository,
  }) : _conversationId = conversationId,
       _conversationRepository = conversationRepository,
       super(
         const ConversationThreadState(
           isLoaded: false,
           thread: null,
           draft: '',
         ),
       );

  final String _conversationId;
  final ConversationRepository _conversationRepository;
  StreamSubscription<ConversationThread?>? _threadSubscription;

  void load() {
    if (_threadSubscription != null) return;
    _threadSubscription = _conversationRepository
        .watchThread(_conversationId)
        .listen(
          (thread) => emit(state.copyWith(isLoaded: true, thread: thread)),
          onError: addError,
        );
  }

  void draftChanged(String draft) {
    emit(state.copyWith(draft: draft));
  }

  Future<void> send() async {
    if (!state.canSend) return;

    final String text = state.draft.trim();
    emit(state.copyWith(draft: '', pending: text, failure: null));

    final ConversationThread thread;
    try {
      thread = await _conversationRepository.reply(_conversationId, text);
    } on QuestionException catch (e, st) {
      addError(e, st);
      _restore(text, e.failure);
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      _restore(text, .unknown);
      return;
    }

    if (isClosed) return;
    // Together, so the pending bubble is replaced by the stored messages in
    // one frame. The database stream then emits the same thread: a no-op.
    emit(state.copyWith(thread: thread, pending: null));
  }

  /// Gives the failed message back to the composer.
  void _restore(String text, QuestionFailure failure) {
    if (isClosed) return;
    emit(state.copyWith(pending: null, draft: text, failure: failure));
  }

  @override
  Future<void> close() async {
    await _threadSubscription?.cancel();
    return super.close();
  }
}
