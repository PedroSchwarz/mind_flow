import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockPathRepository extends Mock implements PathRepository {}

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
  late _MockStudyRepository studyRepository;
  late _MockPathRepository pathRepository;
  late BehaviorSubject<User?> users;
  late BehaviorSubject<List<ConversationSummary>> lessons;

  /// The suggestion per interest; `null` stands for any interest.
  late Map<UserInterest?, BehaviorSubject<LevelRecommendation?>>
  recommendations;

  setUp(() {
    userRepository = _MockUserRepository();
    conversationRepository = _MockConversationRepository();
    studyRepository = _MockStudyRepository();
    pathRepository = _MockPathRepository();
    // Silent unless a test adds paths, so the other expectations hold.
    when(
      () => pathRepository.watchAll(),
    ).thenAnswer((_) => const Stream.empty());
    users = BehaviorSubject.seeded(user);
    lessons = BehaviorSubject.seeded([lesson]);
    recommendations = {
      for (final UserInterest? interest in [null, ...UserInterest.builtIns])
        interest: BehaviorSubject.seeded(null),
    };
    when(
      () => studyRepository.watchLevelRecommendation(
        interest: any(named: 'interest'),
      ),
    ).thenAnswer(
      (invocation) =>
          recommendations[invocation.namedArguments[#interest]]!.stream,
    );
    when(() => userRepository.currentUser).thenAnswer((_) => users.value);
    when(() => userRepository.user).thenAnswer((_) => users.stream);
    when(
      () => conversationRepository.watchLessons(),
    ).thenAnswer((_) => lessons.stream);
  });

  tearDown(() async {
    await users.close();
    await lessons.close();
    for (final BehaviorSubject<LevelRecommendation?> subject
        in recommendations.values) {
      await subject.close();
    }
  });

  LearnCubit buildCubit() => LearnCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
    studyRepository: studyRepository,
    pathRepository: pathRepository,
  );

  const LevelRecommendation stepUp = (
    level: LearningLevel.expert,
    change: LevelChange.stepUp,
    basedOn: LearningLevel.student,
    accuracy: 0.9,
    quizCount: 3,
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

    test('an attachment can stand in for the topic, not for a path', () {
      final photo = Attachment(
        bytes: Uint8List.fromList([1]),
        mimeType: 'image/jpeg',
        name: 'photo.jpg',
        language: 'en',
      );
      final LearnState attached = idle.copyWith(attachment: photo);

      expect(attached.canStart, isTrue);
      expect(attached.lesson.attachment, photo);
      // Paths are planned from a goal in words.
      expect(attached.copyWith(topic: 'Birds').canPlanPath, isFalse);
      expect(idle.copyWith(topic: 'Birds').canPlanPath, isTrue);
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
      idle.copyWith(
        interest: UserInterest.food,
        level: LearningLevel.expert,
        isLevelChosen: true,
      ),
    ],
  );

  blocTest<LearnCubit, LearnState>(
    'load follows the learning paths',
    setUp: () => when(() => pathRepository.watchAll()).thenAnswer(
      (_) => Stream.value([
        LearningPath(
          id: 'p-1',
          goal: 'Jazz',
          title: 'Jazz basics',
          summary: 'From swing to bebop.',
          interest: UserInterest.music,
          level: LearningLevel.beginner,
          createdAt: DateTime(2026),
          steps: const [
            PathStep(id: 's-1', title: 'Swing', objective: 'Hear it.'),
          ],
        ),
      ]),
    ),
    build: buildCubit,
    act: (cubit) => cubit.load(),
    verify: (cubit) => expect(cubit.state.paths?.single.title, 'Jazz basics'),
  );

  test('the topic is also the goal of a learning path', () {
    expect(
      idle
          .copyWith(
            topic: ' Jazz ',
            interest: UserInterest.music,
            level: LearningLevel.expert,
          )
          .path,
      (
        goal: 'Jazz',
        interest: UserInterest.music,
        level: LearningLevel.expert,
        practiceLanguage: null,
      ),
    );
  });

  group('level suggestion', () {
    blocTest<LearnCubit, LearnState>(
      'sets the level until the learner picks one',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        recommendations[null]!.add(stepUp);
      },
      skip: 2,
      expect: () => [
        loaded.copyWith(recommendation: stepUp, level: LearningLevel.expert),
      ],
    );

    blocTest<LearnCubit, LearnState>(
      "keeps the learner's own pick",
      build: buildCubit,
      act: (cubit) async {
        cubit
          ..load()
          ..levelChanged(LearningLevel.beginner);
        await Future<void>.delayed(Duration.zero);
        recommendations[null]!.add(stepUp);
      },
      verify: (cubit) {
        expect(cubit.state.level, LearningLevel.beginner);
        expect(cubit.state.recommendation, stepUp);
      },
    );

    blocTest<LearnCubit, LearnState>(
      'using it goes back to following it',
      build: buildCubit,
      seed: () => idle.copyWith(
        recommendation: stepUp,
        level: LearningLevel.beginner,
        isLevelChosen: true,
      ),
      act: (cubit) => cubit.useRecommendedLevel(),
      expect: () => [
        idle.copyWith(recommendation: stepUp, level: LearningLevel.expert),
      ],
    );

    blocTest<LearnCubit, LearnState>(
      "follows the selected interest's suggestion, or the default without one",
      setUp: () => recommendations[null]!.add(stepUp),
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.food);
        await Future<void>.delayed(Duration.zero);
      },
      verify: (cubit) {
        expect(cubit.state.interest, UserInterest.food);
        expect(cubit.state.recommendation, isNull);
        expect(cubit.state.level, LearnState.defaultLevel);
      },
    );
  });

  group('deleteLesson', () {
    blocTest<LearnCubit, LearnState>(
      'removes the row right away and deletes it later',
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) => cubit.deleteLesson(lesson),
      expect: () => [idle.copyWith(lessons: [])],
      verify: (_) => verify(() => conversationRepository.deleteLater('c-1')),
    );

    test('undo asks the repository to bring the row back', () {
      buildCubit().undoDeleteLesson(lesson);

      verify(() => conversationRepository.undoDelete('c-1')).called(1);
    });
  });
}
