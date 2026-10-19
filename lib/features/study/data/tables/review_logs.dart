import 'package:drift/drift.dart';
import 'package:mindflow/features/study/data/tables/review_cards.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';

/// Every review of a card, kept for daily activity: a card only holds its
/// latest one. Deleting the card deletes its reviews.
///
/// Registered in `AppDatabase`; its row class and companion are generated
/// there.
@DataClassName('ReviewLogRow')
@TableIndex(name: 'review_log_reviewed_at', columns: {#reviewedAt})
class ReviewLogs extends Table {
  TextColumn get id => text()();
  TextColumn get cardId =>
      text().references(ReviewCards, #id, onDelete: KeyAction.cascade)();

  /// `null` for reviews from before the log, which kept no grade.
  TextColumn get grade => textEnum<ReviewGrade>().nullable()();
  DateTimeColumn get reviewedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
