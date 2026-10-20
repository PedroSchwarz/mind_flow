import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/data/stores/topics_store.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

void main() {
  late AppDatabase db;
  late Genkit genkit;
  late _MockUserRepository userRepository;
  late TopicRepository repository;
  late DateTime now;

  /// Requests the fake model received, and what it answers with.
  late List<ModelRequest> requests;
  late Future<ModelResponse> Function() respond;

  ModelResponse questions(List<String> questions) => ModelResponse(
    finishReason: FinishReason.stop,
    message: Message(
      role: Role.model,
      content: [
        TextPart(text: jsonEncode({'questions': questions})),
      ],
    ),
  );

  setUp(() async {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    // `Genkit` is a final class, so it can't be mocked: a real instance with
    // a fake model instead.
    genkit = Genkit(plugins: [RetryPlugin()], isDevEnv: false, promptDir: null);
    requests = [];
    respond = () async => questions(['Why castle early?', 'What is a fork?']);
    genkit.defineModel(
      name: 'googleai/fake',
      fn: (request, context) {
        requests.add(request);
        return respond();
      },
    );
    userRepository = _MockUserRepository();
    when(() => userRepository.currentUser).thenReturn(null);
    now = DateTime(2026, 10, 20);
    repository = TopicRepository(
      store: TopicsStore(db),
      userRepository: userRepository,
      genkit: genkit,
      model: 'fake',
      clock: () => now = now.add(const Duration(minutes: 1)),
    );
    await repository.load();
  });

  tearDown(() async {
    await repository.dispose();
    await db.close();
    await genkit.shutdown();
  });

  Future<CustomTopic> chess() => repository.create(
    name: '  Chess   openings ',
    color: .teal,
    icon: .chess,
    languageCode: 'es',
  );

  /// The catalog once [test] holds.
  Future<TopicCatalog> until(bool Function(TopicCatalog catalog) test) =>
      repository.catalog.firstWhere(test);

  test('starts with only the built-in topics', () {
    expect(repository.current.custom, isEmpty);
    expect(repository.current.all, UserInterest.builtIns);
  });

  test('a new topic joins the catalog after the built-in ones', () async {
    final CustomTopic topic = await chess();

    final TopicCatalog catalog = await until((c) => c.custom.isNotEmpty);
    expect(topic.name, 'Chess openings');
    expect(catalog.all, [...UserInterest.builtIns, topic.interest]);
    expect(catalog.customOf(topic.interest)?.icon, TopicIcon.chess);
    expect(catalog.promptName(topic.interest), 'Chess openings');
    expect(catalog.promptName(UserInterest.music), 'music');
  });

  test(
    'writes its starter questions in the background, in its language',
    () async {
      final CustomTopic topic = await chess();

      final TopicCatalog catalog = await until(
        (c) => c.customOf(topic.interest)?.starters.isNotEmpty ?? false,
      );
      expect(catalog.customOf(topic.interest)?.starters, [
        'Why castle early?',
        'What is a fork?',
      ]);
      final String system = requests.single.messages.first.text;
      expect(system, contains('"es"'));
      expect(requests.single.messages.last.text, 'Chess openings');
    },
  );

  test('keeps the topic without starters when they fail', () async {
    respond = () async => throw Exception('offline');

    final CustomTopic topic = await chess();
    await pumpEventQueue();

    expect(repository.current.customOf(topic.interest)?.starters, isEmpty);
  });

  test('a new name gets new starters; a new color keeps them', () async {
    final CustomTopic topic = await chess();
    await until((c) => c.custom.firstOrNull?.starters.isNotEmpty ?? false);

    final CustomTopic recolored = await repository.update(
      repository.current.custom.single.copyWith(color: .red),
      languageCode: 'en',
    );
    expect(recolored.starters, hasLength(2));
    expect(requests, hasLength(1));

    respond = () async => questions(['Who was Tal?']);
    await repository.update(
      recolored.copyWith(name: 'Chess history'),
      languageCode: 'en',
    );
    final TopicCatalog catalog = await until(
      (c) => c.custom.single.starters.length == 1,
    );
    expect(catalog.customOf(topic.interest)?.name, 'Chess history');
    expect(catalog.custom.single.starters, ['Who was Tal?']);
  });

  test('deleting keeps what was about it, without a topic', () async {
    final CustomTopic topic = await chess();
    await until((c) => c.custom.isNotEmpty);
    await ConversationsStore(db).insert(
      Conversation(
        id: 'c-1',
        interest: topic.interest,
        question: 'Best opening?',
        answer: 'e4',
        createdAt: now,
      ),
    );
    const user = User(id: 'u-1', username: 'Ana', interests: {});
    final User following = user.copyWith(
      interests: {UserInterest.music, topic.interest},
    );
    when(() => userRepository.currentUser).thenReturn(following);
    when(
      () => userRepository.update(interests: any(named: 'interests')),
    ).thenAnswer((_) async => user);

    await repository.delete(topic.interest);

    final TopicCatalog catalog = await until((c) => c.custom.isEmpty);
    expect(catalog.custom, isEmpty);
    final Conversation? kept = await ConversationsStore(
      db,
    ).watchConversation('c-1').first;
    expect(kept?.interest, isNull);
    verify(
      () => userRepository.update(interests: {UserInterest.music}),
    ).called(1);
  });

  test('stops at the limit', () async {
    for (var i = 0; i < TopicRepository.maxCustom; i++) {
      await repository.create(
        name: 'Topic $i',
        color: .blue,
        icon: .menuBook,
        languageCode: 'en',
      );
    }
    await until((c) => c.custom.length == TopicRepository.maxCustom);

    expect(repository.canCreate, isFalse);
    expect(chess, throwsStateError);
  });
}
