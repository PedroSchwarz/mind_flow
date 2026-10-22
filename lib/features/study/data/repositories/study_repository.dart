import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/speech/speak_links.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/data/stores/study_store.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:uuid/uuid.dart';

/// Quiz results, review cards and the progress they add up to, kept on the
/// device. The UI follows the database through [watchCards] and
/// [watchProgress].
class StudyRepository {
  StudyRepository({
    required StudyStore store,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
  }) : _store = store,
       _uuid = uuid,
       _clock = clock ?? DateTime.now;

  final StudyStore _store;
  final Uuid _uuid;
  final DateTime Function() _clock;

  DateTime now() => _clock();

  /// Every card, soonest due first, right away and after every change.
  Stream<List<ReviewCard>> watchCards() => _store.watchCards();

  /// Stores how [quiz] went, [answers] being the chosen option per question,
  /// and turns every question into a card: a missed one is due right away, a
  /// right one comes back tomorrow. [level] is the lesson's, `null` for a
  /// quick answer.
  Future<void> saveQuizResult({
    required Quiz quiz,
    required List<int> answers,
    required String? conversationId,
    required UserInterest? interest,
    required LearningLevel? level,
  }) {
    final DateTime now = _clock();
    bool isRight(int index) =>
        answers[index] == quiz.questions[index].correctIndex;
    final List<ReviewCard> cards = [
      for (final (int index, QuizQuestion question) in quiz.questions.indexed)
        ReviewCard(
          id: _uuid.v4(),
          conversationId: conversationId,
          interest: interest,
          front: question.question,
          // Cards don't read phrases aloud: plain text.
          back:
              '**${question.correctAnswer}**\n\n'
              '${withoutSpeakLinks(question.explanation)}',
          schedule: isRight(index)
              ? CardSchedule.initial(now).next(.good, now)
              : CardSchedule.initial(now),
          createdAt: now,
        ),
    ];
    return _store.insertQuizResult(
      id: _uuid.v4(),
      conversationId: conversationId,
      interest: interest,
      level: level,
      correctCount: [
        for (int index = 0; index < quiz.questions.length; index++)
          if (isRight(index)) index,
      ].length,
      questionCount: quiz.questions.length,
      createdAt: now,
      cards: cards,
    );
  }

  /// Adds a card of the learner's own, e.g. an explained phrase; due right
  /// away, like a missed quiz question.
  Future<void> addCard({
    required String front,
    required String back,
    required String? conversationId,
    required UserInterest? interest,
  }) {
    final DateTime now = _clock();
    return _store.insertCard(
      ReviewCard(
        id: _uuid.v4(),
        conversationId: conversationId,
        interest: interest,
        front: front.trim(),
        back: back.trim(),
        schedule: CardSchedule.initial(now),
        createdAt: now,
      ),
    );
  }

  /// Schedules [card]'s next review from how well it was remembered.
  Future<void> review(ReviewCard card, ReviewGrade grade) {
    final DateTime now = _clock();
    return _store.updateSchedule(
      card.id,
      card.schedule.next(grade, now),
      reviewId: _uuid.v4(),
      grade: grade,
      reviewedAt: now,
    );
  }

  /// Right away and after every change to conversations, quizzes or cards.
  Stream<StudyProgress> watchProgress() {
    return _store.watchRecords().map((records) {
      final DateTime now = _clock();
      final List<({UserInterest interest, int count})> byInterest = [
        for (final MapEntry(key: interest, value: count)
            in records.conversationsByInterest.entries)
          (interest: interest, count: count),
      ]..sort((a, b) => b.count.compareTo(a.count));

      return StudyProgress(
        streakDays: streakDays(records.actions, now: now),
        weekActions: actionsPerDay(records.actions, now: now),
        questionCount: records.questionCount,
        lessonCount: records.lessonCount,
        quizCount: records.quizCount,
        quizCorrectCount: records.quizCorrectCount,
        quizQuestionCount: records.quizQuestionCount,
        cardCount: records.schedules.length,
        masteredCardCount: records.schedules.where((s) => s.isMastered).length,
        dueCardCount: records.schedules.where((s) => s.isDue(now)).length,
        conversationsByInterest: byInterest,
      );
    });
  }

  /// The level to suggest for a lesson on [interest] (any interest when
  /// `null`), right away and after every quiz or review. `null` before the
  /// first lesson quiz.
  Stream<LevelRecommendation?> watchLevelRecommendation({
    UserInterest? interest,
  }) {
    return _store
        .watchLevelSignals(interest: interest)
        .map(
          (signals) =>
              recommendLevel(quizzes: signals.quizzes, cards: signals.cards),
        )
        .distinct();
  }

  /// Deletes every quiz result and card.
  Future<void> clear() => _store.clear();

  /// How many [actions] fell on each of the [days] local calendar days
  /// ending today, oldest first.
  static List<int> actionsPerDay(
    List<DateTime> actions, {
    required DateTime now,
    int days = 7,
  }) {
    final DateTime today = _day(now);
    // Calendar days, not 24-hour spans, so DST changes don't skip one.
    final Map<DateTime, int> slotOf = {
      for (var offset = 0; offset < days; offset++)
        DateTime(today.year, today.month, today.day - offset):
            days - 1 - offset,
    };
    final List<int> counts = List.filled(days, 0);
    for (final action in actions) {
      if (slotOf[_day(action)] case final int slot?) counts[slot]++;
    }
    return counts;
  }

  static DateTime _day(DateTime time) {
    final DateTime local = time.toLocal();
    return DateTime(local.year, local.month, local.day);
  }

  /// Local calendar days in a row with [activity], ending today. A streak
  /// that ended yesterday still counts: today can keep it going.
  static int streakDays(List<DateTime> activity, {required DateTime now}) {
    final Set<DateTime> days = activity.map(_day).toSet();
    DateTime current = _day(now);
    if (!days.contains(current)) {
      current = DateTime(current.year, current.month, current.day - 1);
    }
    var streak = 0;
    while (days.contains(current)) {
      streak++;
      // Calendar days, not 24-hour spans, so DST changes don't skip one.
      current = DateTime(current.year, current.month, current.day - 1);
    }
    return streak;
  }
}
