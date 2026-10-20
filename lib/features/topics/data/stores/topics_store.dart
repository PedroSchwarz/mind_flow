import 'package:drift/drift.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';

/// All SQL for custom topics. Repositories use this, never the table
/// directly.
class TopicsStore {
  TopicsStore(this._db);

  final AppDatabase _db;

  /// Every custom topic, oldest first, right away and after every change.
  Stream<List<CustomTopic>> watchAll() {
    final SimpleSelectStatement<$CustomTopicsTable, CustomTopicRow> query =
        _db.select(_db.customTopics)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
    return query.watch().map((rows) => rows.map(_toModel).toList());
  }

  Future<void> insert(CustomTopic topic) {
    return _db
        .into(_db.customTopics)
        .insert(
          CustomTopicsCompanion.insert(
            id: topic.id,
            name: topic.name,
            color: topic.color,
            icon: topic.icon,
            createdAt: topic.createdAt,
            starters: Value(topic.starters),
          ),
        );
  }

  /// Its name, color, icon and starters; the id and creation time stay.
  Future<void> update(CustomTopic topic) {
    return (_db.update(
      _db.customTopics,
    )..where((t) => t.id.equals(topic.id))).write(
      CustomTopicsCompanion(
        name: Value(topic.name),
        color: Value(topic.color),
        icon: Value(topic.icon),
        starters: Value(topic.starters),
      ),
    );
  }

  /// Sets [starters] on topic [id] only while it's still named [name]:
  /// they're about that name, not a later one.
  Future<void> updateStarters(
    String id, {
    required String name,
    required List<String> starters,
  }) {
    return (_db.update(_db.customTopics)
          ..where((t) => t.id.equals(id) & t.name.equals(name)))
        .write(CustomTopicsCompanion(starters: Value(starters)));
  }

  /// Deletes topic [id]. What was about it stays, about no topic in
  /// particular, as if it had been asked without one.
  Future<void> delete(String id) {
    return _db.transaction(() async {
      await (_db.delete(_db.customTopics)..where((t) => t.id.equals(id))).go();
      for (final table in const [
        'conversation_entries',
        'quiz_results',
        'review_cards',
        'learning_paths',
      ]) {
        await _db.customUpdate(
          'UPDATE $table SET interest = NULL WHERE interest = ?',
          variables: [Variable.withString(id)],
          updates: {
            _db.conversationEntries,
            _db.quizResults,
            _db.reviewCards,
            _db.learningPaths,
          },
          updateKind: UpdateKind.update,
        );
      }
    });
  }

  /// Deletes every custom topic.
  Future<void> clear() => _db.delete(_db.customTopics).go();

  static CustomTopic _toModel(CustomTopicRow row) {
    return CustomTopic(
      id: row.id,
      name: row.name,
      color: row.color,
      icon: row.icon,
      createdAt: row.createdAt,
      starters: row.starters,
    );
  }
}
