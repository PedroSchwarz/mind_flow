import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/presentation/quiz/bloc/quiz_cubit.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockPathRepository extends Mock implements PathRepository {}

void main() {
  const quiz = Quiz(
    questions: [
      QuizQuestion(
        question: 'One?',
        options: ['a', 'b'],
        correctIndex: 0,
        explanation: 'a.',
      ),
      QuizQuestion(
        question: 'Two?',
        options: ['c', 'd'],
        correctIndex: 1,
        explanation: 'd.',
      ),
    ],
  );
  final thread = ConversationThread(
    conversation: Conversation(
      id: 'c-1',
      interest: UserInterest.music,
      question: 'Q',
      answer: 'A',
      createdAt: DateTime(2026),
    ),
    replies: const [],
  );

  late _MockConversationRepository conversationRepository;
  late _MockStudyRepository studyRepository;
  late _MockPathRepository pathRepository;

  setUpAll(() => registerFallbackValue(quiz));

  setUp(() {
    conversationRepository = _MockConversationRepository();
    studyRepository = _MockStudyRepository();
    pathRepository = _MockPathRepository();
    when(
      () => pathRepository.recordQuiz(
        conversationId: any(named: 'conversationId'),
        correctCount: any(named: 'correctCount'),
        questionCount: any(named: 'questionCount'),
      ),
    ).thenAnswer((_) async => null);
    when(
      () => conversationRepository.generateQuiz('c-1'),
    ).thenAnswer((_) async => quiz);
    when(
      () => conversationRepository.watchThread('c-1'),
    ).thenAnswer((_) => Stream.value(thread));
    when(
      () => studyRepository.saveQuizResult(
        quiz: any(named: 'quiz'),
        answers: any(named: 'answers'),
        conversationId: any(named: 'conversationId'),
        interest: any(named: 'interest'),
        level: any(named: 'level'),
      ),
    ).thenAnswer((_) async {});
  });

  QuizCubit build() => QuizCubit(
    conversationRepository: conversationRepository,
    studyRepository: studyRepository,
    pathRepository: pathRepository,
  );

  blocTest<QuizCubit, QuizState>(
    'writes the quiz and starts at the first question',
    build: build,
    act: (cubit) => cubit.start('c-1'),
    expect: () => [
      const QuizState.loading(),
      const QuizState.answering(quiz: quiz, answers: []),
    ],
  );

  blocTest<QuizCubit, QuizState>(
    'shows the failure when the quiz can not be written',
    setUp: () => when(
      () => conversationRepository.generateQuiz('c-1'),
    ).thenThrow(const QuestionException(QuestionFailure.network)),
    build: build,
    act: (cubit) => cubit.start('c-1'),
    expect: () => [
      const QuizState.loading(),
      const QuizState.failure(QuestionFailure.network),
    ],
    errors: () => [isA<QuestionException>()],
  );

  blocTest<QuizCubit, QuizState>(
    'the first pick counts, and next waits for one',
    build: build,
    seed: () => const QuizState.answering(quiz: quiz, answers: []),
    act: (cubit) async {
      await cubit.next();
      cubit
        ..select(1)
        ..select(0);
      await cubit.next();
    },
    expect: () => [
      const QuizState.answering(quiz: quiz, answers: [], selected: 1),
      const QuizState.answering(quiz: quiz, answers: [1]),
    ],
  );

  blocTest<QuizCubit, QuizState>(
    'finishing stores the result with the conversation interest',
    build: build,
    act: (cubit) async {
      await cubit.start('c-1');
      cubit.select(0);
      await cubit.next();
      cubit.select(0);
      await cubit.next();
    },
    skip: 4,
    expect: () => [
      const QuizState.answering(quiz: quiz, answers: [0], selected: 0),
      const QuizState.finished(quiz: quiz, answers: [0, 0]),
    ],
    verify: (cubit) {
      expect((cubit.state as QuizFinished).correctCount, 1);
      verify(
        () => studyRepository.saveQuizResult(
          quiz: quiz,
          answers: [0, 0],
          conversationId: 'c-1',
          interest: UserInterest.music,
          level: thread.conversation.level,
        ),
      ).called(1);
    },
  );

  blocTest<QuizCubit, QuizState>(
    "finishing a path step's quiz shows what it did for the path",
    setUp: () =>
        when(
          () => pathRepository.recordQuiz(
            conversationId: 'c-1',
            correctCount: 1,
            questionCount: 2,
          ),
        ).thenAnswer(
          (_) async => (passed: false, nextStep: null, isPathComplete: false),
        ),
    build: build,
    act: (cubit) async {
      await cubit.start('c-1');
      cubit.select(0);
      await cubit.next();
      cubit.select(0);
      await cubit.next();
    },
    verify: (cubit) => expect(
      cubit.state,
      const QuizState.finished(
        quiz: quiz,
        answers: [0, 0],
        pathOutcome: (passed: false, nextStep: null, isPathComplete: false),
      ),
    ),
  );

  group('spoken questions', () {
    final Quiz spoken = quiz.copyWith(
      questions: [
        for (final QuizQuestion question in quiz.questions)
          question.copyWith(isSpoken: true),
      ],
    );

    blocTest<QuizCubit, QuizState>(
      'said well enough picks the right answer',
      build: build,
      seed: () => QuizState.answering(quiz: spoken, answers: const []),
      act: (cubit) => cubit
        ..answerSpoken(PronunciationRating.close)
        // The first rating counts.
        ..answerSpoken(PronunciationRating.tryAgain),
      expect: () => [
        QuizState.answering(quiz: spoken, answers: const [], selected: 0),
      ],
    );

    blocTest<QuizCubit, QuizState>(
      'try again misses it',
      build: build,
      seed: () => QuizState.answering(quiz: spoken, answers: const []),
      act: (cubit) => cubit.answerSpoken(PronunciationRating.tryAgain),
      expect: () => [
        QuizState.answering(
          quiz: spoken,
          answers: const [],
          selected: missedSpoken,
        ),
      ],
    );

    blocTest<QuizCubit, QuizState>(
      'a missed spoken answer scores as wrong',
      build: build,
      seed: () =>
          QuizState.answering(quiz: spoken, answers: const [0], selected: -1),
      act: (cubit) => cubit.next(),
      verify: (cubit) => expect((cubit.state as QuizFinished).correctCount, 1),
    );

    blocTest<QuizCubit, QuizState>(
      'only spoken questions take a spoken answer',
      build: build,
      seed: () => const QuizState.answering(quiz: quiz, answers: []),
      act: (cubit) => cubit.answerSpoken(PronunciationRating.good),
      expect: () => <QuizState>[],
    );

    blocTest<QuizCubit, QuizState>(
      "can't speak turns this and the later ones into picks",
      build: build,
      seed: () => QuizState.answering(quiz: spoken, answers: const [0]),
      act: (cubit) => cubit.cantSpeak(),
      verify: (cubit) {
        final Quiz quiz = (cubit.state as QuizAnswering).quiz;
        expect(quiz.questions.map((q) => q.isSpoken), [true, false]);
      },
    );
  });

  test('the answering state knows its question', () {
    const answering = QuizAnswering(quiz: quiz, answers: [0]);

    expect(answering.index, 1);
    expect(answering.question.question, 'Two?');
    expect(answering.isLast, isTrue);
    expect(answering.isRevealed, isFalse);
  });
}
