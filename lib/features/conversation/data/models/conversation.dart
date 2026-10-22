import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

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

    /// For lessons practicing a language: the one its phrases to hear and
    /// say are in.
    PracticeLanguage? practiceLanguage,
  }) = _Conversation;

  const Conversation._();

  bool get isLesson => level != null;
}
