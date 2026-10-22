import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/data/stores/study_store.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

void main() {
  late AppDatabase db;
  late ConversationsStore conversations;
  late StudyRepository repository;
  late DateTime now;

  const quiz = Quiz(
    questions: [
      QuizQuestion(
        question: 'Who produced Abbey Road?',
        options: ['George Martin', 'Phil Spector'],
        correctIndex: 0,
        explanation: 'He produced most Beatles records.',
      ),
      QuizQuestion(
        question: 'When was it released?',
        options: ['1969', '1970'],
        correctIndex: 0,
        explanation: 'September 1969.',
      ),
    ],
  );

  setUp(() async {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    conversations = ConversationsStore(db);
    now = DateTime(2026, 3, 10, 9);
    repository = StudyRepository(store: StudyStore(db), clock: () => now);
    await conversations.insert(
      Conversation(
        id: 'c-1',
        interest: UserInterest.music,
        question: 'Best album?',
        answer: 'Abbey Road',
        createdAt: now,
        level: LearningLevel.student,
      ),
    );
  });

  tearDown(() => db.close());

  Future<void> takeQuiz({
    List<int> answers = const [0, 1],
    UserInterest? interest = UserInterest.music,
    LearningLevel? level = LearningLevel.student,
  }) {
    return repository.saveQuizResult(
      quiz: quiz,
      answers: answers,
      conversationId: 'c-1',
      interest: interest,
      level: level,
    );
  }

  group('saveQuizResult', () {
    test('turns every question into a card: missed ones due now', () async {
      await takeQuiz();

      final List<ReviewCard> cards = await repository.watchCards().first;
      expect(cards.map((c) => c.front), [
        'When was it released?',
        'Who produced Abbey Road?',
      ]);
      final ReviewCard missed = cards.first;
      expect(missed.schedule.isDue(now), isTrue);
      expect(missed.back, '**1969**\n\nSeptember 1969.');
      expect(missed.interest, UserInterest.music);
      // Right: back tomorrow.
      expect(cards.last.schedule.dueAt, now.add(const Duration(days: 1)));
    });

    test('cards keep phrases as plain text', () async {
      await repository.saveQuizResult(
        quiz: const Quiz(
          questions: [
            QuizQuestion(
              question: 'How do you say hello?',
              options: ['Hallo', 'Danke'],
              correctIndex: 0,
              explanation: '[Hallo](speak:) fits anytime.',
              isSpoken: true,
            ),
          ],
        ),
        answers: const [-1],
        conversationId: 'c-1',
        interest: null,
        level: null,
      );

      final ReviewCard card = (await repository.watchCards().first).single;
      expect(card.back, '**Hallo**\n\nHallo fits anytime.');
    });

    test('keeps cards and results when the conversation goes', () async {
      await takeQuiz();

      await conversations.delete('c-1');

      final List<ReviewCard> cards = await repository.watchCards().first;
      expect(cards, hasLength(2));
      expect(cards.every((c) => c.conversationId == null), isTrue);
      expect((await repository.watchProgress().first).quizCount, 1);
    });
  });

  test('review reschedules the card', () async {
    await takeQuiz();
    final ReviewCard missed = (await repository.watchCards().first).first;

    await repository.review(missed, ReviewGrade.good);

    final ReviewCard reviewed = (await repository.watchCards().first)
        .firstWhere((c) => c.id == missed.id);
    expect(reviewed.schedule.intervalDays, 1);
    expect(reviewed.lastReviewedAt, isNotNull);
    expect(reviewed.lastReviewedAt!.isAtSameMomentAs(now), isTrue);
  });

  test('progress adds up conversations, quizzes and cards', () async {
    await conversations.insertMessages('c-1', [
      ConversationMessage(
        id: 'm-1',
        role: MessageRole.user,
        text: 'Why?',
        createdAt: now,
      ),
      ConversationMessage(
        id: 'm-2',
        role: MessageRole.model,
        text: 'Because.',
        createdAt: now,
      ),
    ]);
    await conversations.insert(
      Conversation(
        id: 'c-2',
        interest: null,
        question: 'Hi?',
        answer: 'Hello',
        createdAt: now,
      ),
    );
    await takeQuiz();

    final StudyProgress progress = await repository.watchProgress().first;

    expect(progress.questionCount, 3);
    expect(progress.lessonCount, 1);
    expect(progress.quizCount, 1);
    expect(progress.quizAccuracy, 0.5);
    expect(progress.cardCount, 2);
    expect(progress.dueCardCount, 1);
    expect(progress.masteredCardCount, 0);
    expect(progress.streakDays, 1);
    // Every question (answers don't count) and the quiz.
    expect(progress.todayActions, progress.questionCount + 1);
    expect(progress.conversationsByInterest, [
      (interest: UserInterest.music, count: 1),
    ]);
  });

  test('progress follows new quizzes', () async {
    expect((await repository.watchProgress().first).quizAccuracy, isNull);

    await takeQuiz(answers: [0, 0]);

    expect((await repository.watchProgress().first).quizAccuracy, 1);
  });

  test('clear deletes every card and result', () async {
    await takeQuiz();

    await repository.clear();

    expect(await repository.watchCards().first, isEmpty);
    expect((await repository.watchProgress().first).quizCount, 0);
  });

  test("addCard keeps the learner's own card, due right away", () async {
    await repository.addCard(
      front: ' Median ',
      back: 'The middle value.',
      conversationId: 'c-1',
      interest: UserInterest.music,
    );

    final ReviewCard card = (await repository.watchCards().first).single;
    expect(card.front, 'Median');
    expect(card.back, 'The middle value.');
    expect(card.conversationId, 'c-1');
    expect(card.schedule.isDue(now), isTrue);
  });

  test('every review counts, even of the same card', () async {
    await takeQuiz();
    final ReviewCard card = (await repository.watchCards().first).first;

    await repository.review(card, .again);
    await repository.review(card, .good);

    // The lesson asked in setUp, the quiz and both reviews.
    expect((await repository.watchProgress().first).todayActions, 4);
    final List<ReviewLogRow> log = await db.select(db.reviewLogs).get();
    expect(log.map((row) => row.grade), [ReviewGrade.again, ReviewGrade.good]);
  });

  test("yesterday's reviews stay yesterday's when a card comes back", () async {
    await takeQuiz();
    final ReviewCard card = (await repository.watchCards().first).first;
    await repository.review(card, .good);

    now = now.add(const Duration(days: 1));
    await repository.review(card, .good);

    final StudyProgress progress = await repository.watchProgress().first;
    // The lesson, the quiz and a review; then the second review.
    expect(progress.weekActions.sublist(5), [3, 1]);
    expect(progress.streakDays, 2);
  });

  group('actionsPerDay', () {
    final today = DateTime(2026, 3, 10, 18);

    test('counts the last 7 days, oldest first', () {
      expect(
        StudyRepository.actionsPerDay([
          DateTime(2026, 3, 10, 8),
          DateTime(2026, 3, 10, 23, 59),
          DateTime(2026, 3, 9, 0, 1),
          DateTime(2026, 3, 4),
          // Too old.
          DateTime(2026, 3, 3, 23),
        ], now: today),
        [1, 0, 0, 0, 0, 1, 2],
      );
    });

    test('is all zeros without any learning', () {
      expect(StudyRepository.actionsPerDay(const [], now: today), [
        0,
        0,
        0,
        0,
        0,
        0,
        0,
      ]);
    });
  });

  group('streakDays', () {
    final today = DateTime(2026, 3, 10, 18);

    int streak(List<DateTime> activity) =>
        StudyRepository.streakDays(activity, now: today);

    test('counts days in a row up to today', () {
      expect(
        streak([
          DateTime(2026, 3, 10, 8),
          DateTime(2026, 3, 9, 23),
          DateTime(2026, 3, 9, 7),
          DateTime(2026, 3, 8, 12),
          DateTime(2026, 3, 6),
        ]),
        3,
      );
    });

    test('still counts a streak that ended yesterday', () {
      expect(streak([DateTime(2026, 3, 9), DateTime(2026, 3, 8)]), 2);
    });

    test('is broken by a missed day', () {
      expect(streak([DateTime(2026, 3, 8)]), 0);
      expect(streak(const []), 0);
    });
  });

  group('watchLevelRecommendation', () {
    test('is null before the first lesson quiz', () async {
      // A quick answer has no level to suggest from.
      await takeQuiz(answers: [0, 0], level: null);

      expect(await repository.watchLevelRecommendation().first, isNull);
    });

    test('suggests from the quizzes on that interest', () async {
      now = now.add(const Duration(minutes: 1));
      await takeQuiz(answers: [0, 0]);
      now = now.add(const Duration(minutes: 1));
      await takeQuiz(answers: [0, 0]);

      final LevelRecommendation? music = await repository
          .watchLevelRecommendation(interest: UserInterest.music)
          .first;
      expect(music?.level, LearningLevel.expert);
      expect(music?.change, LevelChange.stepUp);
      expect(
        await repository
            .watchLevelRecommendation(interest: UserInterest.food)
            .first,
        isNull,
      );
      // No interest selected: every quiz counts.
      expect(
        (await repository.watchLevelRecommendation().first)?.level,
        LearningLevel.expert,
      );
    });

    test('holds back while reviewed cards keep slipping', () async {
      for (var i = 0; i < 3; i++) {
        now = now.add(const Duration(minutes: 1));
        await takeQuiz(answers: [0, 0]);
      }
      final List<ReviewCard> cards = await repository.watchCards().first;
      for (final (int index, ReviewCard card) in cards.indexed) {
        await repository.review(card, index.isEven ? .again : .good);
      }

      expect(
        (await repository.watchLevelRecommendation().first)?.change,
        LevelChange.reviewFirst,
      );
    });

    test('updates after every quiz', () async {
      final Stream<LevelRecommendation?> recommendations = repository
          .watchLevelRecommendation(interest: UserInterest.music);
      final Future<List<LevelRecommendation?>> firstTwo = recommendations
          .take(2)
          .toList();
      await Future<void>.delayed(Duration.zero);

      await takeQuiz();

      final [LevelRecommendation? before, LevelRecommendation? after] =
          await firstTwo;
      expect(before, isNull);
      expect(after?.quizCount, 1);
    });
  });
}
