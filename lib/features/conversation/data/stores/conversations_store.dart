import 'package:drift/drift.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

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

  /// Every conversation with its thread's size, most recently active first.
  /// Only the ones about [interest] when it's set, and only lessons when
  /// [lessonsOnly].
  Stream<List<ConversationSummary>> watchSummaries({
    UserInterest? interest,
    bool lessonsOnly = false,
  }) {
    final $ConversationEntriesTable conversations = _db.conversationEntries;
    final $ConversationMessagesTable messages = _db.conversationMessages;
    final Expression<int> messageCount = messages.id.count();
    final Expression<DateTime> lastMessageAt = messages.createdAt.max();
    // Compared as epoch seconds: dates are stored as ISO text with an offset,
    // which doesn't sort as text across time zones. No follow-ups: the max is
    // NULL, so the conversation's own date counts.
    final Expression<int> lastActivity = coalesce([
      messages.createdAt.unixepoch.max(),
      conversations.createdAt.unixepoch,
    ]);

    final JoinedSelectStatement<HasResultSet, dynamic> query =
        _db.select(conversations).join([
            leftOuterJoin(
              messages,
              messages.conversationId.equalsExp(conversations.id),
              useColumns: false,
            ),
          ])
          ..addColumns([messageCount, lastMessageAt])
          ..groupBy([conversations.id])
          ..orderBy([
            OrderingTerm.desc(lastActivity),
            OrderingTerm.desc(conversations.createdAt),
            OrderingTerm.asc(conversations.id),
          ]);
    if (interest != null) {
      query.where(conversations.interest.equalsValue(interest));
    }
    if (lessonsOnly) query.where(conversations.level.isNotNull());

    return query.watch().map(
      (rows) => [
        for (final TypedResult row in rows)
          _toSummary(
            _toModel(row.readTable(conversations)),
            messageCount: row.read(messageCount) ?? 0,
            lastMessageAt: row.read(lastMessageAt),
          ),
      ],
    );
  }

  static ConversationSummary _toSummary(
    Conversation conversation, {
    required int messageCount,
    required DateTime? lastMessageAt,
  }) {
    return ConversationSummary(
      conversation: conversation,
      // Every follow-up is a question and its answer.
      followUpCount: messageCount ~/ 2,
      lastActivityAt: lastMessageAt ?? conversation.createdAt,
    );
  }

  /// How many conversations there are, updated after every change.
  Stream<int> watchCount() {
    final Expression<int> count = _db.conversationEntries.id.count();
    return (_db.selectOnly(
      _db.conversationEntries,
    )..addColumns([count])).watchSingle().map((row) => row.read(count) ?? 0);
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
            insights: Value(message.insights),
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
            level: Value(conversation.level),
            insights: Value(conversation.insights),
            practiceLanguage: Value(conversation.practiceLanguage),
          ),
        );
  }

  /// Study notes for the opening answer of conversation [id].
  Future<void> updateInsights(String id, AnswerInsights insights) {
    return (_db.update(_db.conversationEntries)..where((t) => t.id.equals(id)))
        .write(ConversationEntriesCompanion(insights: Value(insights)));
  }

  /// Study notes for the answer stored as message [id].
  Future<void> updateMessageInsights(String id, AnswerInsights insights) {
    return (_db.update(_db.conversationMessages)..where((t) => t.id.equals(id)))
        .write(ConversationMessagesCompanion(insights: Value(insights)));
  }

  Future<void> delete(String id) {
    return (_db.delete(
      _db.conversationEntries,
    )..where((t) => t.id.equals(id))).go();
  }

  /// Deletes every conversation; their follow-ups go with them (cascade).
  Future<void> clear() => _db.delete(_db.conversationEntries).go();

  static ConversationMessage _toMessage(MessageRow row) {
    return ConversationMessage(
      id: row.id,
      role: row.role,
      text: row.body,
      createdAt: row.createdAt,
      insights: row.insights,
    );
  }

  static Conversation _toModel(ConversationRow row) {
    return Conversation(
      id: row.id,
      interest: row.interest,
      question: row.question,
      answer: row.answer,
      createdAt: row.createdAt,
      level: row.level,
      insights: row.insights,
      practiceLanguage: row.practiceLanguage,
    );
  }
}
