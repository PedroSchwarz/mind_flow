import 'package:drift/drift.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

/// Stores a [UserInterest] as its id. A built-in one's id is the enum name
/// it was stored as before custom topics, so older rows still read.
class UserInterestConverter extends TypeConverter<UserInterest, String> {
  const UserInterestConverter();

  @override
  UserInterest fromSql(String fromDb) => UserInterest(fromDb);

  @override
  String toSql(UserInterest value) => value.id;
}
