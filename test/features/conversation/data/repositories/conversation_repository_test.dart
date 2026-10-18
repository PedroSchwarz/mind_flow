import 'package:ai_app/app/database/app_database.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:ai_app/features/conversation/data/stores/conversations_store.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';

void main() {
  late AppDatabase db;
  late Genkit genkit;
  late ConversationRepository repository;
  late DateTime now;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    // `Genkit` is a final class, so it can't be mocked. These tests cover
    // history only, so a real instance without plugins is never called.
    genkit = Genkit(isDevEnv: false, promptDir: null);
    now = DateTime(2026);
    repository = ConversationRepository(
      genkit: genkit,
      store: ConversationsStore(db),
      clock: () => now = now.add(const Duration(minutes: 1)),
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

  test('clear removes every conversation', () async {
    await saveAll([UserInterest.music, null]);
    await repository.clear();

    expect(await repository.watchRecent().first, isEmpty);
  });
}
