import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_message.freezed.dart';

@freezed
abstract class ConversationMessage with _$ConversationMessage {
  const factory ConversationMessage({
    required String id,
    required MessageRole role,
    required String text,
    required DateTime createdAt,
  }) = _ConversationMessage;
}
