import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';

part 'conversation_thread.freezed.dart';

/// A conversation with its follow-ups, oldest first.
@freezed
abstract class ConversationThread with _$ConversationThread {
  const factory ConversationThread({
    required Conversation conversation,
    required List<ConversationMessage> replies,
  }) = _ConversationThread;

  const ConversationThread._();

  /// The most recent question: the opening one until there are follow-ups.
  String get latestQuestion => _latest(MessageRole.user, conversation.question);

  /// The most recent answer: the opening one until there are follow-ups.
  String get latestAnswer => _latest(MessageRole.model, conversation.answer);

  /// Study notes for [latestAnswer]; `null` until they're generated.
  AnswerInsights? get latestInsights {
    for (final ConversationMessage message in replies.reversed) {
      if (message.role == MessageRole.model) return message.insights;
    }
    return conversation.insights;
  }

  /// Questions asked after the opening one.
  int get followUpCount =>
      replies.where((message) => message.role == MessageRole.user).length;

  String _latest(MessageRole role, String opening) {
    for (final ConversationMessage message in replies.reversed) {
      if (message.role == role) return message.text;
    }
    return opening;
  }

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
      insights: conversation.insights,
    ),
    ...replies,
  ];
}
