import 'package:drift/drift.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

/// What progress is computed from, read in one go.
typedef StudyRecords = ({
  /// When the learner did something: asked, finished a quiz or reviewed a
  /// card. One entry each.
  List<DateTime> actions,
  int questionCount,
  int lessonCount,
  int quizCount,
  int quizCorrectCount,
  int quizQuestionCount,
  List<CardSchedule> schedules,
  Map<UserInterest, int> conversationsByInterest,
});

/// All SQL for quizzes, review cards and progress. Repositories use this,
/// never the tables directly.
class StudyStore {
  StudyStore(this._db);

  final AppDatabase _db;

  /// Every card, soonest due first.
  Stream<List<ReviewCard>> watchCards() {
    final SimpleSelectStatement<$ReviewCardsTable, ReviewCardRow> query =
        _db.select(_db.reviewCards)..orderBy([
          // As epoch seconds: dates are stored as ISO text with an offset,
          // which doesn't sort as text across time zones.
          (t) => OrderingTerm.asc(t.dueAt.unixepoch),
          (t) => OrderingTerm.asc(t.createdAt),
          (t) => OrderingTerm.asc(t.id),
        ]);
    return query.watch().map((rows) => rows.map(_toCard).toList());
  }

  /// One transaction, so watchers see the result and its cards together.
  Future<void> insertQuizResult({
    required String id,
    required String? conversationId,
    required UserInterest? interest,
    required LearningLevel? level,
    required int correctCount,
    required int questionCount,
    required DateTime createdAt,
    required List<ReviewCard> cards,
  }) {
    return _db.transaction(() async {
      await _db
          .into(_db.quizResults)
          .insert(
            QuizResultsCompanion.insert(
              id: id,
              conversationId: Value(conversationId),
              interest: Value(interest),
              level: Value(level),
              correctCount: correctCount,
              questionCount: questionCount,
              createdAt: createdAt,
            ),
          );
      await _db.batch((batch) {
        batch.insertAll(_db.reviewCards, [
          for (final ReviewCard card in cards)
            ReviewCardsCompanion.insert(
              id: card.id,
              conversationId: Value(card.conversationId),
              interest: Value(card.interest),
              front: card.front,
              back: card.back,
              easeFactor: card.schedule.easeFactor,
              intervalDays: card.schedule.intervalDays,
              repetitions: card.schedule.repetitions,
              dueAt: card.schedule.dueAt,
              lastReviewedAt: Value(card.lastReviewedAt),
              createdAt: card.createdAt,
            ),
        ]);
      });
    });
  }

  Future<void> insertCard(ReviewCard card) {
    return _db
        .into(_db.reviewCards)
        .insert(
          ReviewCardsCompanion.insert(
            id: card.id,
            conversationId: Value(card.conversationId),
            interest: Value(card.interest),
            front: card.front,
            back: card.back,
            easeFactor: card.schedule.easeFactor,
            intervalDays: card.schedule.intervalDays,
            repetitions: card.schedule.repetitions,
            dueAt: card.schedule.dueAt,
            createdAt: card.createdAt,
          ),
        );
  }

  /// The card's next schedule and the review in the log, together.
  Future<void> updateSchedule(
    String cardId,
    CardSchedule schedule, {
    required String reviewId,
    required ReviewGrade grade,
    required DateTime reviewedAt,
  }) {
    return _db.transaction(() async {
      await (_db.update(
        _db.reviewCards,
      )..where((t) => t.id.equals(cardId))).write(
        ReviewCardsCompanion(
          easeFactor: Value(schedule.easeFactor),
          intervalDays: Value(schedule.intervalDays),
          repetitions: Value(schedule.repetitions),
          dueAt: Value(schedule.dueAt),
          lastReviewedAt: Value(reviewedAt),
        ),
      );
      await _db
          .into(_db.reviewLogs)
          .insert(
            ReviewLogsCompanion.insert(
              id: reviewId,
              cardId: cardId,
              grade: Value(grade),
              reviewedAt: reviewedAt,
            ),
          );
    });
  }

