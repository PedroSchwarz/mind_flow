// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_username_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditUsernameState {

/// The username as stored; the field is compared against it.
 String get saved; String get username; bool get isSaving; bool get isSaved; EditUsernameError? get error;
/// Create a copy of EditUsernameState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditUsernameStateCopyWith<EditUsernameState> get copyWith => _$EditUsernameStateCopyWithImpl<EditUsernameState>(this as EditUsernameState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditUsernameState&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.username, username) || other.username == username)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,saved,username,isSaving,isSaved,error);

@override
String toString() {
  return 'EditUsernameState(saved: $saved, username: $username, isSaving: $isSaving, isSaved: $isSaved, error: $error)';
}


}

/// @nodoc
abstract mixin class $EditUsernameStateCopyWith<$Res>  {
  factory $EditUsernameStateCopyWith(EditUsernameState value, $Res Function(EditUsernameState) _then) = _$EditUsernameStateCopyWithImpl;
@useResult
$Res call({
 String saved, String username, bool isSaving, bool isSaved, EditUsernameError? error
});




}
/// @nodoc
class _$EditUsernameStateCopyWithImpl<$Res>
    implements $EditUsernameStateCopyWith<$Res> {
  _$EditUsernameStateCopyWithImpl(this._self, this._then);

  final EditUsernameState _self;
  final $Res Function(EditUsernameState) _then;

/// Create a copy of EditUsernameState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? saved = null,Object? username = null,Object? isSaving = null,Object? isSaved = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as EditUsernameError?,
  ));
}

}


/// Adds pattern-matching-related methods to [EditUsernameState].
extension EditUsernameStatePatterns on EditUsernameState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditUsernameState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditUsernameState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditUsernameState value)  $default,){
final _that = this;
switch (_that) {
case _EditUsernameState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditUsernameState value)?  $default,){
final _that = this;
switch (_that) {
case _EditUsernameState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String saved,  String username,  bool isSaving,  bool isSaved,  EditUsernameError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditUsernameState() when $default != null:
return $default(_that.saved,_that.username,_that.isSaving,_that.isSaved,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String saved,  String username,  bool isSaving,  bool isSaved,  EditUsernameError? error)  $default,) {final _that = this;
switch (_that) {
case _EditUsernameState():
return $default(_that.saved,_that.username,_that.isSaving,_that.isSaved,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String saved,  String username,  bool isSaving,  bool isSaved,  EditUsernameError? error)?  $default,) {final _that = this;
switch (_that) {
case _EditUsernameState() when $default != null:
return $default(_that.saved,_that.username,_that.isSaving,_that.isSaved,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EditUsernameState extends EditUsernameState {
  const _EditUsernameState({required this.saved, required this.username, this.isSaving = false, this.isSaved = false, this.error}): super._();
  

/// The username as stored; the field is compared against it.
@override final  String saved;
@override final  String username;
@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isSaved;
@override final  EditUsernameError? error;

/// Create a copy of EditUsernameState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditUsernameStateCopyWith<_EditUsernameState> get copyWith => __$EditUsernameStateCopyWithImpl<_EditUsernameState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditUsernameState&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.username, username) || other.username == username)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,saved,username,isSaving,isSaved,error);

@override
String toString() {
  return 'EditUsernameState(saved: $saved, username: $username, isSaving: $isSaving, isSaved: $isSaved, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EditUsernameStateCopyWith<$Res> implements $EditUsernameStateCopyWith<$Res> {
  factory _$EditUsernameStateCopyWith(_EditUsernameState value, $Res Function(_EditUsernameState) _then) = __$EditUsernameStateCopyWithImpl;
@override @useResult
$Res call({
 String saved, String username, bool isSaving, bool isSaved, EditUsernameError? error
});




}
/// @nodoc
class __$EditUsernameStateCopyWithImpl<$Res>
    implements _$EditUsernameStateCopyWith<$Res> {
  __$EditUsernameStateCopyWithImpl(this._self, this._then);

  final _EditUsernameState _self;
  final $Res Function(_EditUsernameState) _then;

/// Create a copy of EditUsernameState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? saved = null,Object? username = null,Object? isSaving = null,Object? isSaved = null,Object? error = freezed,}) {
  return _then(_EditUsernameState(
saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as EditUsernameError?,
  ));
}


}

// dart format on
