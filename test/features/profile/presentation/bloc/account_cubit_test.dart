import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/profile/presentation/bloc/account_cubit.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockReminderRepository extends Mock implements ReminderRepository {}

class _MockPathRepository extends Mock implements PathRepository {}

class _MockDailyGoalRepository extends Mock implements DailyGoalRepository {}

class _MockTopicRepository extends Mock implements TopicRepository {}

class _MockBackupRepository extends Mock implements BackupRepository {}

void main() {
  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late _MockStudyRepository studyRepository;
  late _MockReminderRepository reminderRepository;
  late _MockPathRepository pathRepository;
  late _MockDailyGoalRepository dailyGoalRepository;
  late _MockTopicRepository topicRepository;
  late _MockAuthRepository authRepository;
  late _MockBackupRepository backupRepository;
  late BehaviorSubject<int> count;
  late BehaviorSubject<AuthAccount?> account;

  const john = AuthAccount(id: 'uid-1', email: 'john@gmail.com', name: 'John');

  setUp(() {
    userRepository = _MockUserRepository();
    authRepository = _MockAuthRepository();
    account = BehaviorSubject.seeded(null);
    when(() => authRepository.methods).thenReturn(const []);
    when(() => authRepository.account).thenAnswer((_) => account.stream);
    when(() => authRepository.signOut()).thenAnswer((_) async {});
    conversationRepository = _MockConversationRepository();
    studyRepository = _MockStudyRepository();
    reminderRepository = _MockReminderRepository();
    pathRepository = _MockPathRepository();
    dailyGoalRepository = _MockDailyGoalRepository();
    topicRepository = _MockTopicRepository();
    count = BehaviorSubject.seeded(3);
    when(
      () => conversationRepository.watchCount(),
    ).thenAnswer((_) => count.stream);
    when(() => conversationRepository.clear()).thenAnswer((_) async {});
    when(() => studyRepository.clear()).thenAnswer((_) async {});
    when(() => reminderRepository.clear()).thenAnswer((_) async {});
    when(() => pathRepository.clear()).thenAnswer((_) async {});
    when(() => dailyGoalRepository.clear()).thenAnswer((_) async {});
    when(() => topicRepository.clear()).thenAnswer((_) async {});
    when(() => userRepository.clear()).thenAnswer((_) async {});
    backupRepository = _MockBackupRepository();
    when(() => backupRepository.clear()).thenAnswer((_) async {});
    when(() => backupRepository.deleteBackup()).thenAnswer((_) async {});
  });

  tearDown(() async {
    await count.close();
    await account.close();
  });

  AccountCubit build() => AccountCubit(
    userRepository: userRepository,
    authRepository: authRepository,
    conversationRepository: conversationRepository,
    studyRepository: studyRepository,
    reminderRepository: reminderRepository,
    pathRepository: pathRepository,
    dailyGoalRepository: dailyGoalRepository,
    topicRepository: topicRepository,
    backupRepository: backupRepository,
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
      // Cards and quiz results are what was learned: they stay.
      verifyNever(() => studyRepository.clear());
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
    'logout deletes the conversations, study data, paths, topics and reminders, signs out, then deletes the user',
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.logout(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.loggingOut),
      loaded.copyWith(status: AccountStatus.loggedOut),
    ],
    verify: (_) => verifyInOrder([
      // First: nothing backs up over the account's backup meanwhile.
      () => backupRepository.clear(),
      () => conversationRepository.clear(),
      () => studyRepository.clear(),
      () => pathRepository.clear(),
      () => topicRepository.clear(),
      () => reminderRepository.clear(),
      () => dailyGoalRepository.clear(),
      () => authRepository.signOut(),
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

  group('accounts', () {
    const List<SignInMethod> methods = [
      SignInMethod.apple,
      SignInMethod.google,
    ];

    setUp(() => when(() => authRepository.methods).thenReturn(methods));

    blocTest<AccountCubit, AccountState>(
      'offers the methods, and load follows the account',
      build: build,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        account.add(john);
      },
      expect: () => [
        const AccountState(signInMethods: methods, conversationCount: 3),
        const AccountState(
          signInMethods: methods,
          conversationCount: 3,
          account: john,
        ),
      ],
    );

    blocTest<AccountCubit, AccountState>(
      'signIn shows which method is going, then goes back to idle',
      setUp: () => when(
        () => authRepository.signIn(SignInMethod.google),
      ).thenAnswer((_) async => john),
      build: build,
      seed: () => loaded,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      expect: () => [
        loaded.copyWith(
          status: AccountStatus.signingIn,
          signingInWith: SignInMethod.google,
        ),
        loaded,
      ],
    );

    blocTest<AccountCubit, AccountState>(
      'a failed sign-in says why',
      setUp: () => when(
        () => authRepository.signIn(SignInMethod.apple),
      ).thenThrow(const SignInException(SignInFailure.unavailable)),
      build: build,
      seed: () => loaded,
      act: (cubit) => cubit.signIn(SignInMethod.apple),
      expect: () => [
        loaded.copyWith(
          status: AccountStatus.signingIn,
          signingInWith: SignInMethod.apple,
        ),
        loaded.copyWith(
          status: AccountStatus.signInFailed,
          signInFailure: SignInFailure.unavailable,
        ),
      ],
      errors: () => [isA<SignInException>()],
    );
  });

  group('deleteAccount', () {
    final AccountState signedIn = loaded.copyWith(account: john);

    /// Signs in again (stubbed), then deletes the data and the account.
    void deletes({Exception? error}) =>
        when(
          () => authRepository.deleteAccount(
            deleteData: any(named: 'deleteData'),
          ),
        ).thenAnswer((invocation) async {
          if (error != null) throw error;
          final deleteData =
              invocation.namedArguments[#deleteData]!
                  as Future<void> Function();
          await deleteData();
          return true;
        });

    blocTest<AccountCubit, AccountState>(
      'deletes the backup and the account, then clears the device',
      setUp: deletes,
      build: build,
      seed: () => signedIn,
      act: (cubit) => cubit.deleteAccount(),
      expect: () => [
        signedIn.copyWith(status: AccountStatus.deletingAccount),
        signedIn.copyWith(status: AccountStatus.accountDeleted),
      ],
      verify: (_) => verifyInOrder([
        () => backupRepository.deleteBackup(),
        () => backupRepository.clear(),
        () => conversationRepository.clear(),
        () => userRepository.clear(),
      ]),
    );

    blocTest<AccountCubit, AccountState>(
      'backing out of signing in changes nothing',
      setUp: () => when(
        () =>
            authRepository.deleteAccount(deleteData: any(named: 'deleteData')),
      ).thenAnswer((_) async => false),
      build: build,
      seed: () => signedIn,
      act: (cubit) => cubit.deleteAccount(),
      expect: () => [
        signedIn.copyWith(status: AccountStatus.deletingAccount),
        signedIn,
      ],
      verify: (_) {
        verifyNever(() => backupRepository.deleteBackup());
        verifyNever(() => conversationRepository.clear());
      },
    );

    blocTest<AccountCubit, AccountState>(
      'says why it failed and keeps the device data',
      setUp: () => deletes(error: const BackupException(BackupFailure.network)),
      build: build,
      seed: () => signedIn,
      act: (cubit) => cubit.deleteAccount(),
      expect: () => [
        signedIn.copyWith(status: AccountStatus.deletingAccount),
        signedIn.copyWith(
          status: AccountStatus.deleteAccountFailed,
          deleteFailure: DeleteAccountFailure.network,
        ),
      ],
      errors: () => [isA<BackupException>()],
      verify: (_) => verifyNever(() => conversationRepository.clear()),
    );

    blocTest<AccountCubit, AccountState>(
      'confirming with another account says so',
      setUp: () =>
          deletes(error: const SignInException(SignInFailure.wrongAccount)),
      build: build,
      seed: () => signedIn,
      act: (cubit) => cubit.deleteAccount(),
      skip: 1,
      expect: () => [
        signedIn.copyWith(
          status: AccountStatus.deleteAccountFailed,
          deleteFailure: DeleteAccountFailure.wrongAccount,
        ),
      ],
      errors: () => [isA<SignInException>()],
    );
  });
}
