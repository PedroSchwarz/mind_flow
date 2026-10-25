import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockPathRepository extends Mock implements PathRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  setUpAll(
    () => registerFallbackValue(
      Attachment(
        bytes: Uint8List(0),
        mimeType: '',
        name: 'photo.jpg',
        language: '',
      ),
    ),
  );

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
  late _MockPathRepository pathRepository;
  late BehaviorSubject<ConversationThread?> threads;

  setUp(() {
    repository = _MockConversationRepository();
    pathRepository = _MockPathRepository();
    when(
      () => pathRepository.linkLesson(any(), any()),
    ).thenAnswer((_) async {});
    threads = BehaviorSubject.seeded(thread);
    when(() => repository.watchThread('c-1')).thenAnswer((_) => threads);
    when(() => repository.addInsights('c-1')).thenAnswer(
      (_) async => const AnswerInsights(takeaways: ['T'], followUps: ['F']),
    );
  });

  tearDown(() => threads.close());

  ConversationThreadCubit buildCubit() => ConversationThreadCubit(
    conversationRepository: repository,
    pathRepository: pathRepository,
  );

  /// Follows conversation c-1, as the page does before anything is sent.
  ConversationThreadCubit buildOpenCubit() => buildCubit()..open('c-1');

  /// Answers replies with [result], writing "Be" first.
  void stubReply(Future<ConversationThread> Function() result) {
    when(
      () => repository.reply('c-1', any(), onPartial: any(named: 'onPartial')),
    ).thenAnswer((invocation) {
      final onPartial =
          invocation.namedArguments[#onPartial] as PartialAnswerCallback?;
      onPartial?.call('Be');
      return result();
    });
  }

  group('open', () {
    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'follows the thread in the database',
      build: buildCubit,
      act: (cubit) async {
        cubit.open('c-1');
        await Future<void>.delayed(Duration.zero);
        threads.add(replied);
      },
      expect: () => [loaded, loaded.copyWith(thread: replied)],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'reports a deleted conversation as a loaded, empty thread',
      setUp: () => threads.add(null),
      build: buildCubit,
      act: (cubit) => cubit.open('c-1'),
      expect: () => [empty.copyWith(isLoaded: true)],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'asks the question it was opened with once the thread is read',
      setUp: () => stubReply(() async => replied),
      build: buildCubit,
      act: (cubit) async {
        cubit.open('c-1', ask: ' Why? ');
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        loaded,
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(pending: 'Why?', partialAnswer: 'Be'),
        loaded.copyWith(thread: replied),
        loaded.copyWith(thread: replied, isWritingNotes: true),
        loaded.copyWith(thread: replied),
      ],
      verify: (_) {
        verify(
          () => repository.reply(
            'c-1',
            'Why?',
            onPartial: any(named: 'onPartial'),
          ),
        ).called(1);
      },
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
      'shows the message as pending, the answer as it comes, then the stored '
      'thread and its notes',
      setUp: () => stubReply(() async => replied),
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: ' Why? '),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(pending: 'Why?', partialAnswer: 'Be'),
        loaded.copyWith(thread: replied),
        loaded.copyWith(thread: replied, isWritingNotes: true),
        loaded.copyWith(thread: replied),
      ],
      verify: (_) {
        verify(
          () => repository.reply(
            'c-1',
            'Why?',
            onPartial: any(named: 'onPartial'),
          ),
        ).called(1);
        verify(() => repository.addInsights('c-1')).called(1);
      },
    );

    group('with an attachment', () {
      final pdf = Attachment(
        bytes: Uint8List.fromList([1]),
        mimeType: Attachment.pdfType,
        name: 'notes.pdf',
        language: 'en',
      );

      void stubAttachedReply(Future<ConversationThread> Function() result) {
        when(
          () => repository.reply(
            'c-1',
            any(),
            attachment: any(named: 'attachment'),
            onPartial: any(named: 'onPartial'),
          ),
        ).thenAnswer((_) => result());
      }

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        'can be sent alone: named first, then shown on its question',
        setUp: () {
          when(
            () => repository.nameAttachment(pdf),
          ).thenAnswer((_) async => 'Why?');
          stubAttachedReply(() async => replied);
        },
        build: buildOpenCubit,
        seed: () => loaded.copyWith(attachment: pdf),
        act: (cubit) => cubit.send(),
        verify: (cubit) {
          verify(
            () => repository.reply(
              'c-1',
              'Why?',
              attachment: pdf,
              onPartial: any(named: 'onPartial'),
            ),
          ).called(1);
          // Off the composer, on the question it went with.
          expect(cubit.state.attachment, isNull);
          expect(cubit.state.sent, {'m-1': pdf});
        },
      );

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        'is shown while the answer is written',
        setUp: () => stubAttachedReply(() async => replied),
        build: buildOpenCubit,
        seed: () => loaded.copyWith(draft: 'Why?', attachment: pdf),
        act: (cubit) => cubit.send(),
        expect: () => [
          loaded.copyWith(pending: 'Why?', sendingAttachment: pdf),
          loaded.copyWith(thread: replied, sent: {'m-1': pdf}),
          loaded.copyWith(
            thread: replied,
            sent: {'m-1': pdf},
            isWritingNotes: true,
          ),
          loaded.copyWith(thread: replied, sent: {'m-1': pdf}),
        ],
      );

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        'goes back to the composer when the reply fails',
        setUp: () => stubAttachedReply(
          () async => throw const QuestionException(QuestionFailure.network),
        ),
        build: buildOpenCubit,
        seed: () => loaded.copyWith(draft: 'Why?', attachment: pdf),
        act: (cubit) => cubit.send(),
        skip: 1,
        expect: () => [
          loaded.copyWith(
            draft: 'Why?',
            attachment: pdf,
            failure: QuestionFailure.network,
          ),
        ],
        errors: () => [isA<QuestionException>()],
      );
    });

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'keeps the stored thread when the notes fail',
      setUp: () {
        stubReply(() async => replied);
        when(
          () => repository.addInsights('c-1'),
        ).thenAnswer((_) async => throw Exception('boom'));
      },
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: 'Why?'),
      act: (cubit) => cubit.send(),
      skip: 2,
      expect: () => [
        loaded.copyWith(thread: replied),
        loaded.copyWith(thread: replied, isWritingNotes: true),
        loaded.copyWith(thread: replied),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'gives the message back to the composer when the reply fails',
      setUp: () => stubReply(
        () async => throw const QuestionException(QuestionFailure.network),
      ),
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: 'Why?'),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(pending: 'Why?', partialAnswer: 'Be'),
        loaded.copyWith(draft: 'Why?', failure: QuestionFailure.network),
      ],
      errors: () => [isA<QuestionException>()],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'maps unexpected errors to unknown',
      setUp: () => stubReply(() async => throw Exception('boom')),
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: 'Why?'),
      act: (cubit) => cubit.send(),
      skip: 2,
      expect: () => [
        loaded.copyWith(draft: 'Why?', failure: QuestionFailure.unknown),
      ],
      errors: () => [isA<Exception>()],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'clears the previous failure when sending again',
      setUp: () => stubReply(() async => replied),
      build: buildOpenCubit,
      seed: () =>
          loaded.copyWith(draft: 'Why?', failure: QuestionFailure.network),
      act: (cubit) => cubit.send(),
      expect: () => [
        loaded.copyWith(pending: 'Why?'),
        loaded.copyWith(pending: 'Why?', partialAnswer: 'Be'),
        loaded.copyWith(thread: replied),
        loaded.copyWith(thread: replied, isWritingNotes: true),
        loaded.copyWith(thread: replied),
      ],
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'ignores send while a reply is in flight',
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: 'More', pending: 'Why?'),
      act: (cubit) => cubit.send(),
      expect: () => const <ConversationThreadState>[],
      verify: (_) => verifyNever(
        () =>
            repository.reply(any(), any(), onPartial: any(named: 'onPartial')),
      ),
    );
  });

  group('askFollowUp', () {
    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'sends the question and leaves the composer as it is',
      setUp: () => stubReply(() async => replied),
      build: buildOpenCubit,
      seed: () => loaded.copyWith(draft: 'Draft'),
      act: (cubit) => cubit.askFollowUp('Why?'),
      expect: () => [
        loaded.copyWith(draft: 'Draft', pending: 'Why?'),
        loaded.copyWith(draft: 'Draft', pending: 'Why?', partialAnswer: 'Be'),
        loaded.copyWith(draft: 'Draft', thread: replied),
        loaded.copyWith(draft: 'Draft', thread: replied, isWritingNotes: true),
        loaded.copyWith(draft: 'Draft', thread: replied),
      ],
    );
  });

  group('startLesson', () {
    const lesson = LessonRequest(
      topic: 'Best album?',
      interest: UserInterest.music,
      level: LearningLevel.beginner,
    );
    final ConversationThreadState starting = empty.copyWith(
      isLoaded: true,
      lesson: lesson,
      pending: 'Best album?',
    );

    void stubAnswer(Future<String> Function() result) {
      when(
        () => repository.generateAnswer(
          'Best album?',
          interest: UserInterest.music,
          level: LearningLevel.beginner,
          curriculum: any(named: 'curriculum'),
          onPartial: any(named: 'onPartial'),
        ),
      ).thenAnswer((invocation) {
        final onPartial =
            invocation.namedArguments[#onPartial] as PartialAnswerCallback?;
        onPartial?.call('Abbey');
        return result();
      });
    }

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'writes the first answer, saves the lesson and follows it',
      setUp: () {
        stubAnswer(() async => 'Abbey Road');
        when(
          () => repository.save(
            question: 'Best album?',
            answer: 'Abbey Road',
            interest: UserInterest.music,
            level: LearningLevel.beginner,
          ),
        ).thenAnswer((_) async => thread.conversation);
      },
      build: buildCubit,
      act: (cubit) => cubit.startLesson(lesson),
      expect: () => [
        starting,
        starting.copyWith(partialAnswer: 'Abbey'),
        loaded,
        loaded.copyWith(isWritingNotes: true),
        loaded,
      ],
      verify: (_) {
        verify(() => repository.watchThread('c-1')).called(1);
        verify(() => repository.addInsights('c-1')).called(1);
        // On its own: no path step to link.
        verifyNever(() => pathRepository.linkLesson(any(), any()));
      },
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      "a path step's lesson is told its place and linked to the step",
      setUp: () {
        when(
          () => repository.generateAnswer(
            'Best album?',
            interest: UserInterest.music,
            level: LearningLevel.beginner,
            curriculum: 'Step 2 of 4.',
            onPartial: any(named: 'onPartial'),
          ),
        ).thenAnswer((_) async => 'Abbey Road');
        when(
          () => repository.save(
            question: 'Best album?',
            answer: 'Abbey Road',
            interest: UserInterest.music,
            level: LearningLevel.beginner,
          ),
        ).thenAnswer((_) async => thread.conversation);
      },
      build: buildCubit,
      act: (cubit) => cubit.startLesson(
        lesson.copyWith(pathStepId: 's-2', curriculum: 'Step 2 of 4.'),
      ),
      verify: (_) => verify(() => pathRepository.linkLesson('s-2', 'c-1')),
    );

    blocTest<ConversationThreadCubit, ConversationThreadState>(
      'keeps the lesson to retry when it fails',
      setUp: () => stubAnswer(
        () async => throw const QuestionException(QuestionFailure.network),
      ),
      build: buildCubit,
      act: (cubit) => cubit.startLesson(lesson),
      expect: () => [
        starting,
        starting.copyWith(partialAnswer: 'Abbey'),
        empty.copyWith(
          isLoaded: true,
          lesson: lesson,
          failure: QuestionFailure.network,
        ),
      ],
      errors: () => [isA<QuestionException>()],
      verify: (cubit) {
        expect(cubit.state.lessonFailed, isTrue);
        verifyNever(
          () => repository.save(
            question: any(named: 'question'),
            answer: any(named: 'answer'),
            interest: any(named: 'interest'),
            level: any(named: 'level'),
          ),
        );
      },
    );

    group('on a photo', () {
      final photo = Attachment(
        bytes: Uint8List.fromList([1, 2, 3]),
        mimeType: 'image/jpeg',
        name: 'photo.jpg',
        language: 'en',
      );
      final onPhoto = LessonRequest(
        topic: '',
        interest: null,
        level: LearningLevel.beginner,
        attachment: photo,
      );

      setUp(() {
        when(
          () => repository.nameAttachment(photo),
        ).thenAnswer((_) async => 'The water cycle');
        when(
          () => repository.generateAnswer(
            any(),
            interest: any(named: 'interest'),
            level: any(named: 'level'),
            curriculum: any(named: 'curriculum'),
            practiceLanguage: any(named: 'practiceLanguage'),
            attachment: any(named: 'attachment'),
            onPartial: any(named: 'onPartial'),
          ),
        ).thenAnswer((_) async => 'Water evaporates…');
        when(
          () => repository.save(
            question: any(named: 'question'),
            answer: any(named: 'answer'),
            interest: any(named: 'interest'),
            level: any(named: 'level'),
            practiceLanguage: any(named: 'practiceLanguage'),
          ),
        ).thenAnswer((_) async => thread.conversation);
      });

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        'with nothing typed, names it first and teaches from it',
        build: buildCubit,
        act: (cubit) => cubit.startLesson(onPhoto),
        verify: (cubit) {
          // Still shown on the opening question while the thread is open.
          expect(cubit.state.sent, {'c-1-question': photo});
          verifyInOrder([
            () => repository.nameAttachment(photo),
            () => repository.generateAnswer(
              'The water cycle',
              interest: any(named: 'interest'),
              level: any(named: 'level'),
              curriculum: any(named: 'curriculum'),
              practiceLanguage: any(named: 'practiceLanguage'),
              attachment: photo,
              onPartial: any(named: 'onPartial'),
            ),
            () => repository.save(
              question: 'The water cycle',
              answer: 'Water evaporates…',
              interest: any(named: 'interest'),
              level: any(named: 'level'),
              practiceLanguage: any(named: 'practiceLanguage'),
            ),
          ]);
        },
      );

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        "what's typed is the question: no naming",
        build: buildCubit,
        act: (cubit) =>
            cubit.startLesson(onPhoto.copyWith(topic: 'Why is it blue?')),
        verify: (_) {
          verifyNever(() => repository.nameAttachment(any()));
          verify(
            () => repository.save(
              question: 'Why is it blue?',
              answer: any(named: 'answer'),
              interest: any(named: 'interest'),
              level: any(named: 'level'),
              practiceLanguage: any(named: 'practiceLanguage'),
            ),
          ).called(1);
        },
      );

      blocTest<ConversationThreadCubit, ConversationThreadState>(
        "a photo it can't name fails like any lesson, ready to retry",
        setUp: () => when(
          () => repository.nameAttachment(photo),
        ).thenThrow(const QuestionException(QuestionFailure.blocked)),
        build: buildCubit,
        act: (cubit) => cubit.startLesson(onPhoto),
        expect: () => [
          empty.copyWith(
            isLoaded: true,
            lesson: onPhoto,
            pending: '',
            sendingAttachment: photo,
          ),
          empty.copyWith(
            isLoaded: true,
            lesson: onPhoto,
            failure: QuestionFailure.blocked,
          ),
        ],
        errors: () => [isA<QuestionException>()],
      );
    });
  });

  test('stops following the thread after close', () async {
    final ConversationThreadCubit cubit = buildOpenCubit();
    await Future<void>.delayed(Duration.zero);
    await cubit.close();

    expect(threads.hasListener, isFalse);
  });
}
