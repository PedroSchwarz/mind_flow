// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_settings_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReminderSettingsState {

 ReminderSettings get settings; ReminderSettingsStatus get status;
/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderSettingsStateCopyWith<ReminderSettingsState> get copyWith => _$ReminderSettingsStateCopyWithImpl<ReminderSettingsState>(this as ReminderSettingsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderSettingsState&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,settings,status);

@override
String toString() {
  return 'ReminderSettingsState(settings: $settings, status: $status)';
}


}

/// @nodoc
abstract mixin class $ReminderSettingsStateCopyWith<$Res>  {
  factory $ReminderSettingsStateCopyWith(ReminderSettingsState value, $Res Function(ReminderSettingsState) _then) = _$ReminderSettingsStateCopyWithImpl;
@useResult
$Res call({
 ReminderSettings settings, ReminderSettingsStatus status
});


$ReminderSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$ReminderSettingsStateCopyWithImpl<$Res>
    implements $ReminderSettingsStateCopyWith<$Res> {
  _$ReminderSettingsStateCopyWithImpl(this._self, this._then);

  final ReminderSettingsState _self;
  final $Res Function(ReminderSettingsState) _then;

/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? status = null,}) {
  return _then(_self.copyWith(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as ReminderSettings,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReminderSettingsStatus,
  ));
}
/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReminderSettingsCopyWith<$Res> get settings {
  
  return $ReminderSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReminderSettingsState].
extension ReminderSettingsStatePatterns on ReminderSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderSettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderSettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderSettingsState value)  $default,){
final _that = this;
switch (_that) {
case _ReminderSettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderSettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderSettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReminderSettings settings,  ReminderSettingsStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderSettingsState() when $default != null:
return $default(_that.settings,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReminderSettings settings,  ReminderSettingsStatus status)  $default,) {final _that = this;
switch (_that) {
case _ReminderSettingsState():
return $default(_that.settings,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReminderSettings settings,  ReminderSettingsStatus status)?  $default,) {final _that = this;
switch (_that) {
case _ReminderSettingsState() when $default != null:
return $default(_that.settings,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _ReminderSettingsState extends ReminderSettingsState {
  const _ReminderSettingsState({required this.settings, this.status = ReminderSettingsStatus.idle}): super._();
  

@override final  ReminderSettings settings;
@override@JsonKey() final  ReminderSettingsStatus status;

/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderSettingsStateCopyWith<_ReminderSettingsState> get copyWith => __$ReminderSettingsStateCopyWithImpl<_ReminderSettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderSettingsState&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,settings,status);

@override
String toString() {
  return 'ReminderSettingsState(settings: $settings, status: $status)';
}


}

/// @nodoc
abstract mixin class _$ReminderSettingsStateCopyWith<$Res> implements $ReminderSettingsStateCopyWith<$Res> {
  factory _$ReminderSettingsStateCopyWith(_ReminderSettingsState value, $Res Function(_ReminderSettingsState) _then) = __$ReminderSettingsStateCopyWithImpl;
@override @useResult
$Res call({
 ReminderSettings settings, ReminderSettingsStatus status
});


@override $ReminderSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$ReminderSettingsStateCopyWithImpl<$Res>
    implements _$ReminderSettingsStateCopyWith<$Res> {
  __$ReminderSettingsStateCopyWithImpl(this._self, this._then);

  final _ReminderSettingsState _self;
  final $Res Function(_ReminderSettingsState) _then;

/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? status = null,}) {
  return _then(_ReminderSettingsState(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as ReminderSettings,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReminderSettingsStatus,
  ));
}

/// Create a copy of ReminderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReminderSettingsCopyWith<$Res> get settings {
  
  return $ReminderSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
