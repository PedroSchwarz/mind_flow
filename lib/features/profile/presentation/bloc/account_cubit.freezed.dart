// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountState {

/// `null` until it's read from the database.
 int? get conversationCount; AccountStatus get status;/// The account signed in with; `null` when there's none.
 AuthAccount? get account;/// What this device can sign in with; empty where accounts aren't
/// offered.
 List<SignInMethod> get signInMethods;/// The method being signed in with, for its button's spinner.
 SignInMethod? get signingInWith;/// Why the last sign-in failed, with [AccountStatus.signInFailed].
 SignInFailure? get signInFailure;/// Why deleting the account failed, with
/// [AccountStatus.deleteAccountFailed].
 DeleteAccountFailure? get deleteFailure;
/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountStateCopyWith<AccountState> get copyWith => _$AccountStateCopyWithImpl<AccountState>(this as AccountState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountState&&(identical(other.conversationCount, conversationCount) || other.conversationCount == conversationCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.account, account) || other.account == account)&&const DeepCollectionEquality().equals(other.signInMethods, signInMethods)&&(identical(other.signingInWith, signingInWith) || other.signingInWith == signingInWith)&&(identical(other.signInFailure, signInFailure) || other.signInFailure == signInFailure)&&(identical(other.deleteFailure, deleteFailure) || other.deleteFailure == deleteFailure));
}


@override
int get hashCode => Object.hash(runtimeType,conversationCount,status,account,const DeepCollectionEquality().hash(signInMethods),signingInWith,signInFailure,deleteFailure);

@override
String toString() {
  return 'AccountState(conversationCount: $conversationCount, status: $status, account: $account, signInMethods: $signInMethods, signingInWith: $signingInWith, signInFailure: $signInFailure, deleteFailure: $deleteFailure)';
}


}

/// @nodoc
abstract mixin class $AccountStateCopyWith<$Res>  {
  factory $AccountStateCopyWith(AccountState value, $Res Function(AccountState) _then) = _$AccountStateCopyWithImpl;
@useResult
$Res call({
 int? conversationCount, AccountStatus status, AuthAccount? account, List<SignInMethod> signInMethods, SignInMethod? signingInWith, SignInFailure? signInFailure, DeleteAccountFailure? deleteFailure
});


$AuthAccountCopyWith<$Res>? get account;

}
/// @nodoc
class _$AccountStateCopyWithImpl<$Res>
    implements $AccountStateCopyWith<$Res> {
  _$AccountStateCopyWithImpl(this._self, this._then);

  final AccountState _self;
  final $Res Function(AccountState) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? conversationCount = freezed,Object? status = null,Object? account = freezed,Object? signInMethods = null,Object? signingInWith = freezed,Object? signInFailure = freezed,Object? deleteFailure = freezed,}) {
  return _then(_self.copyWith(
conversationCount: freezed == conversationCount ? _self.conversationCount : conversationCount // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AuthAccount?,signInMethods: null == signInMethods ? _self.signInMethods : signInMethods // ignore: cast_nullable_to_non_nullable
as List<SignInMethod>,signingInWith: freezed == signingInWith ? _self.signingInWith : signingInWith // ignore: cast_nullable_to_non_nullable
as SignInMethod?,signInFailure: freezed == signInFailure ? _self.signInFailure : signInFailure // ignore: cast_nullable_to_non_nullable
as SignInFailure?,deleteFailure: freezed == deleteFailure ? _self.deleteFailure : deleteFailure // ignore: cast_nullable_to_non_nullable
as DeleteAccountFailure?,
  ));
}
/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthAccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AuthAccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}


/// Adds pattern-matching-related methods to [AccountState].
extension AccountStatePatterns on AccountState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountState value)  $default,){
final _that = this;
switch (_that) {
case _AccountState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountState value)?  $default,){
final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? conversationCount,  AccountStatus status,  AuthAccount? account,  List<SignInMethod> signInMethods,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  DeleteAccountFailure? deleteFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that.conversationCount,_that.status,_that.account,_that.signInMethods,_that.signingInWith,_that.signInFailure,_that.deleteFailure);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? conversationCount,  AccountStatus status,  AuthAccount? account,  List<SignInMethod> signInMethods,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  DeleteAccountFailure? deleteFailure)  $default,) {final _that = this;
switch (_that) {
case _AccountState():
return $default(_that.conversationCount,_that.status,_that.account,_that.signInMethods,_that.signingInWith,_that.signInFailure,_that.deleteFailure);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? conversationCount,  AccountStatus status,  AuthAccount? account,  List<SignInMethod> signInMethods,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  DeleteAccountFailure? deleteFailure)?  $default,) {final _that = this;
switch (_that) {
case _AccountState() when $default != null:
return $default(_that.conversationCount,_that.status,_that.account,_that.signInMethods,_that.signingInWith,_that.signInFailure,_that.deleteFailure);case _:
  return null;

}
}

}

