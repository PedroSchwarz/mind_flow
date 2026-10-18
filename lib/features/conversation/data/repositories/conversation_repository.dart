import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/stores/conversations_store.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:uuid/uuid.dart';

/// Conversations live only on the device: the database is the source of
/// truth and the UI follows it through [watchRecent].
class ConversationRepository {
  ConversationRepository({
    required ConversationsStore store,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
  }) : _store = store,
       _uuid = uuid,
       _clock = clock ?? DateTime.now;

  static const int recentLimit = 5;

  final ConversationsStore _store;
  final Uuid _uuid;
  final DateTime Function() _clock;

  /// Emits the latest [recentLimit] conversations right away, then again
  /// after every change. All interests when [interest] is `null`.
  Stream<List<Conversation>> watchRecent({UserInterest? interest}) {
    return _store.watchRecent(limit: recentLimit, interest: interest);
  }

  Future<Conversation> save({
    required String question,
    required String answer,
    UserInterest? interest,
  }) async {
    final conversation = Conversation(
      id: _uuid.v4(),
      interest: interest,
      question: question,
      answer: answer,
      createdAt: _clock(),
    );
    await _store.insert(conversation);
    return conversation;
  }

  Future<void> clear() => _store.clear();
}
