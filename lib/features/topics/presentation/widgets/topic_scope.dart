import 'package:flutter/widgets.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';

/// Hands the [TopicCatalog] down the tree, so any widget can show a topic's
/// name, color and icon, and rebuilds when the learner changes one.
class TopicScope extends InheritedWidget {
  const TopicScope({required this.catalog, required super.child, super.key});

  final TopicCatalog catalog;

  /// The nearest catalog; only the built-in topics when there's none, as in
  /// tests that don't need custom ones.
  static TopicCatalog of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<TopicScope>()?.catalog ??
        const TopicCatalog();
  }

  @override
  bool updateShouldNotify(TopicScope oldWidget) => catalog != oldWidget.catalog;
}
