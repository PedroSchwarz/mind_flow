import 'package:drift/drift.dart';
import 'package:mindflow/features/topics/data/converters/string_list_converter.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';

/// Topics the learner made. Rows elsewhere refer to one by its id in their
/// `interest` column, with no foreign key: the built-in topics have no row.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('CustomTopicRow')
class CustomTopics extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get color => textEnum<TopicColor>()();
  TextColumn get icon => textEnum<TopicIcon>()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get starters => text()
      .map(const StringListConverter())
      .withDefault(const Constant('[]'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
