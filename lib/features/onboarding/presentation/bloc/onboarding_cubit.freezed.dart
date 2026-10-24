// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingState {

 String get username; Set<UserInterest> get interests; OnboardingStep get step; bool get isSaving; bool get isCompleted;/// What this device can sign in with. Empty where accounts aren't
/// offered: then there's no welcome or account step.
 List<SignInMethod> get signInMethods;/// The account signed in with; `null` until there's one.
 AuthAccount? get account;/// The method being signed in with, for its button's spinner.
 SignInMethod? get signingInWith;/// Why signing in failed, with [OnboardingFormError.signInFailed].
 SignInFailure? get signInFailure;/// Bringing the account's backup back.
 bool get isRestoring;/// Where the restore is, and how much of it is done; see [BackupStep].
 BackupStep? get restoreStep; double? get restoreProgress;/// Why restoring failed, with [OnboardingFormError.restoreFailed].
 BackupFailure? get restoreFailure;/// Signed in, but the account had no backup: set up a profile instead.
 bool get hasNoBackup; OnboardingFormError? get error;
/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingStateCopyWith<OnboardingState> get copyWith => _$OnboardingStateCopyWithImpl<OnboardingState>(this as OnboardingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingState&&(identical(other.username, username) || other.username == username)&&const DeepCollectionEquality().equals(other.interests, interests)&&(identical(other.step, step) || other.step == step)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&const DeepCollectionEquality().equals(other.signInMethods, signInMethods)&&(identical(other.account, account) || other.account == account)&&(identical(other.signingInWith, signingInWith) || other.signingInWith == signingInWith)&&(identical(other.signInFailure, signInFailure) || other.signInFailure == signInFailure)&&(identical(other.isRestoring, isRestoring) || other.isRestoring == isRestoring)&&(identical(other.restoreStep, restoreStep) || other.restoreStep == restoreStep)&&(identical(other.restoreProgress, restoreProgress) || other.restoreProgress == restoreProgress)&&(identical(other.restoreFailure, restoreFailure) || other.restoreFailure == restoreFailure)&&(identical(other.hasNoBackup, hasNoBackup) || other.hasNoBackup == hasNoBackup)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,username,const DeepCollectionEquality().hash(interests),step,isSaving,isCompleted,const DeepCollectionEquality().hash(signInMethods),account,signingInWith,signInFailure,isRestoring,restoreStep,restoreProgress,restoreFailure,hasNoBackup,error);

@override
String toString() {
  return 'OnboardingState(username: $username, interests: $interests, step: $step, isSaving: $isSaving, isCompleted: $isCompleted, signInMethods: $signInMethods, account: $account, signingInWith: $signingInWith, signInFailure: $signInFailure, isRestoring: $isRestoring, restoreStep: $restoreStep, restoreProgress: $restoreProgress, restoreFailure: $restoreFailure, hasNoBackup: $hasNoBackup, error: $error)';
}


}

/// @nodoc
abstract mixin class $OnboardingStateCopyWith<$Res>  {
  factory $OnboardingStateCopyWith(OnboardingState value, $Res Function(OnboardingState) _then) = _$OnboardingStateCopyWithImpl;
@useResult
$Res call({
 String username, Set<UserInterest> interests, OnboardingStep step, bool isSaving, bool isCompleted, List<SignInMethod> signInMethods, AuthAccount? account, SignInMethod? signingInWith, SignInFailure? signInFailure, bool isRestoring, BackupStep? restoreStep, double? restoreProgress, BackupFailure? restoreFailure, bool hasNoBackup, OnboardingFormError? error
});


$AuthAccountCopyWith<$Res>? get account;

}
/// @nodoc
class _$OnboardingStateCopyWithImpl<$Res>
    implements $OnboardingStateCopyWith<$Res> {
  _$OnboardingStateCopyWithImpl(this._self, this._then);

  final OnboardingState _self;
  final $Res Function(OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? interests = null,Object? step = null,Object? isSaving = null,Object? isCompleted = null,Object? signInMethods = null,Object? account = freezed,Object? signingInWith = freezed,Object? signInFailure = freezed,Object? isRestoring = null,Object? restoreStep = freezed,Object? restoreProgress = freezed,Object? restoreFailure = freezed,Object? hasNoBackup = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingStep,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,signInMethods: null == signInMethods ? _self.signInMethods : signInMethods // ignore: cast_nullable_to_non_nullable
as List<SignInMethod>,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AuthAccount?,signingInWith: freezed == signingInWith ? _self.signingInWith : signingInWith // ignore: cast_nullable_to_non_nullable
as SignInMethod?,signInFailure: freezed == signInFailure ? _self.signInFailure : signInFailure // ignore: cast_nullable_to_non_nullable
as SignInFailure?,isRestoring: null == isRestoring ? _self.isRestoring : isRestoring // ignore: cast_nullable_to_non_nullable
as bool,restoreStep: freezed == restoreStep ? _self.restoreStep : restoreStep // ignore: cast_nullable_to_non_nullable
as BackupStep?,restoreProgress: freezed == restoreProgress ? _self.restoreProgress : restoreProgress // ignore: cast_nullable_to_non_nullable
as double?,restoreFailure: freezed == restoreFailure ? _self.restoreFailure : restoreFailure // ignore: cast_nullable_to_non_nullable
as BackupFailure?,hasNoBackup: null == hasNoBackup ? _self.hasNoBackup : hasNoBackup // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OnboardingFormError?,
  ));
}
/// Create a copy of OnboardingState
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


