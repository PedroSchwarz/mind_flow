import 'dart:async';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

void main() {
  late AppDatabase db;
  late Genkit genkit;
  late ConversationRepository repository;
  late DateTime now;

  /// Requests the fake model received, and what it answers next.
  late List<ModelRequest> requests;
  late Future<ModelResponse> Function() respond;

  /// Sent as chunks before the response, when the caller streams.
  late List<String> chunks;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    // `Genkit` is a final class, so it can't be mocked: a real instance with
    // a fake model instead.
    // `retry` middleware, as in the app.
    genkit = Genkit(plugins: [RetryPlugin()], isDevEnv: false, promptDir: null);
    requests = [];
    chunks = [];
    respond = () async => ModelResponse(
      finishReason: FinishReason.stop,
      message: Message(
        role: Role.model,
        content: [TextPart(text: 'Reply')],
      ),
    );
    // Stands in for Gemini: `googleAI.gemini('fake')` resolves to it.
    genkit.defineModel(
      name: 'googleai/fake',
      fn: (request, context) {
        requests.add(request);
        if (context.streamingRequested) {
          for (final chunk in chunks) {
            context.sendChunk(
              ModelResponseChunk(content: [TextPart(text: chunk)]),
            );
          }
        }
        return respond();
      },
    );
    now = DateTime(2026);
    repository = ConversationRepository(
      genkit: genkit,
      model: 'fake',
      store: ConversationsStore(db),
      clock: () => now = now.add(const Duration(minutes: 1)),
      deleteDelay: const Duration(milliseconds: 20),
    );
  });

  tearDown(() async {
    await db.close();
    await genkit.shutdown();
  });

  Future<void> saveAll(List<UserInterest?> interests) async {
    for (final (int index, UserInterest? interest) in interests.indexed) {
      await repository.save(
        question: 'Q$index',
        answer: 'A$index',
        interest: interest,
      );
    }
  }

  List<String> questions(List<Conversation> conversations) => [
    for (final conversation in conversations) conversation.question,
  ];

  test('emits an empty list when there is no history', () async {
    expect(await repository.watchRecent().first, isEmpty);
    expect(
      await repository.watchRecent(interest: UserInterest.music).first,
      isEmpty,
    );
  });

  test('saves the conversation with its interest and time', () async {
    final Conversation saved = await repository.save(
      question: 'Q',
      answer: 'A',
      interest: UserInterest.food,
    );

    expect(saved.id, isNotEmpty);
    expect(saved.createdAt, DateTime(2026, 1, 1, 0, 1));
    expect(await repository.watchRecent().first, [saved]);
  });

  test('keeps conversations without an interest', () async {
    final Conversation saved = await repository.save(
      question: 'Q',
      answer: 'A',
    );

    expect(saved.interest, isNull);
    expect(await repository.watchRecent().first, [saved]);
  });

  test('without a filter: the 5 most recent of any interest', () async {
    await saveAll([
      UserInterest.music,
      UserInterest.food,
      null,
      UserInterest.music,
      UserInterest.gaming,
      UserInterest.food,
      UserInterest.health,
    ]);

    expect(questions(await repository.watchRecent().first), [
      'Q6',
      'Q5',
      'Q4',
      'Q3',
      'Q2',
    ]);
  });

  test('with a filter: only that interest, at most 5, newest first', () async {
    await saveAll([
      for (int i = 0; i < 7; i++) UserInterest.music,
      UserInterest.food,
    ]);

    final List<Conversation> music = await repository
        .watchRecent(interest: UserInterest.music)
        .first;

    expect(questions(music), ['Q6', 'Q5', 'Q4', 'Q3', 'Q2']);
    expect(
      questions(
        await repository.watchRecent(interest: UserInterest.food).first,
      ),
      ['Q7'],
    );
    expect(
      await repository.watchRecent(interest: UserInterest.gaming).first,
      isEmpty,
    );
  });

  test('watchers see new conversations', () async {
    final Stream<List<String>> stream = repository
        .watchRecent(interest: UserInterest.music)
        .map(questions);

    final Future<void> expectation = expectLater(
      stream,
      emitsInOrder([
        isEmpty,
        ['Q0'],
      ]),
    );
    await Future<void>.delayed(Duration.zero);
    await repository.save(
      question: 'Q0',
      answer: 'A0',
      interest: UserInterest.music,
    );

    await expectation;
  });

  test('delete removes only that conversation', () async {
    await saveAll([UserInterest.music, UserInterest.food]);
    final List<Conversation> before = await repository.watchRecent().first;

    await repository.delete(before.first.id);

    expect(questions(await repository.watchRecent().first), ['Q0']);
  });

  group('threads', () {
    Future<Conversation> start() => repository.save(
      question: 'Best album?',
      answer: 'Abbey Road',
      interest: UserInterest.music,
    );

    List<(Role, String)> sent(ModelRequest request) => [
      for (final Message message in request.messages)
        (message.role, message.content.map((part) => part.text).join()),
    ];

    test('a new thread holds the opening question and answer', () async {
      final Conversation conversation = await start();

      final ConversationThread? thread = await repository
          .watchThread(conversation.id)
          .first;

      expect(thread?.messages.map((m) => (m.role, m.text)), [
        (MessageRole.user, 'Best album?'),
        (MessageRole.model, 'Abbey Road'),
      ]);
    });

    test('reply sends the whole thread and stores the exchange', () async {
      final Conversation conversation = await start();
      await repository.reply(conversation.id, 'Why?');
      respond = () async => ModelResponse(
        finishReason: FinishReason.stop,
        message: Message(
          role: Role.model,
          content: [TextPart(text: 'Sure')],
        ),
      );

      final ConversationThread thread = await repository.reply(
        conversation.id,
        ' And the second? ',
      );

      final List<(Role, String)> history = sent(requests.last);
      expect(history.first.$1, Role.system);
      expect(history.first.$2, contains('music'));
      expect(history.skip(1), [
        (Role.user, 'Best album?'),
        (Role.model, 'Abbey Road'),
        (Role.user, 'Why?'),
        (Role.model, 'Reply'),
        (Role.user, 'And the second?'),
      ]);
      expect(thread.messages.map((m) => m.text), [
        'Best album?',
        'Abbey Road',
        'Why?',
        'Reply',
        'And the second?',
        'Sure',
      ]);
      expect(await repository.watchThread(conversation.id).first, thread);
    });

    test('a failed reply stores nothing', () async {
      final Conversation conversation = await start();
      respond = () async => ModelResponse(
        finishReason: FinishReason.stop,
        message: Message(
          role: Role.model,
          content: [TextPart(text: ' ')],
        ),
      );

      await expectLater(
        repository.reply(conversation.id, 'Why?'),
        throwsA(
          isA<QuestionException>().having(
            (e) => e.failure,
            'failure',
            QuestionFailure.emptyAnswer,
          ),
        ),
      );
      expect(
        (await repository.watchThread(conversation.id).first)?.replies,
        isEmpty,
      );
    });

    test('deleting the conversation deletes its thread', () async {
      final Conversation conversation = await start();
      await repository.reply(conversation.id, 'Why?');

      await repository.delete(conversation.id);

      expect(await repository.watchThread(conversation.id).first, isNull);
      expect(await db.select(db.conversationMessages).get(), isEmpty);
    });
  });

  test('clear removes every conversation and its follow-ups', () async {
    await saveAll([UserInterest.music, null]);
    final String id = (await repository.watchRecent().first).first.id;
    await repository.reply(id, 'Why?');

    await repository.clear();

    expect(await repository.watchRecent().first, isEmpty);
    expect(await db.select(db.conversationMessages).get(), isEmpty);
  });

  test('watchCount follows inserts and deletes', () async {
    expect(await repository.watchCount().first, 0);

    await saveAll([UserInterest.music, null, UserInterest.food]);
    expect(await repository.watchCount().first, 3);

    await repository.clear();
    expect(await repository.watchCount().first, 0);
  });

  group('deleteLater', () {
    List<String> questions(List<ConversationSummary> summaries) => [
      for (final summary in summaries) summary.conversation.question,
    ];

    test('hides the conversation at once and deletes it later', () async {
      await saveAll([UserInterest.music, UserInterest.food]);
      final String id =
          (await repository.watchAll().first).first.conversation.id;

      repository.deleteLater(id);

      expect(questions(await repository.watchAll().first), ['Q0']);
      expect(await db.select(db.conversationEntries).get(), hasLength(2));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(await db.select(db.conversationEntries).get(), hasLength(1));
      expect(questions(await repository.watchAll().first), ['Q0']);
    });

    test('undo brings it back and keeps it', () async {
      await saveAll([UserInterest.music]);
      final String id =
          (await repository.watchAll().first).first.conversation.id;
      final List<List<String>> lists = [];
      final StreamSubscription<void> sub = repository.watchAll().listen(
        (summaries) => lists.add(questions(summaries)),
      );
      await pumpEventQueue();

      repository.deleteLater(id);
      await pumpEventQueue();
      repository.undoDelete(id);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await sub.cancel();

      expect(lists, [
        ['Q0'],
        <String>[],
        ['Q0'],
      ]);
      expect(await db.select(db.conversationEntries).get(), hasLength(1));
    });
  });

  group('watchAll', () {
    List<String> summaryQuestions(List<ConversationSummary> summaries) => [
      for (final summary in summaries) summary.conversation.question,
    ];

    test('lists every conversation, with no limit', () async {
      await saveAll([for (int i = 0; i < 8; i++) UserInterest.music]);

      expect(summaryQuestions(await repository.watchAll().first), [
        for (int i = 7; i >= 0; i--) 'Q$i',
      ]);
    });

    test('with a filter: only that interest', () async {
      await saveAll([UserInterest.music, UserInterest.food, null]);

      expect(
        summaryQuestions(
          await repository.watchAll(interest: UserInterest.food).first,
        ),
        ['Q1'],
      );
    });

    test('counts follow-ups and puts the last active first', () async {
      await saveAll([UserInterest.music, UserInterest.food]);
      final String musicId =
          (await repository.watchAll().first).last.conversation.id;

      await repository.reply(musicId, 'Why?');
      await repository.reply(musicId, 'And?');

      final List<ConversationSummary> summaries = await repository
          .watchAll()
          .first;
      expect(summaryQuestions(summaries), ['Q0', 'Q1']);
      expect(summaries.first.followUpCount, 2);
      // The last answer's time: the clock ticked once per message.
      expect(
        summaries.first.lastActivityAt.isAtSameMomentAs(
          DateTime(2026, 1, 1, 0, 6),
        ),
        isTrue,
      );
      expect(summaries.last.followUpCount, 0);
      expect(
        summaries.last.lastActivityAt,
        summaries.last.conversation.createdAt,
      );
    });

    test('drops a deleted conversation', () async {
      await saveAll([UserInterest.music]);
      final String id =
          (await repository.watchAll().first).single.conversation.id;

      await repository.delete(id);

      expect(await repository.watchAll().first, isEmpty);
    });
  });

  /// The system prompt of [request], or `null` when there's none.
  String? systemPrompt(ModelRequest request) {
    for (final Message message in request.messages) {
      if (message.role == Role.system) {
        return message.content.map((part) => part.text).join();
      }
    }
    return null;
  }

  ModelResponse answering(String text) => ModelResponse(
    finishReason: FinishReason.stop,
    message: Message(
      role: Role.model,
      content: [TextPart(text: text)],
    ),
  );

  test('a language lesson keeps practicing in its replies', () async {
    final Conversation lesson = await repository.save(
      question: 'Greetings',
      answer: 'Say [Hallo](speak:).',
      level: LearningLevel.beginner,
      practiceLanguage: PracticeLanguage.german,
    );

    final ConversationThread thread = await repository.reply(
      lesson.id,
      'More?',
    );

    expect(thread.conversation.practiceLanguage, PracticeLanguage.german);
    expect(
      (await repository.watchThread(lesson.id).first)
          ?.conversation
          .practiceLanguage,
      PracticeLanguage.german,
    );
    expect(systemPrompt(requests.single), contains('(speak:)'));
  });

  group('photos', () {
    final photo = Attachment(
      bytes: Uint8List.fromList([1, 2, 3]),
      mimeType: 'image/jpeg',
      name: 'photo.jpg',
      language: 'pt-BR',
    );

    /// The parts of the learner's message the model was sent.
    List<Part> sent(ModelRequest request) => request.messages.last.content;

    test('a lesson on a photo sends it with the question', () async {
      await repository.generateAnswer(
        'Explain this',
        level: LearningLevel.student,
        attachment: photo,
      );

      final List<Part> parts = sent(requests.single);
      expect(parts.first.text, 'Explain this');
      final Media? media = parts.last.media;
      expect(media?.contentType, 'image/jpeg');
      expect(media?.url, 'data:image/jpeg;base64,AQID');
      expect(
        systemPrompt(requests.single),
        contains('attached a photo or document'),
      );
    });

    test("naming a photo gives one clean line in the app's language", () async {
      respond = () async => answering('"Ciclo da água."\nMore text');

      expect(await repository.nameAttachment(photo), 'Ciclo da água');
      expect(systemPrompt(requests.single), contains('pt-BR'));
      expect(sent(requests.single).single.isMedia, isTrue);
    });

    test('a reply sends it with that question and stores the text', () async {
      final Conversation conversation = await repository.save(
        question: 'Best album?',
        answer: 'Abbey Road',
        interest: UserInterest.music,
      );

      final ConversationThread thread = await repository.reply(
        conversation.id,
        'What about this cover?',
        attachment: photo,
      );

      final List<Part> parts = sent(requests.single);
      expect(parts.first.text, 'What about this cover?');
      expect(parts.last.isMedia, isTrue);
      expect(thread.replies.first.text, 'What about this cover?');
    });

    test('a photo it has no name for fails', () async {
      respond = () async => answering('  ');

      await expectLater(
        repository.nameAttachment(photo),
        throwsA(isA<QuestionException>()),
      );
    });
  });

  group('generateAnswer', () {
    test('reports the answer as it is written', () async {
      chunks = ['Abbey', ' Road'];
      respond = () async => answering('Abbey Road');
      final List<String> partials = [];

      final String answer = await repository.generateAnswer(
        'Best album?',
        onPartial: partials.add,
      );

      expect(partials, ['Abbey', 'Abbey Road']);
      expect(answer, 'Abbey Road');
    });

    test('a quick question gets a brief answer', () async {
      await repository.generateAnswer('Best album?');

      final String? system = systemPrompt(requests.single);
      expect(system, contains('brief'));
      expect(system, isNot(contains('tutor')));
    });

    test('a lesson is taught at its level', () async {
      await repository.generateAnswer(
        'Best album?',
        interest: UserInterest.music,
        level: LearningLevel.beginner,
      );

      final String? system = systemPrompt(requests.single);
      expect(system, contains('tutor'));
      expect(system, contains('beginner'));
      expect(system, contains('music'));
    });

    test('a language lesson marks phrases to hear and say', () async {
      await repository.generateAnswer(
        'Greetings',
        level: LearningLevel.beginner,
        practiceLanguage: PracticeLanguage.german,
      );

      final String? system = systemPrompt(requests.single);
      expect(system, contains('Deutsch (de-DE)'));
      expect(system, contains('(speak:)'));
    });

    test('other lessons mark nothing', () async {
      await repository.generateAnswer(
        'Greetings',
        level: LearningLevel.beginner,
      );

      expect(systemPrompt(requests.single), isNot(contains('speak:')));
    });

    test(
      "a custom topic is named to the model by the learner's name",
      () async {
        repository = ConversationRepository(
          genkit: genkit,
          model: 'fake',
          store: ConversationsStore(db),
          topics: () => TopicCatalog([
            CustomTopic(
              id: 'topic-1',
              name: 'Chess',
              color: .teal,
              icon: .chess,
              createdAt: DateTime(2026, 10, 20),
            ),
          ]),
        );

        await repository.generateAnswer(
          'Best opening?',
          interest: const UserInterest('topic-1'),
        );

        final String? system = systemPrompt(requests.single);
        expect(system, contains('about Chess'));
        expect(system, isNot(contains('topic-1')));
      },
    );
  });

  group('explain', () {
    test('explains the selection in its passage, as it is written', () async {
      chunks = ['Middle', ' value'];
      respond = () async => answering('Middle value');
      final List<String> partials = [];

      final String explanation = await repository.explain(
        ' the median ',
        passage: 'The median is the middle value.',
        level: LearningLevel.beginner,
        onPartial: partials.add,
      );

      expect(explanation, 'Middle value');
      expect(partials, ['Middle', 'Middle value']);
      final String? system = systemPrompt(requests.single);
      expect(system, contains('2 or 3 short sentences'));
      expect(system, contains(LearningLevel.beginner.audience));
      // Not the answer instructions.
      expect(system, isNot(contains('tutor')));
      final String prompt = requests.single.messages.last.text;
      expect(prompt, contains('The median is the middle value.'));
      expect(prompt, endsWith('Selected: the median'));
    });
  });

  group('lessons', () {
    test('keep their level, and replies are taught at it', () async {
      final Conversation lesson = await repository.save(
        question: 'Q',
        answer: 'A',
        level: LearningLevel.expert,
      );

      await repository.reply(lesson.id, 'Why?');

      expect(
        (await repository.watchThread(lesson.id).first)?.conversation.level,
        LearningLevel.expert,
      );
      expect(systemPrompt(requests.single), contains('expert'));
    });

    test('watchLessons lists only lessons', () async {
      await repository.save(question: 'Quick', answer: 'A');
      await repository.save(
        question: 'Lesson',
        answer: 'A',
        level: LearningLevel.student,
      );

      final List<ConversationSummary> lessons = await repository
          .watchLessons()
          .first;

      expect(lessons.map((l) => l.conversation.question), ['Lesson']);
    });
  });

  group('addInsights', () {
    setUp(() {
      respond = () async => answering(
        '{"takeaways": ["One", "Two", "Three", "Four", "Five", "Six"], '
        '"followUps": ["A?", "B?", "C?", "D?"]}',
      );
    });

    const expected = AnswerInsights(
      takeaways: ['One', 'Two', 'Three', 'Four', 'Five'],
      followUps: ['A?', 'B?', 'C?'],
    );

    test('stores notes for the opening answer, at most 5 and 3', () async {
      final Conversation conversation = await repository.save(
        question: 'Best album?',
        answer: 'Abbey Road',
      );

      final AnswerInsights insights = await repository.addInsights(
        conversation.id,
      );

      expect(insights, expected);
      final String prompt = requests.single.messages.last.content
          .map((part) => part.text)
          .join();
      expect(prompt, contains('Best album?'));
      expect(prompt, contains('Abbey Road'));
      expect(
        (await repository.watchThread(conversation.id).first)?.latestInsights,
        expected,
      );
    });

    test('stores notes for the latest reply', () async {
      final Conversation conversation = await repository.save(
        question: 'Best album?',
        answer: 'Abbey Road',
      );
      final notes = respond;
      respond = () async => answering('Because');
      await repository.reply(conversation.id, 'Why?');
      respond = notes;

      await repository.addInsights(conversation.id);

      final ConversationThread? thread = await repository
          .watchThread(conversation.id)
          .first;
      expect(thread?.conversation.insights, isNull);
      expect(thread?.replies.last.insights, expected);
      expect(thread?.latestInsights, expected);
    });

    test('fails without takeaways and stores nothing', () async {
      respond = () async => answering('{"takeaways": [], "followUps": ["A?"]}');
      final Conversation conversation = await repository.save(
        question: 'Q',
        answer: 'A',
      );

      await expectLater(
        repository.addInsights(conversation.id),
        throwsA(isA<QuestionException>()),
      );
      expect(
        (await repository.watchThread(conversation.id).first)?.latestInsights,
        isNull,
      );
    });
  });

  group('generateQuiz', () {
    test(
      'keeps the valid questions, with the right answer still right',
      () async {
        final Conversation lesson = await repository.save(
          question: 'Best album?',
          answer: 'Abbey Road',
          level: LearningLevel.beginner,
        );
        respond = () async => answering(
          '{"questions": [ '
          '{"question": "Who produced it?", '
          '"options": ["Martin", "Spector", "Eno", "Visconti"], '
          '"correctIndex": 0, "explanation": "George Martin did."}, '
          '{"question": "Broken", "options": ["A"], "correctIndex": 3, '
          '"explanation": "Only one option."} '
          ']}',
        );

        final Quiz quiz = await repository.generateQuiz(lesson.id);

        final QuizQuestion question = quiz.questions.single;
        expect(question.correctAnswer, 'Martin');
        expect(question.options.toSet(), {
          'Martin',
          'Spector',
          'Eno',
          'Visconti',
        });
        final ModelRequest request = requests.single;
        expect(systemPrompt(request), contains('beginner'));
        final String transcript = request.messages.last.content
            .map((part) => part.text)
            .join();
        expect(transcript, contains('Learner:\nBest album?'));
        expect(transcript, contains('Answer:\nAbbey Road'));
      },
    );

    group('in a lesson practicing a language', () {
      const reply =
          '''{"questions": [{"question": "How do you say good morning?", "options": ["Guten Morgen", "Gute Nacht", "Hallo", "Tschüss"], "correctIndex": 0, "explanation": "[Guten Morgen](speak:) is for mornings.", "spoken": true}, {"question": "How do you say good night?", "options": ["Gute Nacht", "Guten Tag", "Hallo", "Danke"], "correctIndex": 0, "explanation": "[Gute Nacht](speak:) is for bedtime.", "spoken": true}, {"question": "How do you say hello?", "options": ["Hallo", "Danke", "Bitte", "Ja"], "correctIndex": 0, "explanation": "[Hallo](speak:) fits anytime.", "spoken": true}, {"question": "Which is formal?", "options": ["[Auf Wiedersehen](speak:)", "Tschüss", "Hallo", "Ciao"], "correctIndex": 0, "explanation": "It is the formal goodbye.", "spoken": false}]}''';

      test('asks for spoken questions and keeps at most '
          '${ConversationRepository.maxSpokenQuestions}', () async {
        final Conversation lesson = await repository.save(
          question: 'Greetings',
          answer: 'Say [Hallo](speak:).',
          level: LearningLevel.beginner,
          practiceLanguage: PracticeLanguage.german,
        );
        respond = () async => answering(reply);

        final Quiz quiz = await repository.generateQuiz(lesson.id);

        expect(quiz.practiceLanguage, PracticeLanguage.german);
        expect(quiz.questions.map((q) => q.isSpoken), [
          true,
          true,
          false,
          false,
        ]);
        expect(quiz.questions.first.correctAnswer, 'Guten Morgen');
        // Explanations keep their phrases to hear; options are plain.
        expect(quiz.questions.first.explanation, contains('(speak:)'));
        expect(quiz.questions.last.correctAnswer, 'Auf Wiedersehen');
        final ModelRequest request = requests.single;
        expect(systemPrompt(request), contains('spoken'));
        final String transcript = request.messages.last.content
            .map((part) => part.text)
            .join();
        expect(transcript, contains('[Hallo](speak:)'));
      });

      test('other lessons get no spoken questions or marked phrases', () async {
        final Conversation lesson = await repository.save(
          question: 'Greetings',
          answer: 'Say [Hallo](speak:).',
          level: LearningLevel.beginner,
        );
        respond = () async => answering(reply);

        final Quiz quiz = await repository.generateQuiz(lesson.id);

        expect(quiz.practiceLanguage, isNull);
        expect(quiz.questions.where((q) => q.isSpoken), isEmpty);
        expect(
          quiz.questions.first.explanation,
          'Guten Morgen is for mornings.',
        );
        expect(systemPrompt(requests.single), isNot(contains('spoken')));
      });
    });

    test('fails when no question is usable', () async {
      final Conversation conversation = await repository.save(
        question: 'Q',
        answer: 'A',
      );
      respond = () async => answering('{"questions": []}');

      await expectLater(
        repository.generateQuiz(conversation.id),
        throwsA(
          isA<QuestionException>().having(
            (e) => e.failure,
            'failure',
            QuestionFailure.emptyAnswer,
          ),
        ),
      );
    });
  });
}
