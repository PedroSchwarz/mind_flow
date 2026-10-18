import 'package:ai_app/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
  );

  const initial = ProfileState(
    user: user,
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
    isSaving: false,
    isSaved: false,
  );

  late _MockUserRepository repository;

  setUp(() {
    repository = _MockUserRepository();
    when(() => repository.currentUser).thenReturn(user);
  });

  ProfileCubit buildCubit() => ProfileCubit(userRepository: repository);

  void stubUpdate(Future<User> Function() result) {
    when(
      () => repository.update(
        username: any(named: 'username'),
        interests: any(named: 'interests'),
      ),
    ).thenAnswer((_) => result());
  }

  test('starts from the current user, with nothing to save', () {
    final ProfileCubit cubit = buildCubit();

    expect(cubit.state, initial);
    expect(cubit.state.canSave, isFalse);
  });

  group('hasChanges', () {
    test('ignores surrounding spaces in the username', () {
      expect(initial.copyWith(username: ' John ').hasChanges, isFalse);
    });

    test('is true for a new username or a different interest set', () {
      expect(initial.copyWith(username: 'Jane').hasChanges, isTrue);
      expect(
        initial.copyWith(interests: {UserInterest.music}).hasChanges,
        isTrue,
      );
      expect(
        initial
            .copyWith(interests: {UserInterest.music, UserInterest.gaming})
            .hasChanges,
        isTrue,
      );
    });
  });

  group('editing', () {
    blocTest<ProfileCubit, ProfileState>(
      'updateUsername stores the raw text and clears the error',
      build: buildCubit,
      seed: () => initial.copyWith(error: ProfileFormError.username),
      act: (cubit) => cubit.updateUsername('Jane '),
      expect: () => [initial.copyWith(username: 'Jane ')],
    );

    blocTest<ProfileCubit, ProfileState>(
      'toggleInterest removes and adds an interest',
      build: buildCubit,
      act: (cubit) => cubit
        ..toggleInterest(UserInterest.food)
        ..toggleInterest(UserInterest.food),
      expect: () => [
        initial.copyWith(interests: {UserInterest.music}),
        initial,
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'selectAllInterests selects every interest',
      build: buildCubit,
      act: (cubit) => cubit.selectAllInterests(),
      expect: () => [initial.copyWith(interests: UserInterest.values.toSet())],
    );
  });

  group('save', () {
    blocTest<ProfileCubit, ProfileState>(
      'does nothing without changes',
      build: buildCubit,
      act: (cubit) => cubit.save(),
      expect: () => const <ProfileState>[],
      verify: (_) => verifyNever(
        () => repository.update(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      ),
    );

    blocTest<ProfileCubit, ProfileState>(
      'rejects a blank username',
      build: buildCubit,
      seed: () => initial.copyWith(username: '  '),
      act: (cubit) => cubit.save(),
      expect: () => [
        initial.copyWith(username: '  ', error: ProfileFormError.username),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'rejects an empty interest set',
      build: buildCubit,
      seed: () => initial.copyWith(interests: {}),
      act: (cubit) => cubit.save(),
      expect: () => [
        initial.copyWith(interests: {}, error: ProfileFormError.interests),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'updates the user and reports it saved',
      setUp: () => stubUpdate(
        () async =>
            user.copyWith(username: 'Jane', interests: {UserInterest.gaming}),
      ),
      build: buildCubit,
      seed: () => initial.copyWith(
        username: ' Jane ',
        interests: {UserInterest.gaming},
      ),
      act: (cubit) => cubit.save(),
      expect: () {
        final ProfileState edited = initial.copyWith(
          username: ' Jane ',
          interests: {UserInterest.gaming},
        );
        return [
          edited.copyWith(isSaving: true),
          edited.copyWith(
            user: user.copyWith(
              username: 'Jane',
              interests: {UserInterest.gaming},
            ),
            username: 'Jane',
            isSaved: true,
          ),
        ];
      },
      verify: (_) => verify(
        () => repository.update(
          username: ' Jane ',
          interests: {UserInterest.gaming},
        ),
      ).called(1),
    );

    blocTest<ProfileCubit, ProfileState>(
      'reports a failed save and keeps the edits',
      setUp: () => stubUpdate(() async => throw Exception('disk full')),
      build: buildCubit,
      seed: () => initial.copyWith(username: 'Jane'),
      act: (cubit) => cubit.save(),
      expect: () => [
        initial.copyWith(username: 'Jane', isSaving: true),
        initial.copyWith(username: 'Jane', error: ProfileFormError.saveFailed),
      ],
      errors: () => [isA<Exception>()],
    );
  });
}
