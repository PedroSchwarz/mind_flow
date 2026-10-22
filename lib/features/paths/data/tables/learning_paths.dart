import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/user/data/converters/user_interest_converter.dart';

/// A learning path: a goal broken into lessons taken one after another. Its
/// steps are in `PathSteps`.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('PathRow')
class LearningPaths extends Table {
  TextColumn get id => text()();

  /// What the learner asked for, as typed.
  TextColumn get goal => text()();
  TextColumn get title => text()();
  TextColumn get summary => text()();
  TextColumn get interest =>
      text().map(const UserInterestConverter()).nullable()();
  TextColumn get level => textEnum<LearningLevel>()();
  DateTimeColumn get createdAt => dateTime()();

  /// The language its lessons practice speaking; `null` for most paths.
  TextColumn get practiceLanguage => textEnum<PracticeLanguage>().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
