import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';

part 'conversation_message.freezed.dart';

@freezed
abstract class ConversationMessage with _$ConversationMessage {
  const factory ConversationMessage({
    required String id,
    required MessageRole role,
    required String text,
    required DateTime createdAt,

    /// Study notes for an answer; `null` for questions and until they're
    /// generated.
    AnswerInsights? insights,
  }) = _ConversationMessage;
}
