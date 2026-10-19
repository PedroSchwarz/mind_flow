import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';

part 'conversation_summary.freezed.dart';

/// A conversation as the history list shows it: the opening exchange plus
/// how far the thread went.
@freezed
abstract class ConversationSummary with _$ConversationSummary {
  const factory ConversationSummary({
    required Conversation conversation,

    /// Questions asked after the opening one.
    required int followUpCount,

    /// When the last message was sent: [Conversation.createdAt] until there
    /// are follow-ups.
    required DateTime lastActivityAt,
  }) = _ConversationSummary;
}
