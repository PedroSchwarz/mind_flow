import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_entries.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

/// One finished quiz. Kept when its conversation is deleted, for progress.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('QuizResultRow')
class QuizResults extends Table {
  TextColumn get id => text()();
  TextColumn get conversationId => text().nullable().references(
    ConversationEntries,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get interest => textEnum<UserInterest>().nullable()();
  IntColumn get correctCount => integer()();
  IntColumn get questionCount => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
