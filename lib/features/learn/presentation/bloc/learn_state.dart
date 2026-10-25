part of 'learn_cubit.dart';

@freezed
abstract class LearnState with _$LearnState {
  const factory LearnState({
    required User? user,

    /// What the next lesson is about.
    required String topic,

    /// A photo or PDF the next lesson teaches from, with [topic] or alone.
    Attachment? attachment,
    @Default(LearnState.defaultLevel) LearningLevel level,

    /// Whether the learner picked [level]; until then it follows
    /// [recommendation].
    @Default(false) bool isLevelChosen,

    /// The level past quizzes on [interest] suggest; `null` before the first
    /// lesson quiz.
    LevelRecommendation? recommendation,

    /// The next lesson's interest; `null` for none in particular.
    UserInterest? interest,

    /// Every lesson, most recently active first. `null` until the first rows
    /// are read from the database.
    List<ConversationSummary>? lessons,

    /// Every learning path, newest first; `null` until read.
    List<LearningPath>? paths,
  }) = _LearnState;

  const LearnState._();

  /// Before any quiz says otherwise: some background, the proper terms.
  static const LearningLevel defaultLevel = .student;

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  bool get canStart => topic.trim().isNotEmpty || attachment != null;

  /// A path is planned from a goal in words: not from an attachment.
  bool get canPlanPath => topic.trim().isNotEmpty && attachment == null;

  LessonRequest get lesson => LessonRequest(
    topic: topic.trim(),
    interest: interest,
    level: level,
    attachment: attachment,
  );

  /// The topic as the goal of a learning path.
  PathRequest get path => (
    goal: topic.trim(),
    interest: interest,
    level: level,
    practiceLanguage: null,
  );
}
