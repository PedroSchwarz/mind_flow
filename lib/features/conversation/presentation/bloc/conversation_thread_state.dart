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

    /// The answer to [pending] written so far.
    @Default('') String partialAnswer,

    /// Study notes are being written for the latest answer.
    @Default(false) bool isWritingNotes,
    QuestionFailure? failure,

    /// The lesson being started, until its first answer is saved. Kept after
    /// a failure so it can be retried.
    LessonRequest? lesson,
  }) = _ConversationThreadState;

  const ConversationThreadState._();

  bool get isSending => pending != null;

  bool get canSend => thread != null && !isSending && draft.trim().isNotEmpty;

  /// The lesson couldn't start: nothing to show but a retry.
  bool get lessonFailed => thread == null && lesson != null && !isSending;

  String? get title => thread?.conversation.question ?? lesson?.topic;

  /// The language of the phrases to hear and say; also while a new lesson
  /// is written, before it's saved.
  PracticeLanguage? get practiceLanguage =>
      thread?.conversation.practiceLanguage ?? lesson?.practiceLanguage;
}
