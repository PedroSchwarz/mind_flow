import 'dart:async';
import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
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

  const idle = HomeState(
    question: '',
    user: user,
    answer: AnswerState.initial(),
  );

  final musicTalk = Conversation(
    id: 'c-1',
    interest: UserInterest.music,
    question: 'Best album?',
    answer: 'Abbey Road',
    createdAt: DateTime(2026),
  );
  final foodTalk = Conversation(
    id: 'c-2',
    interest: UserInterest.food,
    question: 'Best pasta?',
    answer: 'Carbonara',
    createdAt: DateTime(2026, 2),
  );

  final musicThread = ConversationThread(
    conversation: musicTalk,
    replies: const [],
  );
  final ConversationThread musicReplied = musicThread.copyWith(
    replies: [
      ConversationMessage(
        id: 'm-1',
        role: MessageRole.user,
        text: 'Why?',
        createdAt: DateTime(2026, 3),
      ),
      ConversationMessage(
        id: 'm-2',
        role: MessageRole.model,
        text: 'Because.',
        createdAt: DateTime(2026, 3),
      ),
    ],
  );
  final foodThread = ConversationThread(
    conversation: foodTalk,
    replies: const [],
  );

  late _MockUserRepository userRepository;
  late _MockConversationRepository conversationRepository;
  late BehaviorSubject<User?> users;

  /// Fake database: rows per filter (`null` = every interest).
  late Map<UserInterest?, BehaviorSubject<List<Conversation>>> histories;

  /// Fake database: each conversation's thread, by id.
  late Map<String, BehaviorSubject<ConversationThread?>> threads;

  const insights = AnswerInsights(
    takeaways: ['Takeaway'],
    followUps: ['Next?'],
  );

  setUpAll(() {
    registerFallbackValue(UserInterest.music);
    registerFallbackValue(
      Attachment(bytes: Uint8List(0), mimeType: '', name: '', language: ''),
    );
  });

  setUp(() {
    userRepository = _MockUserRepository();
    conversationRepository = _MockConversationRepository();
    users = BehaviorSubject<User?>.seeded(user);
    histories = {
      null: BehaviorSubject.seeded([foodTalk, musicTalk]),
      UserInterest.music: BehaviorSubject.seeded([musicTalk]),
      UserInterest.food: BehaviorSubject.seeded([foodTalk]),
    };
    threads = {
      'c-1': BehaviorSubject.seeded(musicThread),
      'c-2': BehaviorSubject.seeded(foodThread),
    };
    when(() => conversationRepository.watchThread(any())).thenAnswer(
      (invocation) => threads[invocation.positionalArguments.first]!.stream,
    );
    when(() => userRepository.currentUser).thenAnswer((_) => users.value);
    when(() => userRepository.user).thenAnswer((_) => users.stream);
    when(
      () =>
          conversationRepository.watchRecent(interest: any(named: 'interest')),
    ).thenAnswer(
      (invocation) =>
          histories[invocation.namedArguments[#interest]]?.stream ??
          Stream.value(const []),
    );
    when(
      () => conversationRepository.save(
        question: any(named: 'question'),
        answer: any(named: 'answer'),
        interest: any(named: 'interest'),
      ),
    ).thenAnswer((_) async => musicTalk);
    when(
      () => conversationRepository.addInsights(any()),
    ).thenAnswer((_) async => insights);
  });

  tearDown(() async {
    await users.close();
    for (final BehaviorSubject<List<Conversation>> history
        in histories.values) {
      await history.close();
    }
    for (final BehaviorSubject<ConversationThread?> thread in threads.values) {
      await thread.close();
    }
  });

  HomeCubit buildCubit() => HomeCubit(
    userRepository: userRepository,
    conversationRepository: conversationRepository,
  );

  /// After `load()`: the user and the unfiltered history are in.
  ///
  /// Unseeded, `load()` emits twice (a cubit's first emit always goes through,
  /// even when equal); with a `seed` only the history emission is new, hence
  /// `skip: 2` vs `skip: 1` below.
  final HomeState loaded = idle.copyWith(history: [foodTalk, musicTalk]);

  /// After a new [answer] is shown: saved, then with its study notes.
  List<HomeState> saved(String answer) => [
    idle.copyWith(
      answer: AnswerState.success(
        answer,
        conversation: musicTalk,
        isWritingNotes: true,
      ),
    ),
    idle.copyWith(
      answer: AnswerState.success(
        answer,
        conversation: musicTalk,
        insights: insights,
      ),
    ),
  ];

  /// Answers with [answer], writing "…" first.
  void stubAnswer(Future<String> Function() answer) {
    when(
      () => conversationRepository.generateAnswer(
        any(),
        interest: any(named: 'interest'),
        onPartial: any(named: 'onPartial'),
      ),
    ).thenAnswer((invocation) {
      final onPartial =
          invocation.namedArguments[#onPartial] as PartialAnswerCallback?;
      onPartial?.call('…');
      return answer();
    });
  }

  test('starts with the current user and no history', () {
    expect(buildCubit().state, idle);
  });

  test('starts with no interests when there is no user', () {
    users.add(null);
    final HomeState state = buildCubit().state;

    expect(state.user, isNull);
    expect(state.userInterests, isEmpty);
  });

  group('load', () {
    blocTest<HomeCubit, HomeState>(
      'shows the most recent conversations of every interest',
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [idle.copyWith(user: user), loaded],
      verify: (_) =>
          verify(() => conversationRepository.watchRecent()).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'follows new conversations',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        histories[null]!.add([musicTalk]);
      },
      skip: 2,
      expect: () => [
        idle.copyWith(history: [musicTalk]),
      ],
    );
  });

  group('user changes', () {
    blocTest<HomeCubit, HomeState>(
      'follows user changes and keeps a selection the user still has',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterest: UserInterest.music),
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        users.add(user.copyWith(username: 'Jane'));
      },
      skip: 1,
      expect: () => [
        idle.copyWith(
          user: user.copyWith(username: 'Jane'),
          selectedInterest: UserInterest.music,
          history: [musicTalk],
        ),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'drops a selection the user lost and shows every interest',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterest: UserInterest.music),
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        users.add(user.copyWith(interests: {UserInterest.food}));
      },
      skip: 1,
      expect: () {
        final User changed = user.copyWith(interests: {UserInterest.food});
        return [
          idle.copyWith(user: changed),
          idle.copyWith(user: changed, history: [foodTalk, musicTalk]),
        ];
      },
    );
  });

  group('interest filter', () {
    blocTest<HomeCubit, HomeState>(
      'selecting an interest shows only its history',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.music);
      },
      skip: 2,
      expect: () => [
        idle.copyWith(selectedInterest: UserInterest.music),
        idle.copyWith(
          selectedInterest: UserInterest.music,
          history: [musicTalk],
        ),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'selecting another interest replaces the selection',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterest: UserInterest.music),
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.food);
      },
      skip: 1,
      expect: () => [
        idle.copyWith(selectedInterest: UserInterest.food),
        idle.copyWith(selectedInterest: UserInterest.food, history: [foodTalk]),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'toggling the selected interest clears the filter',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterest: UserInterest.music),
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.music);
      },
      skip: 1,
      expect: () => [idle, loaded],
    );

    blocTest<HomeCubit, HomeState>(
      'clearInterest shows every interest again',
      build: buildCubit,
      seed: () => idle.copyWith(selectedInterest: UserInterest.food),
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.clearInterest();
      },
      skip: 1,
      expect: () => [idle, loaded],
    );

    blocTest<HomeCubit, HomeState>(
      'an interest without history emits an empty list',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.gaming);
      },
      skip: 2,
      expect: () => [
        idle.copyWith(selectedInterest: UserInterest.gaming),
        idle.copyWith(selectedInterest: UserInterest.gaming, history: const []),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'stops following the previous filter',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        cubit.toggleInterest(UserInterest.music);
        await Future<void>.delayed(Duration.zero);
        histories[null]!.add(const []);
      },
      verify: (_) => expect(histories[null]!.hasListener, isFalse),
    );
  });

  group('canSubmit', () {
    test('is false for a blank question', () {
      expect(idle.copyWith(question: '  ').canSubmit, isFalse);
    });

    test('is false while loading', () {
      expect(
        idle
            .copyWith(answer: const AnswerState.loading(), question: 'Q')
            .canSubmit,
        isFalse,
      );
    });

    test('is true for a non-blank question when idle', () {
      expect(
        idle
            .copyWith(answer: const AnswerState.success('A'), question: 'Q')
            .canSubmit,
        isTrue,
      );
    });
  });

  group('conversationChanged', () {
    /// Lets the thread stream deliver.
    Future<void> settle() => Future<void>.delayed(Duration.zero);

    blocTest<HomeCubit, HomeState>(
      'shows the thread and follows it as it grows',
      build: buildCubit,
      seed: () => idle.copyWith(answer: const AnswerState.success('new')),
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        threads['c-1']!.add(musicReplied);
      },
      expect: () => [
        idle.copyWith(answer: AnswerState.history(musicThread)),
        idle.copyWith(answer: AnswerState.history(musicReplied)),
      ],
    );

    test('the open thread shows its latest exchange', () {
      expect(musicThread.latestQuestion, 'Best album?');
      expect(musicThread.latestAnswer, 'Abbey Road');
      expect(musicThread.followUpCount, 0);
      expect(musicReplied.latestQuestion, 'Why?');
      expect(musicReplied.latestAnswer, 'Because.');
      expect(musicReplied.followUpCount, 1);
    });

    blocTest<HomeCubit, HomeState>(
      'tapping the open conversation again keeps the same subscription',
      build: buildCubit,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        cubit.conversationChanged(musicTalk);
      },
      expect: () => [idle.copyWith(answer: AnswerState.history(musicThread))],
      verify: (_) =>
          verify(() => conversationRepository.watchThread('c-1')).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'switches to another conversation',
      build: buildCubit,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        cubit.conversationChanged(foodTalk);
        await settle();
        threads['c-1']!.add(musicReplied);
      },
      expect: () => [
        idle.copyWith(answer: AnswerState.history(musicThread)),
        idle.copyWith(answer: AnswerState.history(foodThread)),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'closes when the conversation is deleted elsewhere',
      build: buildCubit,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        threads['c-1']!.add(null);
      },
      expect: () => [
        idle.copyWith(answer: AnswerState.history(musicThread)),
        idle,
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'dismissing stops following the thread',
      build: buildCubit,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        cubit.onDismissConversation();
        threads['c-1']!.add(musicReplied);
      },
      expect: () => [
        idle.copyWith(answer: AnswerState.history(musicThread)),
        idle,
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'is ignored while an answer is loading',
      build: buildCubit,
      seed: () => idle.copyWith(answer: const AnswerState.loading()),
      act: (cubit) => cubit.conversationChanged(musicTalk),
      expect: () => const <HomeState>[],
    );

    blocTest<HomeCubit, HomeState>(
      'a new answer replaces the past conversation',
      setUp: () => stubAnswer(() async => 'A'),
      build: buildCubit,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await settle();
        cubit.questionChanged('Q');
        await cubit.submit();
        threads['c-1']!.add(musicReplied);
      },
      expect: () => [
        idle.copyWith(answer: AnswerState.history(musicThread)),
        idle.copyWith(question: 'Q', answer: AnswerState.history(musicThread)),
        idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.loading(partial: '…'),
        ),
        idle.copyWith(answer: const AnswerState.success('A')),
        ...saved('A'),
      ],
    );
  });

  group('deleteConversation', () {
    blocTest<HomeCubit, HomeState>(
      'removes the row right away and deletes it later',
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) => cubit.deleteConversation(musicTalk),
      expect: () => [
        loaded.copyWith(history: [foodTalk]),
      ],
      verify: (_) =>
          verify(() => conversationRepository.deleteLater('c-1')).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'closes the conversation when it is the one open',
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) async {
        cubit.conversationChanged(musicTalk);
        await Future<void>.delayed(Duration.zero);
        cubit.deleteConversation(musicTalk);
      },
      expect: () => [
        loaded.copyWith(answer: AnswerState.history(musicThread)),
        loaded.copyWith(history: [foodTalk]),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'keeps another open conversation',
      build: buildCubit,
      seed: () => loaded,
      act: (cubit) async {
        cubit.conversationChanged(foodTalk);
        await Future<void>.delayed(Duration.zero);
        cubit.deleteConversation(musicTalk);
      },
      expect: () => [
        loaded.copyWith(answer: AnswerState.history(foodThread)),
        loaded.copyWith(
          history: [foodTalk],
          answer: AnswerState.history(foodThread),
        ),
      ],
    );

    test('undo asks the repository to bring the row back', () {
      buildCubit().undoDelete(musicTalk);

      verify(() => conversationRepository.undoDelete('c-1')).called(1);
    });
  });

  group('questionChanged', () {
    blocTest<HomeCubit, HomeState>(
      'updates the question',
      build: buildCubit,
      act: (cubit) => cubit.questionChanged('Q'),
      expect: () => [idle.copyWith(question: 'Q')],
    );
  });

  group('submit', () {
    blocTest<HomeCubit, HomeState>(
      'does nothing when the question is blank',
      build: buildCubit,
      seed: () => idle.copyWith(question: '   '),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(
        () => conversationRepository.generateAnswer(
          any(),
          interest: any(named: 'interest'),
          onPartial: any(named: 'onPartial'),
        ),
      ),
    );

    group('with an attachment', () {
      final photo = Attachment(
        bytes: Uint8List.fromList([1]),
        mimeType: 'image/jpeg',
        name: 'photo.jpg',
        language: 'en',
      );

      setUp(() {
        when(
          () => conversationRepository.generateAnswer(
            any(),
            interest: any(named: 'interest'),
            attachment: any(named: 'attachment'),
            onPartial: any(named: 'onPartial'),
          ),
        ).thenAnswer((_) async => 'A heron.');
        when(
          () => conversationRepository.save(
            question: any(named: 'question'),
            answer: any(named: 'answer'),
            interest: any(named: 'interest'),
          ),
        ).thenAnswer((_) async => throw Exception('not needed here'));
      });

      test('can be asked about with nothing typed', () {
        expect(idle.copyWith(attachment: photo).canSubmit, isTrue);
      });

      blocTest<HomeCubit, HomeState>(
        'alone, is named first and sent with the question',
        setUp: () => when(
          () => conversationRepository.nameAttachment(photo),
        ).thenAnswer((_) async => 'A grey bird'),
        build: buildCubit,
        seed: () => idle.copyWith(attachment: photo),
        act: (cubit) => cubit.submit(),
        errors: () => [isA<Exception>()],
        verify: (cubit) {
          verify(
            () => conversationRepository.generateAnswer(
              'A grey bird',
              interest: any(named: 'interest'),
              attachment: photo,
              onPartial: any(named: 'onPartial'),
            ),
          ).called(1);
          // Answered: the field is ready for the next question.
          expect(cubit.state.attachment, isNull);
          expect(cubit.state.answer, const AnswerState.success('A heron.'));
        },
      );

      blocTest<HomeCubit, HomeState>(
        "with a question, isn't named",
        build: buildCubit,
        seed: () => idle.copyWith(question: 'What bird?', attachment: photo),
        act: (cubit) => cubit.submit(),
        errors: () => [isA<Exception>()],
        verify: (_) =>
            verifyNever(() => conversationRepository.nameAttachment(any())),
      );
    });

    blocTest<HomeCubit, HomeState>(
      'asks about the selected interest and saves the conversation',
      setUp: () => stubAnswer(() async => '365'),
      build: buildCubit,
      seed: () =>
          idle.copyWith(question: ' Q ', selectedInterest: UserInterest.music),
      act: (cubit) => cubit.submit(),
      expect: () {
        final HomeState ready = idle.copyWith(
          question: ' Q ',
          selectedInterest: UserInterest.music,
        );
        return [
          ready.copyWith(answer: const AnswerState.loading()),
          ready.copyWith(answer: const AnswerState.loading(partial: '…')),
          ready.copyWith(
            question: '',
            answer: const AnswerState.success('365'),
          ),
          // Saved: the answer can now be continued; then its notes come.
          for (final HomeState state in saved('365'))
            state.copyWith(selectedInterest: UserInterest.music),
        ];
      },
      verify: (_) {
        verify(
          () => conversationRepository.generateAnswer(
            'Q',
            interest: UserInterest.music,
            onPartial: any(named: 'onPartial'),
          ),
        ).called(1);
        verify(
          () => conversationRepository.save(
            question: 'Q',
            answer: '365',
            interest: UserInterest.music,
          ),
        ).called(1);
        verify(() => conversationRepository.addInsights('c-1')).called(1);
      },
    );

    blocTest<HomeCubit, HomeState>(
      'keeps the saved answer when its notes fail',
      setUp: () {
        stubAnswer(() async => 'A');
        when(
          () => conversationRepository.addInsights(any()),
        ).thenAnswer((_) async => throw Exception('offline'));
      },
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      skip: 3,
      expect: () => [
        idle.copyWith(
          answer: AnswerState.success(
            'A',
            conversation: musicTalk,
            isWritingNotes: true,
          ),
        ),
        idle.copyWith(
          answer: AnswerState.success('A', conversation: musicTalk),
        ),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'saves a conversation without an interest when none is selected',
      setUp: () => stubAnswer(() async => 'A'),
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      verify: (_) => verify(
        () => conversationRepository.save(question: 'Q', answer: 'A'),
      ).called(1),
    );

    blocTest<HomeCubit, HomeState>(
      'keeps the answer when saving the conversation fails',
      setUp: () {
        stubAnswer(() async => 'A');
        when(
          () => conversationRepository.save(
            question: any(named: 'question'),
            answer: any(named: 'answer'),
            interest: any(named: 'interest'),
          ),
        ).thenThrow(Exception('disk full'));
      },
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.loading(partial: '…'),
        ),
        idle.copyWith(answer: const AnswerState.success('A')),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'emits the failure reported by the repository and saves nothing',
      setUp: () => stubAnswer(
        () async =>
            throw const QuestionException(QuestionFailure.quotaExceeded),
      ),
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.loading(partial: '…'),
        ),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.failure(QuestionFailure.quotaExceeded),
        ),
      ],
      errors: () => [isA<QuestionException>()],
      verify: (_) => verifyNever(
        () => conversationRepository.save(
          question: any(named: 'question'),
          answer: any(named: 'answer'),
          interest: any(named: 'interest'),
        ),
      ),
    );

    blocTest<HomeCubit, HomeState>(
      'emits an unknown failure for unexpected exceptions',
      setUp: () => stubAnswer(() async => throw Exception('boom')),
      build: buildCubit,
      seed: () => idle.copyWith(question: 'Q'),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.loading(partial: '…'),
        ),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.failure(QuestionFailure.unknown),
        ),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<HomeCubit, HomeState>(
      'replaces a previous failure with the new answer',
      setUp: () => stubAnswer(() async => 'new'),
      build: buildCubit,
      seed: () => idle.copyWith(
        question: 'Q',
        answer: const AnswerState.failure(QuestionFailure.network),
      ),
      act: (cubit) => cubit.submit(),
      expect: () => [
        idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
        idle.copyWith(
          question: 'Q',
          answer: const AnswerState.loading(partial: '…'),
        ),
        idle.copyWith(answer: const AnswerState.success('new')),
        ...saved('new'),
      ],
    );

    blocTest<HomeCubit, HomeState>(
      'ignores submit while already loading',
      build: buildCubit,
      seed: () =>
          idle.copyWith(question: 'Q', answer: const AnswerState.loading()),
      act: (cubit) => cubit.submit(),
      expect: () => const <HomeState>[],
    );
  });

  group('ask', () {
    test('selects the interest and files the answer under it', () async {
      stubAnswer(() async => 'A');
      final HomeCubit cubit = buildCubit();

      await cubit.ask('Why?', interest: UserInterest.music);

      expect(cubit.state.selectedInterest, UserInterest.music);
      expect(cubit.state.question, isEmpty);
      verify(
        () => conversationRepository.generateAnswer(
          'Why?',
          interest: UserInterest.music,
          onPartial: any(named: 'onPartial'),
        ),
      ).called(1);
      verify(
        () => conversationRepository.save(
          question: 'Why?',
          answer: 'A',
          interest: UserInterest.music,
        ),
      ).called(1);
      await cubit.close();
    });

    blocTest<HomeCubit, HomeState>(
      'is ignored while an answer is being written',
      build: buildCubit,
      seed: () => idle.copyWith(answer: const AnswerState.loading()),
      act: (cubit) => cubit.ask('Why?', interest: UserInterest.music),
      expect: () => const <HomeState>[],
      verify: (_) => verifyNever(
        () => conversationRepository.generateAnswer(
          any(),
          interest: any(named: 'interest'),
          onPartial: any(named: 'onPartial'),
        ),
      ),
    );
  });

  group('isFirstRun', () {
    test('only once the unfiltered history is read and empty', () {
      expect(idle.isFirstRun, isFalse);
      expect(idle.copyWith(history: const []).isFirstRun, isTrue);
      expect(idle.copyWith(history: [musicTalk]).isFirstRun, isFalse);
      expect(
        idle
            .copyWith(history: const [], selectedInterest: UserInterest.music)
            .isFirstRun,
        isFalse,
      );
    });
  });

  test('stops listening after close', () async {
    final HomeCubit cubit = buildCubit()..load();
    await Future<void>.delayed(Duration.zero);
    await cubit.close();

    expect(users.hasListener, isFalse);
    expect(histories[null]!.hasListener, isFalse);
  });
}
