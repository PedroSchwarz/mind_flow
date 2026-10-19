import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';

void main() {
  var day = 0;

  /// A five-question quiz at [level], each one a day after the last.
  LevelQuiz quiz(LearningLevel level, int correct) => (
    level: level,
    correctCount: correct,
    questionCount: 5,
    createdAt: DateTime(2026, 3, 1 + day++),
  );

  setUp(() => day = 0);

  LevelCard slipping() => (easeFactor: 1.7, repetitions: 0);
  LevelCard solid() => (easeFactor: 2.6, repetitions: 3);

  test('nothing to suggest before the first lesson quiz', () {
    expect(recommendLevel(quizzes: const []), isNull);
  });

  test('one quiz is not enough to move', () {
    final LevelRecommendation? result = recommendLevel(
      quizzes: [quiz(.student, 5)],
    );

    expect(result?.level, LearningLevel.student);
    expect(result?.change, LevelChange.keep);
    expect(result?.quizCount, 1);
  });

  test('steps up after doing well', () {
    final LevelRecommendation? result = recommendLevel(
      quizzes: [quiz(.beginner, 5), quiz(.beginner, 4), quiz(.beginner, 5)],
    );

    expect(result, (
      level: LearningLevel.student,
      change: LevelChange.stepUp,
      basedOn: LearningLevel.beginner,
      accuracy: 14 / 15,
      quizCount: 3,
    ));
  });

  test('steps down after struggling', () {
    final LevelRecommendation? result = recommendLevel(
      quizzes: [quiz(.expert, 2), quiz(.expert, 1)],
    );

    expect(result?.level, LearningLevel.student);
    expect(result?.change, LevelChange.stepDown);
  });

  test('stays when the score is in between', () {
    expect(
      recommendLevel(quizzes: [quiz(.student, 3), quiz(.student, 4)])?.change,
      LevelChange.keep,
    );
  });

  test('stays at the ends of the scale', () {
    expect(
      recommendLevel(quizzes: [quiz(.expert, 5), quiz(.expert, 5)])?.level,
      LearningLevel.expert,
    );
    expect(
      recommendLevel(quizzes: [quiz(.beginner, 0), quiz(.beginner, 1)])?.level,
      LearningLevel.beginner,
    );
  });

  test('weighs only the latest quizzes at the latest level', () {
    final LevelRecommendation? result = recommendLevel(
      quizzes: [
        // Old and at another level: ignored.
        quiz(.beginner, 0),
        quiz(.student, 0),
        quiz(.student, 5),
        quiz(.student, 5),
        quiz(.student, 5),
      ],
    );

    expect(result?.basedOn, LearningLevel.student);
    expect(result?.accuracy, 1);
    expect(result?.change, LevelChange.stepUp);
  });

  test('order of the input does not matter', () {
    final List<LevelQuiz> quizzes = [
      quiz(.beginner, 5),
      quiz(.beginner, 5),
      quiz(.student, 1),
    ];

    expect(
      recommendLevel(quizzes: quizzes.reversed.toList()),
      recommendLevel(quizzes: quizzes),
    );
  });

  test('holds a step up while review cards keep slipping', () {
    final List<LevelQuiz> quizzes = [quiz(.student, 5), quiz(.student, 5)];

    expect(
      recommendLevel(
        quizzes: quizzes,
        cards: [slipping(), slipping(), slipping(), solid(), solid()],
      )?.change,
      LevelChange.reviewFirst,
    );
    // A few slips among many solid cards don't.
    expect(
      recommendLevel(
        quizzes: quizzes,
        cards: [slipping(), solid(), solid(), solid(), solid()],
      )?.change,
      LevelChange.stepUp,
    );
  });

  test('a handful of reviewed cards is too few to hold anything back', () {
    expect(
      recommendLevel(
        quizzes: [quiz(.student, 5), quiz(.student, 5)],
        cards: [slipping(), slipping()],
      )?.change,
      LevelChange.stepUp,
    );
  });
}
