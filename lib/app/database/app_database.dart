import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:mindflow/app/database/app_database.steps.dart';
import 'package:mindflow/features/conversation/data/converters/answer_insights_converter.dart';
// The generated part maps the `insights` columns to this model.
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_entries.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_messages.dart';
// The generated part maps `ConversationEntries.level` to this enum.
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
// The generated part maps `ConversationMessages.role` to this enum.
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
// The generated part maps the `practiceLanguage` columns to this enum.
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/tables/learning_paths.dart';
import 'package:mindflow/features/paths/data/tables/path_steps.dart';
import 'package:mindflow/features/study/data/tables/quiz_results.dart';
import 'package:mindflow/features/study/data/tables/review_cards.dart';
import 'package:mindflow/features/study/data/tables/review_logs.dart';
// The generated part maps `ReviewLogs.grade` to this enum.
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
// The generated part maps the `starters` column to this converter.
import 'package:mindflow/features/topics/data/converters/string_list_converter.dart';
import 'package:mindflow/features/topics/data/tables/custom_topics.dart';
// The generated part maps `CustomTopics.color` and `.icon` to these enums.
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
// The generated part maps the `interest` columns to this model.
import 'package:mindflow/features/user/data/converters/user_interest_converter.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:path_provider/path_provider.dart';
import 'package:rxdart/rxdart.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    ConversationEntries,
    ConversationMessages,
    QuizResults,
    ReviewCards,
    LearningPaths,
    PathSteps,
    ReviewLogs,
    CustomTopics,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 9;

  /// Emits right away and after every write to [tables], for streams that
  /// read several tables themselves.
  ///
  /// Not a watched `SELECT 1`: drift shares watched queries by their SQL
  /// alone, so two of those on different tables would share one stream and
  /// miss each other's writes.
  Stream<void> watchTables(Iterable<TableInfo<Table, Object?>> tables) {
    return tableUpdates(
      TableUpdateQuery.onAllTables(tables),
    ).map((_) {}).startWith(null);
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.conversationMessages);
        await m.createIndex(schema.messageConversationCreatedAt);
      },
      from2To3: (m, schema) async {
        await m.addColumn(
          schema.conversationEntries,
          schema.conversationEntries.level,
        );
        await m.addColumn(
          schema.conversationEntries,
          schema.conversationEntries.insights,
        );
        await m.addColumn(
          schema.conversationMessages,
          schema.conversationMessages.insights,
        );
      },
      from3To4: (m, schema) async {
        await m.createTable(schema.quizResults);
        await m.createTable(schema.reviewCards);
      },
      from4To5: (m, schema) async {
        await m.addColumn(schema.quizResults, schema.quizResults.level);
        // Earlier quizzes take their lesson's level, where it still exists.
        await customStatement(
          'UPDATE quiz_results SET level = (SELECT level FROM '
          'conversation_entries WHERE id = quiz_results.conversation_id)',
        );
      },
      from5To6: (m, schema) async {
        await m.createTable(schema.learningPaths);
        await m.createTable(schema.pathSteps);
        await m.createIndex(schema.pathStepPathPosition);
        await m.createIndex(schema.pathStepConversation);
      },
      from6To7: (m, schema) async {
        await m.createTable(schema.reviewLogs);
        await m.createIndex(schema.reviewLogReviewedAt);
        // Cards kept only their latest review: log that one.
        await customStatement(
          'INSERT INTO review_logs (id, card_id, grade, reviewed_at) SELECT '
          "'backfill-' || id, id, NULL, last_reviewed_at FROM review_cards "
          'WHERE last_reviewed_at IS NOT NULL',
        );
      },
      from7To8: (m, schema) async {
        await m.createTable(schema.customTopics);
      },
      from8To9: (m, schema) async {
        await m.addColumn(
          schema.learningPaths,
          schema.learningPaths.practiceLanguage,
        );
        await m.addColumn(
          schema.conversationEntries,
          schema.conversationEntries.practiceLanguage,
        );
      },
    ),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static QueryExecutor _open() => driftDatabase(
    name: 'app',
    // Support dir: not user-visible (Documents is, on iOS with file sharing)
    // and not a cache the OS may clear.
    native: const DriftNativeOptions(
      databaseDirectory: getApplicationSupportDirectory,
    ),
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
}
