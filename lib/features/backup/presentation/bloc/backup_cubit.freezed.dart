// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupState {

/// Whether there's an account to back up to.
 bool get isAvailable;/// Whether it backs up on its own after changes.
 bool get isAutoBackupOn; BackupCheck get check;/// The account's backup; `null` when it has none, or until [check] is
/// done.
 BackupInfo? get lastBackup; BackupStatus get status;/// Why the last backup or restore failed.
 BackupFailure? get failure;/// Where the running backup or restore is; `null` when none runs.
 BackupStep? get step;/// How much of [step] is done, from 0 to 1; `null` when that isn't
/// known.
 double? get progress;
/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupStateCopyWith<BackupState> get copyWith => _$BackupStateCopyWithImpl<BackupState>(this as BackupState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupState&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isAutoBackupOn, isAutoBackupOn) || other.isAutoBackupOn == isAutoBackupOn)&&(identical(other.check, check) || other.check == check)&&(identical(other.lastBackup, lastBackup) || other.lastBackup == lastBackup)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.step, step) || other.step == step)&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode => Object.hash(runtimeType,isAvailable,isAutoBackupOn,check,lastBackup,status,failure,step,progress);

@override
String toString() {
  return 'BackupState(isAvailable: $isAvailable, isAutoBackupOn: $isAutoBackupOn, check: $check, lastBackup: $lastBackup, status: $status, failure: $failure, step: $step, progress: $progress)';
}


}

