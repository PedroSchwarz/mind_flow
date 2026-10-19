part of 'quiz_cubit.dart';

@freezed
sealed class QuizState with _$QuizState {
  /// The quiz is being written.
  const factory QuizState.loading() = QuizLoading;

  const factory QuizState.failure(QuestionFailure failure) = QuizFailure;

  /// Answering question number `answers.length`. Once [selected] is set,
  /// the right answer is revealed.
  const factory QuizState.answering({
    required Quiz quiz,
    required List<int> answers,
    int? selected,
  }) = QuizAnswering;

  /// Every question answered: [answers] holds the option picked for each.
  /// For a learning path's lesson, [pathOutcome] follows once it's stored.
  const factory QuizState.finished({
    required Quiz quiz,
    required List<int> answers,
    PathStepOutcome? pathOutcome,
  }) = QuizFinished;
}

extension QuizAnsweringQuestion on QuizAnswering {
  int get index => answers.length;

  QuizQuestion get question => quiz.questions[index];

  bool get isRevealed => selected != null;

  bool get isLast => index == quiz.questions.length - 1;
}

extension QuizFinishedScore on QuizFinished {
  int get correctCount => [
    for (final (int index, QuizQuestion question) in quiz.questions.indexed)
      if (answers[index] == question.correctIndex) index,
  ].length;
}
