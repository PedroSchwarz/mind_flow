import 'package:flutter/foundation.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

/// Every topic there is to pick: the built-in ones, then the learner's own
/// in the order they were made.
@immutable
class TopicCatalog {
  const TopicCatalog([this.custom = const []]);

  /// Oldest first.
  final List<CustomTopic> custom;

  List<UserInterest> get all => [
    ...UserInterest.builtIns,
    for (final CustomTopic topic in custom) topic.interest,
  ];

  /// `null` for a built-in topic, or one that was deleted.
  CustomTopic? customOf(UserInterest interest) {
    for (final CustomTopic topic in custom) {
      if (topic.id == interest.id) return topic;
    }
    return null;
  }

  /// How the model is told about [interest]: a custom topic's name, a
  /// built-in one's id.
  String promptName(UserInterest interest) =>
      customOf(interest)?.name ?? interest.id;

  /// [interests] in catalog order, without any that no longer exist.
  List<UserInterest> ordered(Iterable<UserInterest> interests) {
    final Set<UserInterest> wanted = interests.toSet();
    return [
      for (final UserInterest interest in all)
        if (wanted.contains(interest)) interest,
    ];
  }

  @override
  bool operator ==(Object other) =>
      other is TopicCatalog && listEquals(other.custom, custom);

  @override
  int get hashCode => Object.hashAll(custom);
}
