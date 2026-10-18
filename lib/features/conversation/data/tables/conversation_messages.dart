import 'package:ai_app/features/conversation/data/tables/conversation_entries.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:drift/drift.dart';

/// Follow-up messages of a conversation. The first question and answer stay
/// in [ConversationEntries]; deleting the conversation deletes these too.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('MessageRow')
@TableIndex(
  name: 'message_conversation_created_at',
  columns: {#conversationId, #createdAt},
)
class ConversationMessages extends Table {
  TextColumn get id => text()();
  TextColumn get conversationId => text().references(
    ConversationEntries,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get role => textEnum<MessageRole>()();
  TextColumn get body => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
