import 'package:drift/drift.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';

/// All SQL for learning paths. Repositories use this, never the tables
/// directly.
class PathsStore {
  PathsStore(this._db);

  final AppDatabase _db;

  /// The path and its steps in one transaction, so watchers never see a
  /// path without steps.
  Future<void> insert(LearningPath path) {
    return _db.transaction(() async {
      await _db
          .into(_db.learningPaths)
          .insert(
            LearningPathsCompanion.insert(
              id: path.id,
              goal: path.goal,
              title: path.title,
              summary: path.summary,
              interest: Value(path.interest),
              level: path.level,
              createdAt: path.createdAt,
              practiceLanguage: Value(path.practiceLanguage),
            ),
          );
      await _db.batch((batch) {
        batch.insertAll(_db.pathSteps, [
          for (final (int position, PathStep step) in path.steps.indexed)
            PathStepsCompanion.insert(
              id: step.id,
              pathId: path.id,
              position: position,
              title: step.title,
              objective: step.objective,
              conversationId: Value(step.conversationId),
              bestScore: Value(step.bestScore),
              passedAt: Value(step.passedAt),
            ),
        ]);
      });
    });
  }

  /// Every path, newest first, right away and after every change to a path
  /// or step.
  Stream<List<LearningPath>> watchAll() {
    return _changes().asyncMap((_) => _read());
  }

  /// One path, right away and after every change; `null` once deleted.
  Stream<LearningPath?> watch(String id) {
    return _changes().asyncMap((_) async => (await _read(id: id)).firstOrNull);
  }

  /// The path holding the step whose lesson is [conversationId], with that
  /// step's index; `null` when the lesson isn't part of a path.
  Future<(LearningPath, int)?> findByLesson(String conversationId) async {
    final PathStepRow? row =
        await (_db.select(_db.pathSteps)
              ..where((t) => t.conversationId.equals(conversationId))
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    final LearningPath? path = (await _read(id: row.pathId)).firstOrNull;
    if (path == null) return null;
    return (path, path.steps.indexWhere((step) => step.id == row.id));
  }

  Future<void> linkLesson(String stepId, String conversationId) {
    return (_db.update(_db.pathSteps)..where((t) => t.id.equals(stepId))).write(
      PathStepsCompanion(conversationId: Value(conversationId)),
    );
  }

  /// [language] `null` turns speaking practice off.
  Future<void> updatePracticeLanguage(
    String pathId,
    PracticeLanguage? language,
  ) {
    return (_db.update(_db.learningPaths)..where((t) => t.id.equals(pathId)))
        .write(LearningPathsCompanion(practiceLanguage: Value(language)));
  }

  Future<void> updateResult(
    String stepId, {
    required double bestScore,
    required DateTime? passedAt,
  }) {
    return (_db.update(_db.pathSteps)..where((t) => t.id.equals(stepId))).write(
      PathStepsCompanion(
        bestScore: Value(bestScore),
        passedAt: Value(passedAt),
      ),
    );
  }

  /// Deletes the path; its steps go with it.
  Future<void> delete(String id) {
    return (_db.delete(_db.learningPaths)..where((t) => t.id.equals(id))).go();
  }

  /// Deletes every path and step.
  Future<void> clear() => _db.delete(_db.learningPaths).go();

  Stream<void> _changes() {
    return _db.watchTables([_db.learningPaths, _db.pathSteps]);
  }

  /// Paths newest first with their steps in order; only [id] when given.
  Future<List<LearningPath>> _read({String? id}) {
    return _db.transaction(() async {
      final List<PathRow> pathRows =
          await (_db.select(_db.learningPaths)
                ..where(
                  (t) => id == null ? const Constant(true) : t.id.equals(id),
                )
                ..orderBy([(t) => OrderingTerm.desc(t.createdAt.unixepoch)]))
              .get();
      final List<PathStepRow> stepRows =
          await (_db.select(_db.pathSteps)
                ..where(
                  (t) => t.pathId.isIn([for (final row in pathRows) row.id]),
                )
                ..orderBy([(t) => OrderingTerm.asc(t.position)]))
              .get();

      final Map<String, List<PathStep>> stepsByPath = {};
      for (final row in stepRows) {
        (stepsByPath[row.pathId] ??= []).add(
          PathStep(
            id: row.id,
            title: row.title,
            objective: row.objective,
            conversationId: row.conversationId,
            bestScore: row.bestScore,
            passedAt: row.passedAt,
          ),
        );
      }
      return [
        for (final PathRow row in pathRows)
          LearningPath(
            id: row.id,
            goal: row.goal,
            title: row.title,
            summary: row.summary,
            interest: row.interest,
            level: row.level,
            createdAt: row.createdAt,
            steps: stepsByPath[row.id] ?? const [],
            practiceLanguage: row.practiceLanguage,
          ),
      ];
    });
  }
}
