import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'learning_path.freezed.dart';

/// Where a step stands: each one unlocks once the one before is passed.
enum PathStepStatus { passed, available, locked }

/// A goal broken into lessons taken in order, each passed with a quiz.
@freezed
abstract class LearningPath with _$LearningPath {
  const factory LearningPath({
    required String id,

    /// What the learner asked for, as typed.
    required String goal,
    required String title,
    required String summary,
    required UserInterest? interest,
    required LearningLevel level,
    required DateTime createdAt,

    /// In order; never empty.
    required List<PathStep> steps,

    /// The language its lessons practice hearing and saying; `null` when
    /// the path isn't about speaking a language.
    PracticeLanguage? practiceLanguage,
  }) = _LearningPath;

  const LearningPath._();

  int get passedCount => steps.where((step) => step.isPassed).length;

  bool get isComplete => passedCount == steps.length;

  /// The first step not passed yet; `null` once the path is complete.
  int? get currentIndex {
    final int index = steps.indexWhere((step) => !step.isPassed);
    return index == -1 ? null : index;
  }

  PathStepStatus statusOf(int index) {
    if (steps[index].isPassed) return .passed;
    final bool unlocked = index == 0 || steps[index - 1].isPassed;
    return unlocked ? .available : .locked;
  }
}

@freezed
abstract class PathStep with _$PathStep {
  const factory PathStep({
    required String id,
    required String title,

    /// What the learner can do after this step, in one sentence.
    required String objective,

    /// The step's lesson, once started.
    String? conversationId,

    /// Best quiz score on the lesson so far, from 0 to 1.
    double? bestScore,
    DateTime? passedAt,
  }) = _PathStep;

  const PathStep._();

  bool get isPassed => passedAt != null;
}

/// What a quiz on a path step's lesson did for the path.
typedef PathStepOutcome = ({
  bool passed,

  /// The step that just unlocked; `null` when not passed or none is left.
  String? nextStep,

  /// Every step is passed.
  bool isPathComplete,
});
