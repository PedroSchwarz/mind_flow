part of 'learn_cubit.dart';

@freezed
abstract class LearnState with _$LearnState {
  const factory LearnState({
    required User? user,

    /// What the next lesson is about.
    required String topic,
    @Default(LearningLevel.student) LearningLevel level,

    /// The next lesson's interest; `null` for none in particular.
    UserInterest? interest,

    /// Every lesson, most recently active first. `null` until the first rows
    /// are read from the database.
    List<ConversationSummary>? lessons,
  }) = _LearnState;

  const LearnState._();

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  bool get canStart => topic.trim().isNotEmpty;

  LessonRequest get lesson =>
      LessonRequest(topic: topic.trim(), interest: interest, level: level);
}
