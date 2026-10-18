import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation.freezed.dart';

@freezed
abstract class Conversation with _$Conversation {
  const factory Conversation({
    required String id,
    required UserInterest? interest,
    required String question,
    required String answer,
    required DateTime createdAt,
  }) = _Conversation;
}
