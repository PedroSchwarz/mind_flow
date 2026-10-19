import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  const user = User(
    id: 'u-1',
    username: 'Ada',
    interests: {UserInterest.music, UserInterest.food},
  );
  final lesson = ConversationSummary(
    conversation: Conversation(
      id: 'c-1',
      interest: UserInterest.music,
      question: 'Best album?',
      answer: 'Abbey Road',
      createdAt: DateTime(2026),
      level: LearningLevel.beginner,
    ),
    followUpCount: 0,
    lastActivityAt: DateTime(2026),
  );

  const idle = LearnState(user: user, topic: '');
  final LearnState loaded = idle.copyWith(lessons: [lesson]);

  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late BehaviorSubject<User?> users;
  late BehaviorSubject<List<ConversationSummary>> lessons;

  setUp(() {
    userRepository = _MockUserRepository();
    conversationRepository = _MockConversationRepository();
    users = BehaviorSubject.seeded(user);
    lessons = BehaviorSubject.seeded([lesson]);
    when(() => userRepository.currentUser).thenAnswer((_) => users.value);
    when(() => userRepository.user).thenAnswer((_) => users.stream);
    when(
      () => conversationRepository.watchLessons(),
    ).thenAnswer((_) => lessons.stream);
  });

  tearDown(() async {
    await users.close();
    await lessons.close();
  });

  LearnCubit buildCubit() => LearnCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
  );

  test('starts with the current user, the student level and no lessons', () {
    expect(buildCubit().state, idle);
    expect(idle.level, LearningLevel.student);
  });

  blocTest<LearnCubit, LearnState>(
    'load follows the user and the lessons',
    build: buildCubit,
    act: (cubit) => cubit.load(),
    expect: () => [idle, loaded],
  );

  blocTest<LearnCubit, LearnState>(
    'drops the interest when the user no longer has it',
    build: buildCubit,
    seed: () => loaded.copyWith(interest: UserInterest.food),
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      users.add(user.copyWith(interests: {UserInterest.music}));
    },
    expect: () => [
      loaded.copyWith(user: user.copyWith(interests: {UserInterest.music})),
    ],
  );

  blocTest<LearnCubit, LearnState>(
    'selecting the selected interest again clears it',
    build: buildCubit,
    act: (cubit) => cubit
      ..toggleInterest(UserInterest.music)
      ..toggleInterest(UserInterest.music),
    expect: () => [idle.copyWith(interest: UserInterest.music), idle],
  );

  group('lesson', () {
    test('needs a topic', () {
      expect(idle.canStart, isFalse);
      expect(idle.copyWith(topic: '  ').canStart, isFalse);
      expect(idle.copyWith(topic: 'Jazz').canStart, isTrue);
    });

    test('is the trimmed topic with the interest and level', () {
      expect(
        idle
            .copyWith(
              topic: ' Jazz ',
              interest: UserInterest.music,
              level: LearningLevel.expert,
            )
            .lesson,
        const LessonRequest(
          topic: 'Jazz',
          interest: UserInterest.music,
          level: LearningLevel.expert,
        ),
      );
    });
  });

  blocTest<LearnCubit, LearnState>(
    'starting a lesson clears the topic and keeps the interest and level',
    build: buildCubit,
    act: (cubit) => cubit
      ..toggleInterest(UserInterest.food)
      ..levelChanged(LearningLevel.expert)
      ..topicChanged('Bread')
      ..lessonStarted(),
    skip: 3,
    expect: () => [
      idle.copyWith(interest: UserInterest.food, level: LearningLevel.expert),
    ],
  );

  group('deleteLesson', () {
    blocTest<LearnCubit, LearnState>(
      'removes the row right away',
      setUp: () => when(
        () => conversationRepository.delete('c-1'),
      ).thenAnswer((_) async {}),
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) => cubit.deleteLesson(lesson),
      expect: () => [idle.copyWith(lessons: [])],
      verify: (_) => verify(() => conversationRepository.delete('c-1')),
    );

    blocTest<LearnCubit, LearnState>(
      'brings the row back when deleting fails',
      setUp: () => when(
        () => conversationRepository.delete('c-1'),
      ).thenThrow(Exception('disk')),
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) async {
        await cubit.deleteLesson(lesson);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [idle.copyWith(lessons: []), loaded],
      errors: () => [isA<Exception>()],
    );
  });
}
