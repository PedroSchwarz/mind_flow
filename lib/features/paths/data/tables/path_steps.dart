import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/data/tables/conversation_entries.dart';
import 'package:mindflow/features/paths/data/tables/learning_paths.dart';

/// The lessons of a learning path, in order. Deleting the path deletes them.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('PathStepRow')
@TableIndex(name: 'path_step_path_position', columns: {#pathId, #position})
@TableIndex(name: 'path_step_conversation', columns: {#conversationId})
class PathSteps extends Table {
  TextColumn get id => text()();
  TextColumn get pathId =>
      text().references(LearningPaths, #id, onDelete: KeyAction.cascade)();

  /// Order within the path, from 0.
  IntColumn get position => integer()();
  TextColumn get title => text()();

  /// What the learner can do after this step, in one sentence.
  TextColumn get objective => text()();

  /// The step's lesson once started; `null` again if it's deleted, so the
  /// step can be taken again. Passing stays.
  TextColumn get conversationId => text().nullable().references(
    ConversationEntries,
    #id,
    onDelete: KeyAction.setNull,
  )();

  /// Best quiz score on the lesson so far, from 0 to 1.
  RealColumn get bestScore => real().nullable()();

  /// When a quiz first scored enough to pass; `null` until then.
  DateTimeColumn get passedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
