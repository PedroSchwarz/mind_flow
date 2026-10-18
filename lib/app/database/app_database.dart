import 'package:ai_app/app/database/app_database.steps.dart';
import 'package:ai_app/features/conversation/data/tables/conversation_entries.dart';
import 'package:ai_app/features/conversation/data/tables/conversation_messages.dart';
// The generated part maps `ConversationMessages.role` to this enum.
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
// The generated part maps `ConversationEntries.interest` to this enum.
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [ConversationEntries, ConversationMessages])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: stepByStep(
      from1To2: (m, schema) async {
        await m.createTable(schema.conversationMessages);
        await m.createIndex(schema.messageConversationCreatedAt);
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