/// Adds pattern-matching-related methods to [OnboardingState].
extension OnboardingStatePatterns on OnboardingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingState value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingState value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  Set<UserInterest> interests,  OnboardingStep step,  bool isSaving,  bool isCompleted,  List<SignInMethod> signInMethods,  AuthAccount? account,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  bool isRestoring,  BackupStep? restoreStep,  double? restoreProgress,  BackupFailure? restoreFailure,  bool hasNoBackup,  OnboardingFormError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.username,_that.interests,_that.step,_that.isSaving,_that.isCompleted,_that.signInMethods,_that.account,_that.signingInWith,_that.signInFailure,_that.isRestoring,_that.restoreStep,_that.restoreProgress,_that.restoreFailure,_that.hasNoBackup,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  Set<UserInterest> interests,  OnboardingStep step,  bool isSaving,  bool isCompleted,  List<SignInMethod> signInMethods,  AuthAccount? account,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  bool isRestoring,  BackupStep? restoreStep,  double? restoreProgress,  BackupFailure? restoreFailure,  bool hasNoBackup,  OnboardingFormError? error)  $default,) {final _that = this;
switch (_that) {
case _OnboardingState():
return $default(_that.username,_that.interests,_that.step,_that.isSaving,_that.isCompleted,_that.signInMethods,_that.account,_that.signingInWith,_that.signInFailure,_that.isRestoring,_that.restoreStep,_that.restoreProgress,_that.restoreFailure,_that.hasNoBackup,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  Set<UserInterest> interests,  OnboardingStep step,  bool isSaving,  bool isCompleted,  List<SignInMethod> signInMethods,  AuthAccount? account,  SignInMethod? signingInWith,  SignInFailure? signInFailure,  bool isRestoring,  BackupStep? restoreStep,  double? restoreProgress,  BackupFailure? restoreFailure,  bool hasNoBackup,  OnboardingFormError? error)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingState() when $default != null:
return $default(_that.username,_that.interests,_that.step,_that.isSaving,_that.isCompleted,_that.signInMethods,_that.account,_that.signingInWith,_that.signInFailure,_that.isRestoring,_that.restoreStep,_that.restoreProgress,_that.restoreFailure,_that.hasNoBackup,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingState extends OnboardingState {
  const _OnboardingState({required this.username, required final  Set<UserInterest> interests, required this.step, required this.isSaving, required this.isCompleted, required final  List<SignInMethod> signInMethods, this.account, this.signingInWith, this.signInFailure, this.isRestoring = false, this.restoreStep, this.restoreProgress, this.restoreFailure, this.hasNoBackup = false, this.error}): _interests = interests,_signInMethods = signInMethods,super._();
  

@override final  String username;
 final  Set<UserInterest> _interests;
@override Set<UserInterest> get interests {
  if (_interests is EqualUnmodifiableSetView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_interests);
}

@override final  OnboardingStep step;
@override final  bool isSaving;
@override final  bool isCompleted;
/// What this device can sign in with. Empty where accounts aren't
/// offered: then there's no welcome or account step.
 final  List<SignInMethod> _signInMethods;
/// What this device can sign in with. Empty where accounts aren't
/// offered: then there's no welcome or account step.
@override List<SignInMethod> get signInMethods {
  if (_signInMethods is EqualUnmodifiableListView) return _signInMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signInMethods);
}

/// The account signed in with; `null` until there's one.
@override final  AuthAccount? account;
/// The method being signed in with, for its button's spinner.
@override final  SignInMethod? signingInWith;
/// Why signing in failed, with [OnboardingFormError.signInFailed].
@override final  SignInFailure? signInFailure;
/// Bringing the account's backup back.
@override@JsonKey() final  bool isRestoring;
/// Where the restore is, and how much of it is done; see [BackupStep].
@override final  BackupStep? restoreStep;
@override final  double? restoreProgress;
/// Why restoring failed, with [OnboardingFormError.restoreFailed].
@override final  BackupFailure? restoreFailure;
/// Signed in, but the account had no backup: set up a profile instead.
@override@JsonKey() final  bool hasNoBackup;
@override final  OnboardingFormError? error;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingStateCopyWith<_OnboardingState> get copyWith => __$OnboardingStateCopyWithImpl<_OnboardingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingState&&(identical(other.username, username) || other.username == username)&&const DeepCollectionEquality().equals(other._interests, _interests)&&(identical(other.step, step) || other.step == step)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&const DeepCollectionEquality().equals(other._signInMethods, _signInMethods)&&(identical(other.account, account) || other.account == account)&&(identical(other.signingInWith, signingInWith) || other.signingInWith == signingInWith)&&(identical(other.signInFailure, signInFailure) || other.signInFailure == signInFailure)&&(identical(other.isRestoring, isRestoring) || other.isRestoring == isRestoring)&&(identical(other.restoreStep, restoreStep) || other.restoreStep == restoreStep)&&(identical(other.restoreProgress, restoreProgress) || other.restoreProgress == restoreProgress)&&(identical(other.restoreFailure, restoreFailure) || other.restoreFailure == restoreFailure)&&(identical(other.hasNoBackup, hasNoBackup) || other.hasNoBackup == hasNoBackup)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,username,const DeepCollectionEquality().hash(_interests),step,isSaving,isCompleted,const DeepCollectionEquality().hash(_signInMethods),account,signingInWith,signInFailure,isRestoring,restoreStep,restoreProgress,restoreFailure,hasNoBackup,error);

@override
String toString() {
  return 'OnboardingState(username: $username, interests: $interests, step: $step, isSaving: $isSaving, isCompleted: $isCompleted, signInMethods: $signInMethods, account: $account, signingInWith: $signingInWith, signInFailure: $signInFailure, isRestoring: $isRestoring, restoreStep: $restoreStep, restoreProgress: $restoreProgress, restoreFailure: $restoreFailure, hasNoBackup: $hasNoBackup, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OnboardingStateCopyWith<$Res> implements $OnboardingStateCopyWith<$Res> {
  factory _$OnboardingStateCopyWith(_OnboardingState value, $Res Function(_OnboardingState) _then) = __$OnboardingStateCopyWithImpl;
@override @useResult
$Res call({
 String username, Set<UserInterest> interests, OnboardingStep step, bool isSaving, bool isCompleted, List<SignInMethod> signInMethods, AuthAccount? account, SignInMethod? signingInWith, SignInFailure? signInFailure, bool isRestoring, BackupStep? restoreStep, double? restoreProgress, BackupFailure? restoreFailure, bool hasNoBackup, OnboardingFormError? error
});


@override $AuthAccountCopyWith<$Res>? get account;

}
/// @nodoc
class __$OnboardingStateCopyWithImpl<$Res>
    implements _$OnboardingStateCopyWith<$Res> {
  __$OnboardingStateCopyWithImpl(this._self, this._then);

  final _OnboardingState _self;
  final $Res Function(_OnboardingState) _then;

/// Create a copy of OnboardingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? interests = null,Object? step = null,Object? isSaving = null,Object? isCompleted = null,Object? signInMethods = null,Object? account = freezed,Object? signingInWith = freezed,Object? signInFailure = freezed,Object? isRestoring = null,Object? restoreStep = freezed,Object? restoreProgress = freezed,Object? restoreFailure = freezed,Object? hasNoBackup = null,Object? error = freezed,}) {
  return _then(_OnboardingState(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as Set<UserInterest>,step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OnboardingStep,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,signInMethods: null == signInMethods ? _self._signInMethods : signInMethods // ignore: cast_nullable_to_non_nullable
as List<SignInMethod>,account: freezed == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as AuthAccount?,signingInWith: freezed == signingInWith ? _self.signingInWith : signingInWith // ignore: cast_nullable_to_non_nullable
as SignInMethod?,signInFailure: freezed == signInFailure ? _self.signInFailure : signInFailure // ignore: cast_nullable_to_non_nullable
as SignInFailure?,isRestoring: null == isRestoring ? _self.isRestoring : isRestoring // ignore: cast_nullable_to_non_nullable
as bool,restoreStep: freezed == restoreStep ? _self.restoreStep : restoreStep // ignore: cast_nullable_to_non_nullable
as BackupStep?,restoreProgress: freezed == restoreProgress ? _self.restoreProgress : restoreProgress // ignore: cast_nullable_to_non_nullable
as double?,restoreFailure: freezed == restoreFailure ? _self.restoreFailure : restoreFailure // ignore: cast_nullable_to_non_nullable
as BackupFailure?,hasNoBackup: null == hasNoBackup ? _self.hasNoBackup : hasNoBackup // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as OnboardingFormError?,
  ));
}

/// Create a copy of OnboardingState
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
