import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'custom_topic.freezed.dart';

/// A topic the learner made, next to the built-in ones.
@freezed
abstract class CustomTopic with _$CustomTopic {
  const factory CustomTopic({
    required String id,

    /// As the learner typed it; shown untranslated.
    required String name,
    required TopicColor color,
    required TopicIcon icon,
    required DateTime createdAt,

    /// Questions to start with on Home, written for it when it's made.
    /// Empty until then, or when they couldn't be written.
    @Default(<String>[]) List<String> starters,
  }) = _CustomTopic;

  const CustomTopic._();

  UserInterest get interest => UserInterest(id);
}
