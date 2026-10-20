import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String username,
    required Set<UserInterest> interests,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
