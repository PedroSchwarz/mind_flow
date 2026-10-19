import 'package:ai_app/features/conversation/data/models/answer_insights.dart';
import 'package:ai_app/features/conversation/domain/enums/learning_level.dart';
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

    /// Set for lessons; `null` for quick questions.
    LearningLevel? level,

    /// Study notes for [answer]; `null` until they're generated.
    AnswerInsights? insights,
  }) = _Conversation;

  const Conversation._();

  bool get isLesson => level != null;
}