  /// Read again after every change to anything progress counts.
  Stream<StudyRecords> watchRecords() {
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {
            _db.conversationEntries,
            _db.conversationMessages,
            _db.quizResults,
            _db.reviewCards,
            _db.reviewLogs,
          },
        )
        .watch()
        .asyncMap((_) => _readRecords());
  }

  Future<StudyRecords> _readRecords() {
    return _db.transaction(() async {
      final $ConversationEntriesTable conversations = _db.conversationEntries;
      final $ConversationMessagesTable messages = _db.conversationMessages;
      final $QuizResultsTable quizzes = _db.quizResults;
      final $ReviewCardsTable cards = _db.reviewCards;

      final List<ConversationRow> conversationRows = await _db
          .select(conversations)
          .get();
      final List<MessageRow> messageRows = await _db.select(messages).get();
      final List<QuizResultRow> quizRows = await _db.select(quizzes).get();
      final List<ReviewCardRow> cardRows = await _db.select(cards).get();
      final List<DateTime> reviewTimes =
          await (_db.selectOnly(_db.reviewLogs)
                ..addColumns([_db.reviewLogs.reviewedAt]))
              .map((row) => row.read(_db.reviewLogs.reviewedAt)!)
              .get();

      final Map<UserInterest, int> byInterest = {};
      for (final row in conversationRows) {
        if (row.interest case final UserInterest interest?) {
          byInterest.update(interest, (count) => count + 1, ifAbsent: () => 1);
        }
      }

      return (
        actions: [
          for (final ConversationRow row in conversationRows) row.createdAt,
          for (final MessageRow row in messageRows)
            if (row.role == .user) row.createdAt,
          for (final QuizResultRow row in quizRows) row.createdAt,
          ...reviewTimes,
        ],
        questionCount:
            conversationRows.length +
            messageRows.where((row) => row.role == .user).length,
        lessonCount: conversationRows.where((row) => row.level != null).length,
        quizCount: quizRows.length,
        quizCorrectCount: quizRows.fold(
          0,
          (sum, row) => sum + row.correctCount,
        ),
        quizQuestionCount: quizRows.fold(
          0,
          (sum, row) => sum + row.questionCount,
        ),
        schedules: cardRows.map(_toSchedule).toList(),
        conversationsByInterest: byInterest,
      );
    });
  }

  /// What the level suggestion weighs, for [interest] (every interest when
  /// `null`): the lesson quizzes and the cards reviewed at least once. Read
  /// again after every change to either.
  Stream<({List<LevelQuiz> quizzes, List<LevelCard> cards})> watchLevelSignals({
    UserInterest? interest,
  }) {
    return _db
        .customSelect('SELECT 1', readsFrom: {_db.quizResults, _db.reviewCards})
        .watch()
        .asyncMap((_) => _readLevelSignals(interest));
  }

  Future<({List<LevelQuiz> quizzes, List<LevelCard> cards})> _readLevelSignals(
    UserInterest? interest,
  ) {
    return _db.transaction(() async {
      final $QuizResultsTable quizzes = _db.quizResults;
      final $ReviewCardsTable cards = _db.reviewCards;

      final List<QuizResultRow> quizRows =
          await (_db.select(quizzes)..where(
                (t) =>
                    t.level.isNotNull() &
                    (interest == null
                        ? const Constant(true)
                        : t.interest.equalsValue(interest)),
              ))
              .get();
      final List<ReviewCardRow> cardRows =
          await (_db.select(cards)..where(
                (t) =>
                    t.lastReviewedAt.isNotNull() &
                    (interest == null
                        ? const Constant(true)
                        : t.interest.equalsValue(interest)),
              ))
              .get();

      return (
        quizzes: [
          for (final QuizResultRow row in quizRows)
            (
              level: row.level!,
              correctCount: row.correctCount,
              questionCount: row.questionCount,
              createdAt: row.createdAt,
            ),
        ],
        cards: [
          for (final ReviewCardRow row in cardRows)
            (easeFactor: row.easeFactor, repetitions: row.repetitions),
        ],
      );
    });
  }

  /// Deletes every quiz result and card.
  Future<void> clear() {
    return _db.transaction(() async {
      await _db.delete(_db.quizResults).go();
      await _db.delete(_db.reviewLogs).go();
      await _db.delete(_db.reviewCards).go();
    });
  }

  static CardSchedule _toSchedule(ReviewCardRow row) {
    return CardSchedule(
      easeFactor: row.easeFactor,
      intervalDays: row.intervalDays,
      repetitions: row.repetitions,
      dueAt: row.dueAt,
    );
  }

  static ReviewCard _toCard(ReviewCardRow row) {
    return ReviewCard(
      id: row.id,
      conversationId: row.conversationId,
      interest: row.interest,
      front: row.front,
      back: row.back,
      schedule: _toSchedule(row),
      createdAt: row.createdAt,
      lastReviewedAt: row.lastReviewedAt,
    );
  }
}
