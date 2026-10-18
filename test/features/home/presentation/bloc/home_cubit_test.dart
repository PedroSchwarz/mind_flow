import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockQuestionRepository extends Mock implements QuestionRepository {}

void main() {
  late _MockQuestionRepository repository;

  setUp(() {
    repository = _MockQuestionRepository();
  });

  HomeCubit buildCubit() => HomeCubit(questionRepository: repository);

  test('initial state is idle with an empty question', () {
    expect(
      buildCubit().state,
      const HomeState(status: HomeStatus.initial, question: ''),
    );
  });

  group('canSubmit', () {
    test('is false for a blank question', () {
      expect(
        const HomeState(status: HomeStatus.initial, question: '  ').canSubmit,
        isFalse,
      );
    });

    test('is false while loading', () {
      expect(
        const HomeState(status: HomeStatus.loading, question: 'Q').canSubmit,
        isFalse,
      );
    });

    test('is true for a non-blank question when idle', () {
      expect(
        const HomeState(status: HomeStatus.success, question: 'Q').canSubmit,
        isTrue,
      );
    });
  });

  group('questionChanged', () {
    blocTest<HomeCubit, HomeState>(
      'updates the question',
      build: buildCubit,
      act: (cubit) => cubit.questionChanged('Q'),
      expect: () => const [
        HomeState(status: HomeStatus.initial, question: 'Q'),
      ],
    );
  });

  group('submit', () {
    blocTest<HomeCubit, HomeState>(
      'does nothing when the question is blank',
      build: buildCubit,
      seed: () => const HomeState(status: HomeStatus.initial, question: '   '),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(() => repository.generateAnswer(any())),
    );

    blocTest<HomeCubit, HomeState>(
      'sends the trimmed question and emits loading then success',
      setUp: () {
        when(
          () => repository.generateAnswer('Q'),
        ).thenAnswer((_) async => '365');
      },
      build: buildCubit,
      seed: () => const HomeState(status: HomeStatus.initial, question: ' Q '),
      act: (cubit) => cubit.submit(),
      expect: () => const [
        HomeState(status: HomeStatus.loading, question: ' Q '),
        HomeState(status: HomeStatus.success, question: ' Q ', answer: '365'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'emits the failure reported by the repository',
      setUp: () {
        when(
          () => repository.generateAnswer('Q'),
        ).thenThrow(const QuestionException(QuestionFailure.quotaExceeded));
      },
      build: buildCubit,
      seed: () => const HomeState(status: HomeStatus.initial, question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => const [
        HomeState(status: HomeStatus.loading, question: 'Q'),
        HomeState(
          status: HomeStatus.failure,
          question: 'Q',
          failure: QuestionFailure.quotaExceeded,
        ),
      ],
      errors: () => [isA<QuestionException>()],
    );

    blocTest<HomeCubit, HomeState>(
      'emits an unknown failure for unexpected exceptions',
      setUp: () {
        when(() => repository.generateAnswer('Q')).thenThrow(Exception('boom'));
      },
      build: buildCubit,
      seed: () => const HomeState(status: HomeStatus.initial, question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => const [
        HomeState(status: HomeStatus.loading, question: 'Q'),
        HomeState(
          status: HomeStatus.failure,
          question: 'Q',
          failure: QuestionFailure.unknown,
        ),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'clears a previous failure and replaces the answer on success',
      setUp: () {
        when(
          () => repository.generateAnswer('Q'),
        ).thenAnswer((_) async => 'new');
      },
      build: buildCubit,
      seed: () => const HomeState(
        status: HomeStatus.failure,
        question: 'Q',
        answer: 'old',
        failure: QuestionFailure.network,
      ),
      act: (cubit) => cubit.submit(),
      expect: () => const [
        HomeState(status: HomeStatus.loading, question: 'Q', answer: 'old'),
        HomeState(status: HomeStatus.success, question: 'Q', answer: 'new'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'ignores submit while already loading',
      build: buildCubit,
      seed: () => const HomeState(status: HomeStatus.loading, question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(() => repository.generateAnswer(any())),
    );
  });
}
