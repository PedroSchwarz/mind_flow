import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

part 'lesson_request.freezed.dart';

/// What a new lesson is about. It becomes a conversation once its first
/// answer is saved.
@freezed
abstract class LessonRequest with _$LessonRequest {
  const factory LessonRequest({
    required String topic,
    required UserInterest? interest,
    required LearningLevel level,
  }) = _LessonRequest;
}
