import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/conversation/data/models/conversation_thread.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:ai_app/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  final thread = ConversationThread(
    conversation: Conversation(
      id: 'c-1',
      interest: UserInterest.music,
      question: 'Best album?',
      answer: 'Abbey Road',
      createdAt: DateTime(2026),
    ),
    replies: const [],
  );
  final ConversationThread replied = thread.copyWith(
    replies: [
      ConversationMessage(
        id: 'm-1',
        role: MessageRole.user,
        text: 'Why?',
        createdAt: DateTime(2026, 1, 2),
      ),
      ConversationMessage(
        id: 'm-2',
        role: MessageRole.model,
        text: 'Because.',
        createdAt: DateTime(2026, 1, 2),
      ),
    ],
  );

  const empty = ConversationThreadState(
    isLoaded: false,
    thread: null,
    draft: '',
  );
  final ConversationThreadState loaded = empty.copyWith(
    isLoaded: true,
    thread: thread,
  );

  late _MockConversationRepository repository;
  late BehaviorSubject<ConversationThread?> threads;

  setUp(() {
    repository = _MockConversationRepository();
    threads = BehaviorSubject.seeded(thread);
    when(() => repository.watchThread('c-1')).thenAnswer((_) => threads);
  });

  tearDown(() => threads.close());

  ConversationThreadCubit buildCubit() => ConversationThreadCubit(
    conversationId: 'c-1',
    conversationRepository: repository,
  );

  void stubReply(Future<ConversationThread> Function() result) {
    when(() => repository.reply('c-1', any())).thenAnswer((_) => result());
  }

  group('load', () {
    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'follows the thread in the database',
      build: buildCubit,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        threads.add(replied);
      },
      expect: () => [loaded, loaded.copyWith(thread: replied)],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'reports a deleted conversation as a loaded, empty thread',
      setUp: () => threads.add(null),
      build: buildCubit,
      act: (cubit) => cubit.load(),
      expect: () => [empty.copyWith(isLoaded: true)],
    );
  });

  group('canSend', () {
    test('needs a thread, text and no reply in flight', () {
      expect(loaded.copyWith(draft: 'Why?').canSend, isTrue);
      expect(loaded.copyWith(draft: '  ').canSend, isFalse);
      expect(empty.copyWith(draft: 'Why?').canSend, isFalse);
      expect(
        loaded.copyWith(draft: 'Why?', pending: 'Earlier').canSend,
        isFalse,
      );
    });
  });

  group('send', () {
    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'shows the message as pending, then the stored thread',
      setUp: () => stubReply(() async => replied),
      build: buildCubit,
      seed: () => loaded.copyWith(draft: ' Why? '),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(thread: replied),
      ],
      verify: (_) => verify(() => repository.reply('c-1', 'Why?')).called(1),
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'gives the message back to the composer when the reply fails',
      setUp: () => stubReply(
        () async => throw const QuestionException(QuestionFailure.network),
      ),
      build: buildCubit,
      seed: () => loaded.copyWith(draft: 'Why?'),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(draft: 'Why?', failure: QuestionFailure.network),
      ],
      errors: () => [isA<QuestionException>()],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'maps unexpected errors to unknown',
      setUp: () => stubReply(() async => throw Exception('boom')),
      build: buildCubit,
      seed: () => loaded.copyWith(draft: 'Why?'),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(draft: 'Why?', failure: QuestionFailure.unknown),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'clears the previous failure when sending again',
      setUp: () => stubReply(() async => replied),
      build: buildCubit,
      seed: () =>
          loaded.copyWith(draft: 'Why?', failure: QuestionFailure.network),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(thread: replied),
      ],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'ignores send while a reply is in flight',
      build: buildCubit,
      seed: () => loaded.copyWith(draft: 'More', pending: 'Why?'),
      act: (cubit) => cubit.send(),
      expect: () => const <ConversationThreadState>[],
      verify: (_) => verifyNever(() => repository.reply(any(), any())),
    );
  });

  test('stops following the thread after close', () async {
    final ConversationThreadCubit cubit = buildCubit()..load();
    await Future<void>.delayed(Duration.zero);
    await cubit.close();

    expect(threads.hasListener, isFalse);
  });
}
