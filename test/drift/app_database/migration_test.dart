// dart format width=80
// ignore_for_file: unused_local_variable, unused_import
import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/database/app_database.dart';

import 'generated/schema.dart';
import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;
import 'generated/schema_v5.dart' as v5;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() {
    verifier = SchemaVerifier(GeneratedHelper());
  });

  group('simple database migrations', () {
    // These simple tests verify all possible schema updates with a simple (no
    // data) migration. This is a quick way to ensure that written database
    // migrations properly alter the schema.
    const List<int> versions = GeneratedHelper.versions;
    for (final (i, fromVersion) in versions.indexed) {
      group('from $fromVersion', () {
        for (final int toVersion in versions.skip(i + 1)) {
          test('to $toVersion', () async {
            final InitializedSchema schema = await verifier.schemaAt(
              fromVersion,
            );
            final db = AppDatabase(schema.newConnection());
            await verifier.migrateAndValidate(db, toVersion);
            await db.close();
          });
        }
      });
    }
  });

  test(
    'v1 to v2 keeps every conversation and adds an empty thread table',
    () async {
      const music = v1.ConversationEntriesData(
        id: 'c-1',
        interest: 'music',
        question: 'Best album?',
        answer: 'Abbey Road',
        createdAt: '2026-01-01T00:00:00.000',
      );
      const general = v1.ConversationEntriesData(
        id: 'c-2',
        question: 'Hello?',
        answer: 'Hi',
        createdAt: '2026-01-02T00:00:00.000',
      );

      await verifier.testWithDataIntegrity(
        oldVersion: 1,
        newVersion: 2,
        createOld: v1.DatabaseAtV1.new,
        createNew: v2.DatabaseAtV2.new,
        openTestedDatabase: AppDatabase.new,
        createItems: (batch, oldDb) {
          batch.insertAll(oldDb.conversationEntries, [music, general]);
        },
        validateItems: (newDb) async {
          expect(await newDb.select(newDb.conversationEntries).get(), [
            for (final v1.ConversationEntriesData row in [music, general])
              v2.ConversationEntriesData(
                id: row.id,
                interest: row.interest,
                question: row.question,
                answer: row.answer,
                createdAt: row.createdAt,
              ),
          ]);
          expect(await newDb.select(newDb.conversationMessages).get(), isEmpty);
        },
      );
    },
  );

  test('v2 to v3 keeps every conversation and message, as quick questions '
      'without notes', () async {
    const conversation = v2.ConversationEntriesData(
      id: 'c-1',
      interest: 'music',
      question: 'Best album?',
      answer: 'Abbey Road',
      createdAt: '2026-01-01T00:00:00.000',
    );
    const reply = v2.ConversationMessagesData(
      id: 'm-1',
      conversationId: 'c-1',
      role: 'model',
      body: 'Because.',
      createdAt: '2026-01-02T00:00:00.000',
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch
          ..insert(oldDb.conversationEntries, conversation)
          ..insert(oldDb.conversationMessages, reply);
      },
      validateItems: (newDb) async {
        expect(await newDb.select(newDb.conversationEntries).get(), [
          v3.ConversationEntriesData(
            id: conversation.id,
            interest: conversation.interest,
            question: conversation.question,
            answer: conversation.answer,
            createdAt: conversation.createdAt,
          ),
        ]);
        expect(await newDb.select(newDb.conversationMessages).get(), [
          v3.ConversationMessagesData(
            id: reply.id,
            conversationId: reply.conversationId,
            role: reply.role,
            body: reply.body,
            createdAt: reply.createdAt,
          ),
        ]);
      },
    );
  });

  test('v4 to v5 gives earlier quizzes the level of their lesson', () async {
    const lesson = v4.ConversationEntriesData(
      id: 'c-1',
      question: 'Jazz',
      answer: 'Swing',
      createdAt: '2026-01-01T00:00:00.000',
      level: 'expert',
    );
    const quick = v4.ConversationEntriesData(
      id: 'c-2',
      question: 'Hi?',
      answer: 'Hi',
      createdAt: '2026-01-01T00:00:00.000',
    );
    const fromLesson = v4.QuizResultsData(
      id: 'q-1',
      conversationId: 'c-1',
      interest: 'music',
      correctCount: 4,
      questionCount: 5,
      createdAt: '2026-01-02T00:00:00.000',
    );
    const fromQuickAnswer = v4.QuizResultsData(
      id: 'q-2',
      conversationId: 'c-2',
      correctCount: 1,
      questionCount: 5,
      createdAt: '2026-01-02T00:00:00.000',
    );
    // Its conversation was deleted: the level is lost.
    const orphan = v4.QuizResultsData(
      id: 'q-3',
      correctCount: 2,
      questionCount: 5,
      createdAt: '2026-01-02T00:00:00.000',
    );

    await verifier.testWithDataIntegrity(
      oldVersion: 4,
      newVersion: 5,
      createOld: v4.DatabaseAtV4.new,
      createNew: v5.DatabaseAtV5.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, oldDb) {
        batch
          ..insertAll(oldDb.conversationEntries, [lesson, quick])
          ..insertAll(oldDb.quizResults, [fromLesson, fromQuickAnswer, orphan]);
      },
      validateItems: (newDb) async {
        final List<v5.QuizResultsData> rows = await (newDb.select(
          newDb.quizResults,
        )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
        expect(rows.map((row) => (row.id, row.level)), [
          ('q-1', 'expert'),
          ('q-2', null),
          ('q-3', null),
        ]);
      },
    );
  });
}
