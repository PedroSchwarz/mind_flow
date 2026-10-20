import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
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

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockReminderRepository extends Mock implements ReminderRepository {}

class _MockPathRepository extends Mock implements PathRepository {}

class _MockDailyGoalRepository extends Mock implements DailyGoalRepository {}

class _MockTopicRepository extends Mock implements TopicRepository {}

void main() {
  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late _MockStudyRepository studyRepository;
  late _MockReminderRepository reminderRepository;
  late _MockPathRepository pathRepository;
  late _MockDailyGoalRepository dailyGoalRepository;
  late _MockTopicRepository topicRepository;
  late BehaviorSubject<int> count;

  setUp(() {
    userRepository = _MockUserRepository();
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
  });

  tearDown(() => count.close());

  AccountCubit build() => AccountCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
    studyRepository: studyRepository,
    reminderRepository: reminderRepository,
    pathRepository: pathRepository,
    dailyGoalRepository: dailyGoalRepository,
    topicRepository: topicRepository,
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
    'logout deletes the conversations, study data, paths, topics and reminders, then the user',
    build: build,
    seed: () => loaded,
    act: (cubit) => cubit.logout(),
    expect: () => [
      loaded.copyWith(status: AccountStatus.loggingOut),
      loaded.copyWith(status: AccountStatus.loggedOut),
    ],
    verify: (_) => verifyInOrder([
      () => conversationRepository.clear(),
      () => studyRepository.clear(),
      () => pathRepository.clear(),
      () => topicRepository.clear(),
      () => reminderRepository.clear(),
      () => dailyGoalRepository.clear(),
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
