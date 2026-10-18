import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_thread.freezed.dart';

/// A conversation with its follow-ups, oldest first.
@freezed
abstract class ConversationThread with _$ConversationThread {
  const factory ConversationThread({
    required Conversation conversation,
    required List<ConversationMessage> replies,
  }) = _ConversationThread;

  const ConversationThread._();

  /// The opening question and answer followed by [replies].
  List<ConversationMessage> get messages => [
    ConversationMessage(
      id: '${conversation.id}-question',
      role: MessageRole.user,
      text: conversation.question,
      createdAt: conversation.createdAt,
    ),
    ConversationMessage(
      id: '${conversation.id}-answer',
      role: MessageRole.model,
      text: conversation.answer,
      createdAt: conversation.createdAt,
    ),
    ...replies,
  ];
}
