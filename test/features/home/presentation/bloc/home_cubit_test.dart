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

  test('initial state is HomeState.initial', () {
    expect(buildCubit().state, const HomeState.initial());
  });

  group('submit', () {
    blocTest<HomeCubit, HomeState>(
      'does nothing when the question is blank',
      build: buildCubit,
      act: (cubit) => cubit.submit('   '),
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
      act: (cubit) => cubit.submit('  Q  '),
      expect: () => const [
        HomeState.loading(),
        HomeState.success(answer: '365'),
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
      act: (cubit) => cubit.submit('Q'),
      expect: () => const [
        HomeState.loading(),
        HomeState.failure(failure: QuestionFailure.quotaExceeded),
      ],
      errors: () => [isA<QuestionException>()],
    );

    blocTest<HomeCubit, HomeState>(
      'emits an unknown failure for unexpected exceptions',
      setUp: () {
        when(() => repository.generateAnswer('Q')).thenThrow(Exception('boom'));
      },
      build: buildCubit,
      act: (cubit) => cubit.submit('Q'),
      expect: () => const [
        HomeState.loading(),
        HomeState.failure(failure: QuestionFailure.unknown),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'replaces a previous answer when submitting again',
      setUp: () {
        when(
          () => repository.generateAnswer('Q'),
        ).thenAnswer((_) async => 'new');
      },
      build: buildCubit,
      seed: () => const HomeState.success(answer: 'old'),
      act: (cubit) => cubit.submit('Q'),
      expect: () => const [
        HomeState.loading(),
        HomeState.success(answer: 'new'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'ignores submit while already loading',
      build: buildCubit,
      seed: () => const HomeState.loading(),
      act: (cubit) => cubit.submit('Q'),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(() => repository.generateAnswer(any())),
    );
  });
}
