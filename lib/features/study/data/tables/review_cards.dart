import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_entries.dart';
import 'package:mindflow/features/user/data/converters/user_interest_converter.dart';

/// Cards to review with spaced repetition. Kept when their conversation is
/// deleted: what was learned stays.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('ReviewCardRow')
class ReviewCards extends Table {
  TextColumn get id => text()();
  TextColumn get conversationId => text().nullable().references(
    ConversationEntries,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get interest =>
      text().map(const UserInterestConverter()).nullable()();
  TextColumn get front => text()();
  TextColumn get back => text()();
  RealColumn get easeFactor => real()();
  IntColumn get intervalDays => integer()();
  IntColumn get repetitions => integer()();
  DateTimeColumn get dueAt => dateTime()();
  DateTimeColumn get lastReviewedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
