part of 'conversation_thread_cubit.dart';

@freezed
abstract class ConversationThreadState with _$ConversationThreadState {
  const factory ConversationThreadState({
    /// `false` until the thread is first read from the database.
    required bool isLoaded,

    /// `null` once loaded means the conversation no longer exists.
    required ConversationThread? thread,

    /// What's typed in the composer. Restored there when a reply fails.
    required String draft,

    /// The message being answered: shown at the bottom of the thread until
    /// the reply is stored.
    String? pending,
    QuestionFailure? failure,
  }) = _ConversationThreadState;

  const ConversationThreadState._();

  bool get isSending => pending != null;

  bool get canSend => thread != null && !isSending && draft.trim().isNotEmpty;
}
