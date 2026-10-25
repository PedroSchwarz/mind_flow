part of 'home_cubit.dart';

/// What the answer section shows. Each variant carries only its own data, so
/// the UI reads it straight from the `switch` case.
@freezed
sealed class AnswerState with _$AnswerState {
  /// Nothing asked yet.
  const factory AnswerState.initial() = AnswerInitial;

  /// The answer while it's written: [partial] grows until it's complete.
  const factory AnswerState.loading({@Default('') String partial}) =
      AnswerLoading;

  /// A newly generated answer. [conversation] is set once it's saved, which
  /// is what lets it be continued; [insights] once its study notes are
  /// written.
  const factory AnswerState.success(
    String answer, {
    Conversation? conversation,
    AnswerInsights? insights,
    @Default(false) bool isWritingNotes,
  }) = AnswerSuccess;

  /// A past conversation opened from the history list, kept in sync with
  /// its thread.
  const factory AnswerState.history(ConversationThread thread) = AnswerHistory;

  const factory AnswerState.failure(QuestionFailure failure) = AnswerFailure;
}

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required String question,
    required User? user,
    required AnswerState answer,
    UserInterest? selectedInterest,

    /// A photo or PDF to ask about, sent with [question].
    Attachment? attachment,

    /// Most recent conversations for [selectedInterest] (all interests when
    /// it's `null`). `null` until the first rows are read from the database.
    List<Conversation>? history,
  }) = _HomeState;

  const HomeState._();

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  bool get canSubmit =>
      answer is! AnswerLoading &&
      (question.trim().isNotEmpty || attachment != null);

  /// Nothing asked yet, ever: the history, unfiltered, has been read and is
  /// empty. Home then suggests where to start instead of listing nothing.
  bool get isFirstRun =>
      selectedInterest == null && (history?.isEmpty ?? false);

  String get conversationCount => (history?.length ?? 0).toString();
}
