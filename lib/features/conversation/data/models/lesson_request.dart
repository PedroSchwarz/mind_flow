import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'lesson_request.freezed.dart';

/// What a new lesson is about. It becomes a conversation once its first
/// answer is saved.
@freezed
abstract class LessonRequest with _$LessonRequest {
  const factory LessonRequest({
    required String topic,
    required UserInterest? interest,
    required LearningLevel level,

    /// The learning path step this lesson teaches; `null` for a lesson on
    /// its own.
    String? pathStepId,

    /// Where the lesson sits in its path, told to the model so it builds on
    /// the earlier steps.
    String? curriculum,

    /// The language the lesson practices hearing and saying, from its path.
    PracticeLanguage? practiceLanguage,

    /// A photo or PDF the lesson teaches from. With it, [topic] may be
    /// empty: the attachment's subject is named first.
    Attachment? attachment,
  }) = _LessonRequest;
}