/// @nodoc


class _AccountState extends AccountState {
  const _AccountState({this.conversationCount, this.status = AccountStatus.idle, this.account, final  List<SignInMethod> signInMethods = const [], this.signingInWith, this.signInFailure, this.deleteFailure}): _signInMethods = signInMethods,super._();
  

/// `null` until it's read from the database.
@override final  int? conversationCount;
@override@JsonKey() final  AccountStatus status;
/// The account signed in with; `null` when there's none.
@override final  AuthAccount? account;
/// What this device can sign in with; empty where accounts aren't
/// offered.
 final  List<SignInMethod> _signInMethods;
/// What this device can sign in with; empty where accounts aren't
/// offered.
@override@JsonKey() List<SignInMethod> get signInMethods {
  if (_signInMethods is EqualUnmodifiableListView) return _signInMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signInMethods);
}

/// The method being signed in with, for its button's spinner.
@override final  SignInMethod? signingInWith;
/// Why the last sign-in failed, with [AccountStatus.signInFailed].
@override final  SignInFailure? signInFailure;
/// Why deleting the account failed, with
/// [AccountStatus.deleteAccountFailed].
@override final  DeleteAccountFailure? deleteFailure;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountStateCopyWith<_AccountState> get copyWith => __$AccountStateCopyWithImpl<_AccountState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountState&&(identical(other.conversationCount, conversationCount) || other.conversationCount == conversationCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.account, account) || other.account == account)&&const DeepCollectionEquality().equals(other._signInMethods, _signInMethods)&&(identical(other.signingInWith, signingInWith) || other.signingInWith == signingInWith)&&(identical(other.signInFailure, signInFailure) || other.signInFailure == signInFailure)&&(identical(other.deleteFailure, deleteFailure) || other.deleteFailure == deleteFailure));
}


@override
int get hashCode => Object.hash(runtimeType,conversationCount,status,account,const DeepCollectionEquality().hash(_signInMethods),signingInWith,signInFailure,deleteFailure);

@override
String toString() {
  return 'AccountState(conversationCount: $conversationCount, status: $status, account: $account, signInMethods: $signInMethods, signingInWith: $signingInWith, signInFailure: $signInFailure, deleteFailure: $deleteFailure)';
}


}

/// @nodoc
abstract mixin class _$AccountStateCopyWith<$Res> implements $AccountStateCopyWith<$Res> {
  factory _$AccountStateCopyWith(_AccountState value, $Res Function(_AccountState) _then) = __$AccountStateCopyWithImpl;
@override @useResult
$Res call({
 int? conversationCount, AccountStatus status, AuthAccount? account, List<SignInMethod> signInMethods, SignInMethod? signingInWith, SignInFailure? signInFailure, DeleteAccountFailure? deleteFailure
});


@override $AuthAccountCopyWith<$Res>? get account;

}
/// @nodoc
class __$AccountStateCopyWithImpl<$Res>
    implements _$AccountStateCopyWith<$Res> {
  __$AccountStateCopyWithImpl(this._self, this._then);

  final _AccountState _self;
  final $Res Function(_AccountState) _then;

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? conversationCount = freezed,Object? status = null,Object? account = freezed,Object? signInMethods = null,Object? signingInWith = freezed,Object? signInFailure = freezed,Object? deleteFailure = freezed,}) {
  return _then(_AccountState(
conversationCount: freezed == conversationCount ? _self.conversationCount : conversationCount // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AccountStatus,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AuthAccount?,signInMethods: null == signInMethods ? _self._signInMethods : signInMethods // ignore: cast_nullable_to_non_nullable
as List<SignInMethod>,signingInWith: freezed == signingInWith ? _self.signingInWith : signingInWith // ignore: cast_nullable_to_non_nullable
as SignInMethod?,signInFailure: freezed == signInFailure ? _self.signInFailure : signInFailure // ignore: cast_nullable_to_non_nullable
as SignInFailure?,deleteFailure: freezed == deleteFailure ? _self.deleteFailure : deleteFailure // ignore: cast_nullable_to_non_nullable
as DeleteAccountFailure?,
  ));
}

/// Create a copy of AccountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthAccountCopyWith<$Res>? get account {
    if (_self.account == null) {
    return null;
  }

  return $AuthAccountCopyWith<$Res>(_self.account!, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

// dart format on
