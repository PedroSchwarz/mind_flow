import 'package:ai_app/app/database/app_database.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:drift/drift.dart';

/// All SQL for conversations. Repositories use this, never the table directly.
class ConversationsStore {
  ConversationsStore(this._db);

  final AppDatabase _db;

  /// Newest first. Every conversation when [interest] is `null`, otherwise
  /// only the ones about [interest].
  Stream<List<Conversation>> watchRecent({
    required int limit,
    UserInterest? interest,
  }) {
    final SimpleSelectStatement<$ConversationEntriesTable, ConversationRow>
    query = _db.select(_db.conversationEntries)
      ..orderBy([
        (t) => OrderingTerm.desc(t.createdAt),
        (t) => OrderingTerm.asc(t.id),
      ])
      ..limit(limit);
    if (interest != null) {
      query.where((t) => t.interest.equalsValue(interest));
    }

    return query.watch().map((rows) => rows.map(_toModel).toList());
  }

  /// Emits `null` once the conversation is deleted.
  Stream<Conversation?> watchConversation(String id) {
    return (_db.select(_db.conversationEntries)..where((t) => t.id.equals(id)))
        .watchSingleOrNull()
        .map((row) => row == null ? null : _toModel(row));
  }

  /// Follow-ups of a conversation, oldest first.
  Stream<List<ConversationMessage>> watchMessages(String conversationId) {
    final SimpleSelectStatement<$ConversationMessagesTable, MessageRow> query =
        _db.select(_db.conversationMessages)
          ..where((t) => t.conversationId.equals(conversationId))
          ..orderBy([
            (t) => OrderingTerm.asc(t.createdAt),
            (t) => OrderingTerm.asc(t.id),
          ]);
    return query.watch().map((rows) => rows.map(_toMessage).toList());
  }

  /// One batch, so watchers see the question and its answer together.
  Future<void> insertMessages(
    String conversationId,
    List<ConversationMessage> messages,
  ) {
    return _db.batch((batch) {
      batch.insertAll(_db.conversationMessages, [
        for (final ConversationMessage message in messages)
          ConversationMessagesCompanion.insert(
            id: message.id,
            conversationId: conversationId,
            role: message.role,
            body: message.text,
            createdAt: message.createdAt,
          ),
      ]);
    });
  }

  Future<void> insert(Conversation conversation) {
    return _db
        .into(_db.conversationEntries)
        .insert(
          ConversationEntriesCompanion.insert(
            id: conversation.id,
            interest: Value(conversation.interest),
            question: conversation.question,
            answer: conversation.answer,
            createdAt: conversation.createdAt,
          ),
        );
  }

  Future<void> delete(String id) {
    return (_db.delete(
      _db.conversationEntries,
    )..where((t) => t.id.equals(id))).go();
  }

  Future<void> clear() => _db.delete(_db.conversationEntries).go();

  static ConversationMessage _toMessage(MessageRow row) {
    return ConversationMessage(
      id: row.id,
      role: row.role,
      text: row.body,
      createdAt: row.createdAt,
    );
  }

  static Conversation _toModel(ConversationRow row) {
    return Conversation(
      id: row.id,
      interest: row.interest,
      question: row.question,
      answer: row.answer,
      createdAt: row.createdAt,
    );
  }
}