/// @nodoc
abstract mixin class $BackupStateCopyWith<$Res>  {
  factory $BackupStateCopyWith(BackupState value, $Res Function(BackupState) _then) = _$BackupStateCopyWithImpl;
@useResult
$Res call({
 bool isAvailable, bool isAutoBackupOn, BackupCheck check, BackupInfo? lastBackup, BackupStatus status, BackupFailure? failure, BackupStep? step, double? progress
});


$BackupInfoCopyWith<$Res>? get lastBackup;

}
/// @nodoc
class _$BackupStateCopyWithImpl<$Res>
    implements $BackupStateCopyWith<$Res> {
  _$BackupStateCopyWithImpl(this._self, this._then);

  final BackupState _self;
  final $Res Function(BackupState) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isAvailable = null,Object? isAutoBackupOn = null,Object? check = null,Object? lastBackup = freezed,Object? status = null,Object? failure = freezed,Object? step = freezed,Object? progress = freezed,}) {
  return _then(_self.copyWith(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isAutoBackupOn: null == isAutoBackupOn ? _self.isAutoBackupOn : isAutoBackupOn // ignore: cast_nullable_to_non_nullable
as bool,check: null == check ? _self.check : check // ignore: cast_nullable_to_non_nullable
as BackupCheck,lastBackup: freezed == lastBackup ? _self.lastBackup : lastBackup // ignore: cast_nullable_to_non_nullable
as BackupInfo?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackupStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BackupFailure?,step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as BackupStep?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupInfoCopyWith<$Res>? get lastBackup {
    if (_self.lastBackup == null) {
    return null;
  }

  return $BackupInfoCopyWith<$Res>(_self.lastBackup!, (value) {
    return _then(_self.copyWith(lastBackup: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupState].
extension BackupStatePatterns on BackupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupState value)  $default,){
final _that = this;
switch (_that) {
case _BackupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupState value)?  $default,){
final _that = this;
switch (_that) {
case _BackupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isAvailable,  bool isAutoBackupOn,  BackupCheck check,  BackupInfo? lastBackup,  BackupStatus status,  BackupFailure? failure,  BackupStep? step,  double? progress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupState() when $default != null:
return $default(_that.isAvailable,_that.isAutoBackupOn,_that.check,_that.lastBackup,_that.status,_that.failure,_that.step,_that.progress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isAvailable,  bool isAutoBackupOn,  BackupCheck check,  BackupInfo? lastBackup,  BackupStatus status,  BackupFailure? failure,  BackupStep? step,  double? progress)  $default,) {final _that = this;
switch (_that) {
case _BackupState():
return $default(_that.isAvailable,_that.isAutoBackupOn,_that.check,_that.lastBackup,_that.status,_that.failure,_that.step,_that.progress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isAvailable,  bool isAutoBackupOn,  BackupCheck check,  BackupInfo? lastBackup,  BackupStatus status,  BackupFailure? failure,  BackupStep? step,  double? progress)?  $default,) {final _that = this;
switch (_that) {
case _BackupState() when $default != null:
return $default(_that.isAvailable,_that.isAutoBackupOn,_that.check,_that.lastBackup,_that.status,_that.failure,_that.step,_that.progress);case _:
  return null;

}
}

}

/// @nodoc


class _BackupState extends BackupState {
  const _BackupState({this.isAvailable = false, this.isAutoBackupOn = true, this.check = BackupCheck.checking, this.lastBackup, this.status = BackupStatus.idle, this.failure, this.step, this.progress}): super._();
  

/// Whether there's an account to back up to.
@override@JsonKey() final  bool isAvailable;
/// Whether it backs up on its own after changes.
@override@JsonKey() final  bool isAutoBackupOn;
@override@JsonKey() final  BackupCheck check;
/// The account's backup; `null` when it has none, or until [check] is
/// done.
@override final  BackupInfo? lastBackup;
@override@JsonKey() final  BackupStatus status;
/// Why the last backup or restore failed.
@override final  BackupFailure? failure;
/// Where the running backup or restore is; `null` when none runs.
@override final  BackupStep? step;
/// How much of [step] is done, from 0 to 1; `null` when that isn't
/// known.
@override final  double? progress;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupStateCopyWith<_BackupState> get copyWith => __$BackupStateCopyWithImpl<_BackupState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupState&&(identical(other.isAvailable, isAvailable) || other.isAvailable == isAvailable)&&(identical(other.isAutoBackupOn, isAutoBackupOn) || other.isAutoBackupOn == isAutoBackupOn)&&(identical(other.check, check) || other.check == check)&&(identical(other.lastBackup, lastBackup) || other.lastBackup == lastBackup)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.step, step) || other.step == step)&&(identical(other.progress, progress) || other.progress == progress));
}


@override
int get hashCode => Object.hash(runtimeType,isAvailable,isAutoBackupOn,check,lastBackup,status,failure,step,progress);

@override
String toString() {
  return 'BackupState(isAvailable: $isAvailable, isAutoBackupOn: $isAutoBackupOn, check: $check, lastBackup: $lastBackup, status: $status, failure: $failure, step: $step, progress: $progress)';
}


}

/// @nodoc
abstract mixin class _$BackupStateCopyWith<$Res> implements $BackupStateCopyWith<$Res> {
  factory _$BackupStateCopyWith(_BackupState value, $Res Function(_BackupState) _then) = __$BackupStateCopyWithImpl;
@override @useResult
$Res call({
 bool isAvailable, bool isAutoBackupOn, BackupCheck check, BackupInfo? lastBackup, BackupStatus status, BackupFailure? failure, BackupStep? step, double? progress
});


@override $BackupInfoCopyWith<$Res>? get lastBackup;

}
/// @nodoc
class __$BackupStateCopyWithImpl<$Res>
    implements _$BackupStateCopyWith<$Res> {
  __$BackupStateCopyWithImpl(this._self, this._then);

  final _BackupState _self;
  final $Res Function(_BackupState) _then;

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isAvailable = null,Object? isAutoBackupOn = null,Object? check = null,Object? lastBackup = freezed,Object? status = null,Object? failure = freezed,Object? step = freezed,Object? progress = freezed,}) {
  return _then(_BackupState(
isAvailable: null == isAvailable ? _self.isAvailable : isAvailable // ignore: cast_nullable_to_non_nullable
as bool,isAutoBackupOn: null == isAutoBackupOn ? _self.isAutoBackupOn : isAutoBackupOn // ignore: cast_nullable_to_non_nullable
as bool,check: null == check ? _self.check : check // ignore: cast_nullable_to_non_nullable
as BackupCheck,lastBackup: freezed == lastBackup ? _self.lastBackup : lastBackup // ignore: cast_nullable_to_non_nullable
as BackupInfo?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BackupStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BackupFailure?,step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as BackupStep?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of BackupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupInfoCopyWith<$Res>? get lastBackup {
    if (_self.lastBackup == null) {
    return null;
  }

  return $BackupInfoCopyWith<$Res>(_self.lastBackup!, (value) {
    return _then(_self.copyWith(lastBackup: value));
  });
}
}

// dart format on
