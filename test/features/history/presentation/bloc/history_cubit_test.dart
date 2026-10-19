import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  const user = User(
    id: 'id-1',
    username: 'John',
    interests: {UserInterest.music, UserInterest.food},
  );

  ConversationSummary summary(
    String id,
    UserInterest interest,
    DateTime lastActivityAt,
  ) {
    return ConversationSummary(
      conversation: Conversation(
        id: id,
        interest: interest,
        question: 'Q$id',
        answer: 'A$id',
        createdAt: DateTime(2026),
      ),
      followUpCount: 0,
      lastActivityAt: lastActivityAt,
    );
  }

  final ConversationSummary musicTalk = summary(
    'c-1',
    UserInterest.music,
    DateTime(2026, 3, 2, 9),
  );
  final ConversationSummary foodTalk = summary(
    'c-2',
    UserInterest.food,
    DateTime(2026, 3, 2, 18),
  );

  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late BehaviorSubject<User?> users;

  /// Fake database: rows per filter (`null` = every interest).
  late Map<UserInterest?, BehaviorSubject<List<ConversationSummary>>> rows;

  setUp(() {
    userRepository = _MockUserRepository();
    conversationRepository = _MockConversationRepository();
    users = BehaviorSubject<User?>.seeded(user);
    rows = {
      null: BehaviorSubject.seeded([foodTalk, musicTalk]),
      UserInterest.music: BehaviorSubject.seeded([musicTalk]),
      UserInterest.food: BehaviorSubject.seeded([foodTalk]),
    };
    when(() => userRepository.currentUser).thenAnswer((_) => users.value);
    when(() => userRepository.user).thenAnswer((_) => users.stream);
    when(
      () => conversationRepository.watchAll(interest: any(named: 'interest')),
    ).thenAnswer(
      (invocation) =>
          rows[invocation.namedArguments[#interest]]?.stream ??
          Stream.value(const []),
    );
    when(() => conversationRepository.delete(any())).thenAnswer((_) async {});
  });

  tearDown(() async {
    await users.close();
    for (final BehaviorSubject<List<ConversationSummary>> subject
        in rows.values) {
      await subject.close();
    }
  });

  HistoryCubit build() => HistoryCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
  );

  const idle = HistoryState(user: user);

  test('starts with the current user and nothing loaded', () {
    expect(build().state, idle);
  });

  blocTest<HistoryCubit, HistoryState>(
    'load lists every conversation',
    build: build,
    act: (cubit) => cubit.load(),
    // Bloc never skips the first emit, even when it equals the state.
    expect: () => [
      idle,
      idle.copyWith(conversations: [foodTalk, musicTalk]),
    ],
  );

  blocTest<HistoryCubit, HistoryState>(
    'selecting an interest reloads only its conversations',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      cubit.toggleInterest(UserInterest.music);
    },
    expect: () => [
      idle,
      idle.copyWith(conversations: [foodTalk, musicTalk]),
      idle.copyWith(selectedInterest: UserInterest.music),
      idle.copyWith(
        selectedInterest: UserInterest.music,
        conversations: [musicTalk],
      ),
    ],
  );

  blocTest<HistoryCubit, HistoryState>(
    'selecting the selected interest again clears the filter',
    build: build,
    seed: () => idle.copyWith(
      selectedInterest: UserInterest.music,
      conversations: [musicTalk],
    ),
    act: (cubit) => cubit.toggleInterest(UserInterest.music),
    expect: () => [
      idle,
      idle.copyWith(conversations: [foodTalk, musicTalk]),
    ],
  );

  blocTest<HistoryCubit, HistoryState>(
    'drops the filter when the user removes that interest',
    build: build,
    seed: () => idle.copyWith(
      selectedInterest: UserInterest.music,
      conversations: [musicTalk],
    ),
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      users.add(user.copyWith(interests: {UserInterest.food}));
    },
    expect: () => [
      HistoryState(user: user.copyWith(interests: {UserInterest.food})),
      HistoryState(
        user: user.copyWith(interests: {UserInterest.food}),
        conversations: [foodTalk, musicTalk],
      ),
    ],
  );

  blocTest<HistoryCubit, HistoryState>(
    'delete removes the row before the database confirms',
    build: build,
    seed: () => idle.copyWith(conversations: [foodTalk, musicTalk]),
    act: (cubit) => cubit.delete(foodTalk),
    expect: () => [
      idle.copyWith(conversations: [musicTalk]),
    ],
    verify: (_) => verify(() => conversationRepository.delete('c-2')).called(1),
  );

  blocTest<HistoryCubit, HistoryState>(
    'a failed delete brings the row back',
    setUp: () => when(
      () => conversationRepository.delete(any()),
    ).thenThrow(Exception('locked')),
    build: build,
    seed: () => idle.copyWith(conversations: [foodTalk, musicTalk]),
    act: (cubit) => cubit.delete(foodTalk),
    expect: () => [
      idle.copyWith(conversations: [musicTalk]),
      idle.copyWith(conversations: [foodTalk, musicTalk]),
    ],
    errors: () => [isA<Exception>()],
  );

  group('days', () {
    test('is empty until the conversations are loaded', () {
      expect(idle.days, isEmpty);
    });

    test('groups by the local day of the last activity, in order', () {
      final ConversationSummary older = summary(
        'c-3',
        UserInterest.music,
        DateTime(2026, 2, 27, 23, 59),
      );
      final HistoryState state = idle.copyWith(
        conversations: [foodTalk, musicTalk, older],
      );

      // Records compare their lists by identity: compare the contents.
      expect(
        [
          for (final HistoryDay(:day, :conversations) in state.days)
            (day, conversations.map((c) => c.conversation.id).join(',')),
        ],
        [(DateTime(2026, 3, 2), 'c-2,c-1'), (DateTime(2026, 2, 27), 'c-3')],
      );
    });
  });
}
