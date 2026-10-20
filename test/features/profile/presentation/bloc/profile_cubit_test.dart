import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music},
  );

  late _MockUserRepository repository;
  late BehaviorSubject<User?> users;

  setUp(() {
    repository = _MockUserRepository();
    users = BehaviorSubject<User?>.seeded(user);
    when(() => repository.currentUser).thenAnswer((_) => users.value);
    when(() => repository.user).thenAnswer((_) => users.stream);
  });

  tearDown(() => users.close());

  ProfileCubit build() => ProfileCubit(userRepository: repository);

  test('starts with the current user', () {
    expect(build().state, user);
  });

  blocTest<ProfileCubit, User?>(
    'follows the user after load',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      users
        ..add(user.copyWith(username: 'Jane'))
        ..add(null);
    },
    // Bloc never skips the first emit, even when it equals the state.
    expect: () => [user, user.copyWith(username: 'Jane'), null],
  );
}
