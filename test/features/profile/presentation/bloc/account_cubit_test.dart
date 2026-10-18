import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:ai_app/features/profile/presentation/bloc/account_cubit.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late BehaviorSubject<int> count;

  setUp(() {
    userRepository = _MockUserRepository();
    conversationRepository = _MockConversationRepository();
    count = BehaviorSubject.seeded(3);
    when(
      () => conversationRepository.watchCount(),
    ).thenAnswer((_) => count.stream);
    when(() => conversationRepository.clear()).thenAnswer((_) async {});
    when(() => userRepository.clear()).thenAnswer((_) async {});
  });

  tearDown(() => count.close());

  AccountCubit build() => AccountCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
  );

  const loaded = AccountState(conversationCount: 3);

  blocTest<AccountCubit, AccountState>(
    'load follows the conversation count',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      count.add(0);
    },
    expect: () => [loaded, loaded.copyWith(conversationCount: 0)],
  );

  test('history can only be cleared when there is some', () {
    expect(const AccountState().canClearHistory, isFalse);
    expect(loaded.copyWith(conversationCount: 0).canClearHistory, isFalse);
    expect(loaded.canClearHistory, isTrue);
    expect(
      loaded.copyWith(status: AccountStatus.loggingOut).canClearHistory,
      isFalse,
    );
  });

  blocTest<AccountCubit, AccountState>(
    'clearHistory deletes the conversations and keeps the user',
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.clearHistory(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.clearingHistory),
      loaded.copyWith(status: AccountStatus.historyCleared),
    ],
    verify: (_) {
      verify(() => conversationRepository.clear()).called(1);
      verifyNever(() => userRepository.clear());
    },
  );

  blocTest<AccountCubit, AccountState>(
    'a failed clear reports it',
    setUp: () => when(
      () => conversationRepository.clear(),
    ).thenThrow(Exception('locked')),
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.clearHistory(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.clearingHistory),
      loaded.copyWith(status: AccountStatus.clearHistoryFailed),
    ],
    errors: () => [isA<Exception>()],
  );

  blocTest<AccountCubit, AccountState>(
    'logout deletes the conversations, then the user',
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.logout(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.loggingOut),
      loaded.copyWith(status: AccountStatus.loggedOut),
    ],
    verify: (_) => verifyInOrder([
      () => conversationRepository.clear(),
      () => userRepository.clear(),
    ]),
  );

  blocTest<AccountCubit, AccountState>(
    'a failed logout keeps the user signed in',
    setUp: () => when(
      () => conversationRepository.clear(),
    ).thenThrow(Exception('locked')),
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.logout(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.loggingOut),
      loaded.copyWith(status: AccountStatus.logoutFailed),
    ],
    errors: () => [isA<Exception>()],
    verify: (_) => verifyNever(() => userRepository.clear()),
  );

  blocTest<AccountCubit, AccountState>(
    'ignores actions while one is running',
    build: build,
    seed: () => loaded.copyWith(status: AccountStatus.loggingOut),
    act: (cubit) async {
      await cubit.clearHistory();
      await cubit.logout();
    },
    expect: () => <AccountState>[],
  );
}
