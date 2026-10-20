import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_username_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music},
  );
  const initial = EditUsernameState(saved: 'John', username: 'John');

  late _MockUserRepository repository;

  setUp(() {
    repository = _MockUserRepository();
    when(() => repository.currentUser).thenReturn(user);
    when(
      () => repository.update(username: any(named: 'username')),
    ).thenAnswer((_) async => user.copyWith(username: 'Jane'));
  });

  EditUsernameCubit build() => EditUsernameCubit(userRepository: repository);

  test('starts with the stored username and nothing to save', () {
    final EditUsernameCubit cubit = build();
    expect(cubit.state, initial);
    expect(cubit.state.canSave, isFalse);
  });

  test('the same name with spaces around is not a change', () {
    expect(initial.copyWith(username: ' John ').canSave, isFalse);
  });

  blocTest<EditUsernameCubit, EditUsernameState>(
    'saves the trimmed username',
    build: build,
    act: (cubit) async {
      cubit.usernameChanged(' Jane ');
      await cubit.save();
    },
    expect: () => [
      initial.copyWith(username: ' Jane '),
      initial.copyWith(username: ' Jane ', isSaving: true),
      const EditUsernameState(saved: 'Jane', username: 'Jane', isSaved: true),
    ],
    verify: (_) =>
        verify(() => repository.update(username: ' Jane ')).called(1),
  );

  blocTest<EditUsernameCubit, EditUsernameState>(
    'an empty username is an error and saves nothing',
    build: build,
    seed: () => initial.copyWith(username: '  '),
    act: (cubit) => cubit.save(),
    expect: () => [
      initial.copyWith(username: '  ', error: EditUsernameError.empty),
    ],
    verify: (_) =>
        verifyNever(() => repository.update(username: any(named: 'username'))),
  );

  blocTest<EditUsernameCubit, EditUsernameState>(
    'typing clears the error',
    build: build,
    seed: () => initial.copyWith(username: '', error: EditUsernameError.empty),
    act: (cubit) => cubit.usernameChanged('J'),
    expect: () => [initial.copyWith(username: 'J')],
  );

  blocTest<EditUsernameCubit, EditUsernameState>(
    'a failed save keeps the text and shows the error',
    setUp: () => when(
      () => repository.update(username: any(named: 'username')),
    ).thenThrow(Exception('disk full')),
    build: build,
    seed: () => initial.copyWith(username: 'Jane'),
    act: (cubit) => cubit.save(),
    expect: () => [
      initial.copyWith(username: 'Jane', isSaving: true),
      initial.copyWith(username: 'Jane', error: EditUsernameError.saveFailed),
    ],
    errors: () => [isA<Exception>()],
  );
}
