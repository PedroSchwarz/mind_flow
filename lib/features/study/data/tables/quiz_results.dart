import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_entries.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/user/data/converters/user_interest_converter.dart';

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
  TextColumn get interest =>
      text().map(const UserInterestConverter()).nullable()();

  /// The lesson's level; `null` for a quiz on a quick answer. Kept here so
  /// the level suggestion survives deleting the conversation.
  TextColumn get level => textEnum<LearningLevel>().nullable()();
  IntColumn get correctCount => integer()();
  IntColumn get questionCount => integer()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
