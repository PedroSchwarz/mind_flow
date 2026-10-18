import 'package:ai_app/app/database/app_database.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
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
