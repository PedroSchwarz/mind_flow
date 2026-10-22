import 'package:drift/drift.dart';
import 'package:mindflow/features/conversation/data/converters/answer_insights_converter.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/user/data/converters/user_interest_converter.dart';

/// One question/answer exchange, optionally about one of the user's interests.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('ConversationRow')
@TableIndex(
  name: 'conversation_interest_created_at',
  columns: {#interest, #createdAt},
)
class ConversationEntries extends Table {
  TextColumn get id => text()();

  /// `null` when the question was asked without an interest selected.
  TextColumn get interest =>
      text().map(const UserInterestConverter()).nullable()();
  TextColumn get question => text()();
  TextColumn get answer => text()();
  DateTimeColumn get createdAt => dateTime()();

  /// Set for lessons; `null` for quick questions.
  TextColumn get level => textEnum<LearningLevel>().nullable()();

  /// Study notes for [answer], added after it's saved.
  TextColumn get insights =>
      text().map(const AnswerInsightsConverter()).nullable()();

  /// For lessons practicing a language: the one its marked phrases are in.
  TextColumn get practiceLanguage => textEnum<PracticeLanguage>().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
