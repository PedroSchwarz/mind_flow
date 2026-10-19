import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';

/// How the suggested level relates to the one the learner has been at.
enum LevelChange {
  /// Doing well: the next level up.
  stepUp,

  /// Struggling: the level below.
  stepDown,

  /// Neither: stay.
  keep,

  /// Quizzes say up, review cards say not yet: stay and review first.
  reviewFirst,
}

/// One finished lesson quiz, as far as the level suggestion is concerned.
typedef LevelQuiz = ({
  LearningLevel level,
  int correctCount,
  int questionCount,
  DateTime createdAt,
});

/// One review card that has been reviewed at least once.
typedef LevelCard = ({double easeFactor, int repetitions});

/// The level to suggest for the next lesson, and why.
typedef LevelRecommendation = ({
  LearningLevel level,
  LevelChange change,

  /// The level the suggestion is based on: the latest quiz's.
  LearningLevel basedOn,

  /// Share right in the [quizCount] latest quizzes at [basedOn], 0 to 1.
  double accuracy,
  int quizCount,
});

/// How many of the latest quizzes at one level are weighed.
const int levelQuizWindow = 3;

/// Suggests a level from [quizzes] (any order) and the [cards] reviewed so
/// far, or `null` before the first lesson quiz.
///
/// Looks at the latest [levelQuizWindow] quizzes at the latest quiz's
/// level. It takes two of them to move, so one lucky or bad quiz doesn't.
LevelRecommendation? recommendLevel({
  required List<LevelQuiz> quizzes,
  List<LevelCard> cards = const [],
}) {
  if (quizzes.isEmpty) return null;
  final latestFirst = <LevelQuiz>[...quizzes]
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  final LearningLevel current = latestFirst.first.level;
  final List<LevelQuiz> recent = latestFirst
      .where((quiz) => quiz.level == current)
      .take(levelQuizWindow)
      .toList();

  final int questions = recent.fold(0, (sum, q) => sum + q.questionCount);
  final double accuracy = questions == 0
      ? 0
      : recent.fold(0, (sum, q) => sum + q.correctCount) / questions;
  final bool enough = recent.length >= 2;

  // A card whose ease dropped, or that was forgotten and started over, is
  // one the learner keeps losing.
  final int slipping = cards
      .where((card) => card.easeFactor < 2 || card.repetitions == 0)
      .length;
  final bool cardsSlipping = cards.length >= 5 && slipping / cards.length > 0.4;

  final int index = LearningLevel.values.indexOf(current);
  final (LearningLevel level, LevelChange change) = switch (accuracy) {
    _ when !enough => (current, LevelChange.keep),
    >= 0.85 when current == .expert => (current, LevelChange.keep),
    >= 0.85 when cardsSlipping => (current, LevelChange.reviewFirst),
    >= 0.85 => (LearningLevel.values[index + 1], LevelChange.stepUp),
    < 0.5 when current != .beginner => (
      LearningLevel.values[index - 1],
      LevelChange.stepDown,
    ),
    _ => (current, LevelChange.keep),
  };

  return (
    level: level,
    change: change,
    basedOn: current,
    accuracy: accuracy,
    quizCount: recent.length,
  );
}
