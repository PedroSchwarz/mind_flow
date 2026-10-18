import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockQuestionRepository extends Mock implements QuestionRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
  );

  const idle = HomeState(
    status: HomeStatus.initial,
    question: '',
    user: user,
    selectedInterests: {},
  );

  late _MockUserRepository userRepository;
  late _MockQuestionRepository questionRepository;
  late BehaviorSubject<User?> users;

  setUpAll(() => registerFallbackValue(<UserInterest>{}));

  setUp(() {
    userRepository = _MockUserRepository();
    questionRepository = _MockQuestionRepository();
    users = BehaviorSubject<User?>.seeded(user);
    when(() => userRepository.currentUser).thenAnswer((_) => users.value);
    when(() => userRepository.user).thenAnswer((_) => users.stream);
  });

  tearDown(() => users.close());

  HomeCubit buildCubit() => HomeCubit(
    userRepository: userRepository,
    questionRepository: questionRepository,
  );

  void stubAnswer(Future<String> Function() answer) {
    when(
      () => questionRepository.generateAnswer(
        any(),
        interests: any(named: 'interests'),
      ),
    ).thenAnswer((_) => answer());
  }

  test('starts with the current user', () {
    expect(buildCubit().state, idle);
  });

  test('starts with no interests when there is no user', () {
    users.add(null);
    final HomeState state = buildCubit().state;

    expect(state.user, isNull);
    expect(state.userInterests, isEmpty);
  });

  group('user changes', () {
    blocTest<HomeCubit, HomeState>(
      'follows user changes and drops selections the user lost',
      build: buildCubit,
      seed: () => idle.copyWith(
        selectedInterests: {UserInterest.music, UserInterest.food},
      ),
      act: (_) => users.add(
        user.copyWith(
          username: 'Jane',
          interests: {UserInterest.music, UserInterest.gaming},
        ),
      ),
      expect: () => [
        idle.copyWith(
          user: user.copyWith(
            username: 'Jane',
            interests: {UserInterest.music, UserInterest.gaming},
          ),
          selectedInterests: {UserInterest.music},
        ),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'clears everything when the user is removed',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterests: {UserInterest.music}),
      act: (_) => users.add(null),
      expect: () => [idle.copyWith(user: null)],
    );
  });

  group('interest filters', () {
    blocTest<HomeCubit, HomeState>(
      'toggles an interest on and off',
      build: buildCubit,
      act: (cubit) => cubit
        ..toggleInterest(UserInterest.music)
        ..toggleInterest(UserInterest.music),
      expect: () => [
        idle.copyWith(selectedInterests: {UserInterest.music}),
        idle,
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'clears the selection',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterests: {UserInterest.food}),
      act: (cubit) => cubit.clearInterests(),
      expect: () => [idle],
    );
  });

  group('canSubmit', () {
    test('is false for a blank question', () {
      expect(idle.copyWith(question: '  ').canSubmit, isFalse);
    });

    test('is false while loading', () {
      expect(
        idle.copyWith(status: HomeStatus.loading, question: 'Q').canSubmit,
        isFalse,
      );
    });

    test('is true for a non-blank question when idle', () {
      expect(
        idle.copyWith(status: HomeStatus.success, question: 'Q').canSubmit,
        isTrue,
      );
    });
  });

  group('questionChanged', () {
    blocTest<HomeCubit, HomeState>(
      'updates the question',
      build: buildCubit,
      act: (cubit) => cubit.questionChanged('Q'),
      expect: () => [idle.copyWith(question: 'Q')],
    );
  });

  group('submit', () {
    blocTest<HomeCubit, HomeState>(
      'does nothing when the question is blank',
      build: buildCubit,
      seed: () => idle.copyWith(question: '   '),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(
        () => questionRepository.generateAnswer(
          any(),
          interests: any(named: 'interests'),
        ),
      ),
    );

    blocTest<HomeCubit, HomeState>(
      'sends the trimmed question with the selected interests',
      setUp: () => stubAnswer(() async => '365'),
      build: buildCubit,
      seed: () => idle.copyWith(
        question: ' Q ',
        selectedInterests: {UserInterest.music},
      ),
      act: (cubit) => cubit.submit(),
      expect: () {
        final HomeState ready = idle.copyWith(
          question: ' Q ',
          selectedInterests: {UserInterest.music},
        );
        return [
          ready.copyWith(status: HomeStatus.loading),
          ready.copyWith(status: HomeStatus.success, answer: '365'),
        ];
      },
      verify: (_) => verify(
        () => questionRepository.generateAnswer(
          'Q',
          interests: {UserInterest.music},
        ),
      ).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'emits the failure reported by the repository',
      setUp: () => stubAnswer(
        () async =>
            throw const QuestionException(QuestionFailure.quotaExceeded),
      ),
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', status: HomeStatus.loading),
        idle.copyWith(
          question: 'Q',
          status: HomeStatus.failure,
          failure: QuestionFailure.quotaExceeded,
        ),
      ],
      errors: () => [isA<QuestionException>()],
    );

    blocTest<HomeCubit, HomeState>(
      'emits an unknown failure for unexpected exceptions',
      setUp: () => stubAnswer(() async => throw Exception('boom')),
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', status: HomeStatus.loading),
        idle.copyWith(
          question: 'Q',
          status: HomeStatus.failure,
          failure: QuestionFailure.unknown,
        ),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'clears a previous failure and replaces the answer on success',
      setUp: () => stubAnswer(() async => 'new'),
      build: buildCubit,
      seed: () => idle.copyWith(
        question: 'Q',
        status: HomeStatus.failure,
        answer: 'old',
        failure: QuestionFailure.network,
      ),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', status: HomeStatus.loading, answer: 'old'),
        idle.copyWith(question: 'Q', status: HomeStatus.success, answer: 'new'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'ignores submit while already loading',
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q', status: HomeStatus.loading),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
    );
  });

  test('stops following the user after close', () async {
    final HomeCubit cubit = buildCubit();
    await cubit.close();

    expect(users.hasListener, isFalse);
  });
}
