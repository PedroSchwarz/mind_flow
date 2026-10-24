import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_account.freezed.dart';

/// The account the learner signed in with: what's needed to show who it is
/// and, later, to sync their data under its [id].
@freezed
abstract class AuthAccount with _$AuthAccount {
  const factory AuthAccount({required String id, String? email, String? name}) =
      _AuthAccount;
}
