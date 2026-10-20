import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_interests_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
  );
  const initial = EditInterestsState(
    saved: {UserInterest.music, UserInterest.food},
    interests: {UserInterest.music, UserInterest.food},
  );

  late _MockUserRepository repository;

  setUpAll(() => registerFallbackValue(<UserInterest>{}));

  setUp(() {
    repository = _MockUserRepository();
    when(() => repository.currentUser).thenReturn(user);
    when(
      () => repository.update(interests: any(named: 'interests')),
    ).thenAnswer(
      (invocation) async => user.copyWith(
        interests: invocation.namedArguments[#interests] as Set<UserInterest>,
      ),
    );
  });

  EditInterestsCubit build() => EditInterestsCubit(userRepository: repository);

  test('starts with the stored interests and nothing to save', () {
    final EditInterestsCubit cubit = build();
    expect(cubit.state, initial);
    expect(cubit.state.canSave, isFalse);
  });

  blocTest<EditInterestsCubit, EditInterestsState>(
    'toggling adds and removes an interest',
    build: build,
    act: (cubit) => cubit
      ..toggleInterest(UserInterest.gaming)
      ..toggleInterest(UserInterest.music),
    expect: () => [
      initial.copyWith(
        interests: {UserInterest.music, UserInterest.food, UserInterest.gaming},
      ),
      initial.copyWith(interests: {UserInterest.food, UserInterest.gaming}),
    ],
  );

  blocTest<EditInterestsCubit, EditInterestsState>(
    'select all selects every interest',
    build: build,
    act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
    expect: () => [initial.copyWith(interests: UserInterest.builtIns.toSet())],
  );

  blocTest<EditInterestsCubit, EditInterestsState>(
    'forgets a deleted topic, as saved too, so it is no change',
    build: build,
    seed: () => initial.copyWith(
      saved: {UserInterest.music, const UserInterest('chess')},
      interests: {UserInterest.music, const UserInterest('chess')},
    ),
    act: (cubit) => cubit.forgetInterest(const UserInterest('chess')),
    expect: () => [
      initial.copyWith(
        saved: {UserInterest.music},
        interests: {UserInterest.music},
      ),
    ],
  );

  blocTest<EditInterestsCubit, EditInterestsState>(
    'saves only the interests',
    build: build,
    seed: () => initial.copyWith(interests: {UserInterest.gaming}),
    act: (cubit) => cubit.save(),
    expect: () => [
      initial.copyWith(interests: {UserInterest.gaming}, isSaving: true),
      const EditInterestsState(
        saved: {UserInterest.gaming},
        interests: {UserInterest.gaming},
        isSaved: true,
      ),
    ],
    verify: (_) => verify(
      () => repository.update(interests: {UserInterest.gaming}),
    ).called(1),
  );

  blocTest<EditInterestsCubit, EditInterestsState>(
    'no interest is an error and saves nothing',
    build: build,
    seed: () => initial.copyWith(interests: const {}),
    act: (cubit) => cubit.save(),
    expect: () => [
      initial.copyWith(interests: const {}, error: EditInterestsError.empty),
    ],
    verify: (_) => verifyNever(
      () => repository.update(interests: any(named: 'interests')),
    ),
  );

  blocTest<EditInterestsCubit, EditInterestsState>(
    'a failed save keeps the selection and shows the error',
    setUp: () => when(
      () => repository.update(interests: any(named: 'interests')),
    ).thenThrow(Exception('disk full')),
    build: build,
    seed: () => initial.copyWith(interests: {UserInterest.gaming}),
    act: (cubit) => cubit.save(),
    expect: () => [
      initial.copyWith(interests: {UserInterest.gaming}, isSaving: true),
      initial.copyWith(
        interests: {UserInterest.gaming},
        error: EditInterestsError.saveFailed,
      ),
    ],
    errors: () => [isA<Exception>()],
  );
}
