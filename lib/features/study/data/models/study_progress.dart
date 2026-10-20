import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'study_progress.freezed.dart';

/// Everything learned on this device, at a glance.
@freezed
abstract class StudyProgress with _$StudyProgress {
  const factory StudyProgress({
    /// Days in a row with some learning, up to today (or yesterday, while
    /// today can still keep it going).
    required int streakDays,

    /// Learning actions (questions asked, quizzes finished, cards reviewed)
    /// per local day for the last 7 days, oldest first: the last is today.
    required List<int> weekActions,

    /// Every question asked: opening ones and follow-ups.
    required int questionCount,
    required int lessonCount,
    required int quizCount,
    required int quizCorrectCount,
    required int quizQuestionCount,
    required int cardCount,
    required int masteredCardCount,
    required int dueCardCount,

    /// Conversations per interest, most first; interests without any are
    /// left out.
    required List<({UserInterest interest, int count})> conversationsByInterest,
  }) = _StudyProgress;

  const StudyProgress._();

  int get todayActions => weekActions.last;

  /// Share of quiz answers that were right, from 0 to 1; `null` before the
  /// first quiz.
  double? get quizAccuracy =>
      quizQuestionCount == 0 ? null : quizCorrectCount / quizQuestionCount;
}
