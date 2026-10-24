import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/backup/data/stores/backup_store.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

void main() {
  late AppDatabase db;
  late BackupStore store;
  final at = DateTime.utc(2026, 10, 24, 9, 30, 15, 250);

  /// A row in every table, with a converter, an enum, a real and a date.
  Future<void> seed(AppDatabase db) async {
    await db
        .into(db.customTopics)
        .insert(
          CustomTopicsCompanion.insert(
            id: 'topic-1',
            name: 'Jazz',
            color: TopicColor.values.first,
            icon: TopicIcon.values.first,
            createdAt: at,
            starters: const Value(['Who was Coltrane?']),
          ),
        );
    await db
        .into(db.conversationEntries)
        .insert(
          ConversationEntriesCompanion.insert(
            id: 'c1',
            question: 'Who was Coltrane?',
            answer: 'A saxophonist.',
            createdAt: at,
            interest: const Value(UserInterest('topic-1')),
            level: const Value(LearningLevel.beginner),
            insights: const Value(
              AnswerInsights(takeaways: ['Tenor sax'], followUps: []),
            ),
          ),
        );
    await db
        .into(db.conversationMessages)
        .insert(
          ConversationMessagesCompanion.insert(
            id: 'm1',
            conversationId: 'c1',
            role: MessageRole.user,
            body: 'And Miles?',
            createdAt: at,
          ),
        );
    await db
        .into(db.learningPaths)
        .insert(
          LearningPathsCompanion.insert(
            id: 'p1',
            goal: 'Jazz history',
            title: 'Jazz',
            summary: 'From bebop on.',
            level: LearningLevel.beginner,
            createdAt: at,
          ),
        );
    await db
        .into(db.pathSteps)
        .insert(
          PathStepsCompanion.insert(
            id: 's1',
            pathId: 'p1',
            position: 0,
            title: 'Bebop',
            objective: 'Name its players.',
            conversationId: const Value('c1'),
            bestScore: const Value(0.75),
          ),
        );
    await db
        .into(db.quizResults)
        .insert(
          QuizResultsCompanion.insert(
            id: 'q1',
            conversationId: const Value('c1'),
            correctCount: 3,
            questionCount: 4,
            createdAt: at,
          ),
        );
    await db
        .into(db.reviewCards)
        .insert(
          ReviewCardsCompanion.insert(
            id: 'r1',
            front: 'Coltrane played?',
            back: 'Tenor sax',
            easeFactor: 2.5,
            intervalDays: 1,
            repetitions: 1,
            dueAt: at,
            createdAt: at,
          ),
        );
    await db
        .into(db.reviewLogs)
        .insert(
          ReviewLogsCompanion.insert(
            id: 'l1',
            cardId: 'r1',
            grade: const Value(ReviewGrade.good),
            reviewedAt: at,
          ),
        );
  }

  // The restore test opens a second database on purpose.
  setUpAll(() => driftRuntimeOptions.dontWarnAboutMultipleDatabases = true);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    store = BackupStore(db);
  });

  tearDown(() => db.close());

  test('exports every table', () async {
    final BackupTables tables = await store.exportAll();

    expect(tables.keys.toSet(), {
      for (final table in db.allTables) table.actualTableName,
    });
  });

  test(
    'restores what it exported into another database, through JSON',
    () async {
      await seed(db);
      final BackupTables exported = await store.exportAll();
      // What a backup goes through.
      final json = jsonDecode(jsonEncode(exported)) as Map<String, Object?>;
      final BackupTables decoded = {
        for (final MapEntry(:key, :value) in json.entries)
          key: (value! as List<Object?>).cast<Map<String, Object?>>(),
      };

      final other = AppDatabase(NativeDatabase.memory());
      addTearDown(other.close);
      await BackupStore(other).replaceAll(decoded);

      expect(await BackupStore(other).exportAll(), exported);
      final ConversationRow conversation = await other
          .select(other.conversationEntries)
          .getSingle();
      expect(conversation.interest, const UserInterest('topic-1'));
      expect(conversation.insights?.takeaways, ['Tenor sax']);
      expect(conversation.createdAt, at);
      final PathStepRow step = await other.select(other.pathSteps).getSingle();
      expect(step.bestScore, 0.75);
    },
  );

  test('replaces what was there', () async {
    await db
        .into(db.conversationEntries)
        .insert(
          ConversationEntriesCompanion.insert(
            id: 'old',
            question: 'Old?',
            answer: 'Yes.',
            createdAt: at,
          ),
        );

    await store.replaceAll({
      'conversation_entries': [
        {
          'id': 'new',
          'question': 'New?',
          'answer': 'Yes.',
          'created_at': at.toIso8601String(),
        },
      ],
    });

    final List<ConversationRow> rows = await db
        .select(db.conversationEntries)
        .get();
    expect(rows.map((r) => r.id), ['new']);
  });

  test('a row without a newer column takes its default', () async {
    await store.replaceAll({
      'custom_topics': [
        {
          'id': 'topic-1',
          'name': 'Jazz',
          'color': TopicColor.values.first.name,
          'icon': TopicIcon.values.first.name,
          'created_at': at.toIso8601String(),
        },
      ],
    });

    final CustomTopicRow topic = await db.select(db.customTopics).getSingle();
    expect(topic.starters, isEmpty);
  });

  test('a row that does not fit changes nothing', () async {
    await seed(db);
    final BackupTables before = await store.exportAll();

    await expectLater(
      store.replaceAll({
        'conversation_entries': [
          {'id': 'x', 'unknown_column': 1},
        ],
      }),
      throwsFormatException,
    );
    await expectLater(
      store.replaceAll({
        'conversation_entries': [
          {
            'id': 'x',
            'question': ['not', 'text'],
            'answer': '',
            'created_at': '',
          },
        ],
      }),
      throwsFormatException,
    );

    expect(await store.exportAll(), before);
  });

  test('watchers see the restored rows', () async {
    final counts = <int>[];
    final StreamSubscription<int> subscription = db
        .select(db.conversationEntries)
        .watch()
        .map((rows) => rows.length)
        .listen(counts.add);
    addTearDown(subscription.cancel);
    await pumpEventQueue();
    expect(counts, [0]);

    await store.replaceAll({
      'conversation_entries': [
        {
          'id': 'c1',
          'question': 'Q?',
          'answer': 'A.',
          'created_at': at.toIso8601String(),
        },
      ],
    });
    await pumpEventQueue();

    expect(counts.last, 1);
  });
}
