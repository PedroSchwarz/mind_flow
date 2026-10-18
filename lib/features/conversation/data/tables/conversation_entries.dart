import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:drift/drift.dart';

/// One question/answer exchange, optionally about one of the user's interests.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('ConversationRow')
@TableIndex(
  name: 'conversation_interest_created_at',
  columns: {#interest, #createdAt},
)
class ConversationEntries extends Table {
  TextColumn get id => text()();

  /// `null` when the question was asked without an interest selected.
  TextColumn get interest => textEnum<UserInterest>().nullable()();
  TextColumn get question => text()();
  TextColumn get answer => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
