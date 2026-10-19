// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'path_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PathState {

/// The path was read (or just planned); [path] is `null` after that only
/// when it no longer exists.
 bool get isLoaded; LearningPath? get path;/// Being planned by the model.
 bool get isCreating;/// Why planning failed; cleared by a retry.
 QuestionFailure? get failure;/// Deleted from this page: it's on its way out.
 bool get isDeleted;
/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PathStateCopyWith<PathState> get copyWith => _$PathStateCopyWithImpl<PathState>(this as PathState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PathState&&(identical(other.isLoaded, isLoaded) || other.isLoaded == isLoaded)&&(identical(other.path, path) || other.path == path)&&(identical(other.isCreating, isCreating) || other.isCreating == isCreating)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,isLoaded,path,isCreating,failure,isDeleted);

@override
String toString() {
  return 'PathState(isLoaded: $isLoaded, path: $path, isCreating: $isCreating, failure: $failure, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PathStateCopyWith<$Res>  {
  factory $PathStateCopyWith(PathState value, $Res Function(PathState) _then) = _$PathStateCopyWithImpl;
@useResult
$Res call({
 bool isLoaded, LearningPath? path, bool isCreating, QuestionFailure? failure, bool isDeleted
});


$LearningPathCopyWith<$Res>? get path;

}
/// @nodoc
class _$PathStateCopyWithImpl<$Res>
    implements $PathStateCopyWith<$Res> {
  _$PathStateCopyWithImpl(this._self, this._then);

  final PathState _self;
  final $Res Function(PathState) _then;

/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoaded = null,Object? path = freezed,Object? isCreating = null,Object? failure = freezed,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as LearningPath?,isCreating: null == isCreating ? _self.isCreating : isCreating // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearningPathCopyWith<$Res>? get path {
    if (_self.path == null) {
    return null;
  }

  return $LearningPathCopyWith<$Res>(_self.path!, (value) {
    return _then(_self.copyWith(path: value));
  });
}
}


/// Adds pattern-matching-related methods to [PathState].
extension PathStatePatterns on PathState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PathState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PathState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PathState value)  $default,){
final _that = this;
switch (_that) {
case _PathState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PathState value)?  $default,){
final _that = this;
switch (_that) {
case _PathState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoaded,  LearningPath? path,  bool isCreating,  QuestionFailure? failure,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PathState() when $default != null:
return $default(_that.isLoaded,_that.path,_that.isCreating,_that.failure,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoaded,  LearningPath? path,  bool isCreating,  QuestionFailure? failure,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _PathState():
return $default(_that.isLoaded,_that.path,_that.isCreating,_that.failure,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoaded,  LearningPath? path,  bool isCreating,  QuestionFailure? failure,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _PathState() when $default != null:
return $default(_that.isLoaded,_that.path,_that.isCreating,_that.failure,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc


class _PathState implements PathState {
  const _PathState({this.isLoaded = false, this.path, this.isCreating = false, this.failure, this.isDeleted = false});
  

/// The path was read (or just planned); [path] is `null` after that only
/// when it no longer exists.
@override@JsonKey() final  bool isLoaded;
@override final  LearningPath? path;
/// Being planned by the model.
@override@JsonKey() final  bool isCreating;
/// Why planning failed; cleared by a retry.
@override final  QuestionFailure? failure;
/// Deleted from this page: it's on its way out.
@override@JsonKey() final  bool isDeleted;

/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PathStateCopyWith<_PathState> get copyWith => __$PathStateCopyWithImpl<_PathState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PathState&&(identical(other.isLoaded, isLoaded) || other.isLoaded == isLoaded)&&(identical(other.path, path) || other.path == path)&&(identical(other.isCreating, isCreating) || other.isCreating == isCreating)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,isLoaded,path,isCreating,failure,isDeleted);

@override
String toString() {
  return 'PathState(isLoaded: $isLoaded, path: $path, isCreating: $isCreating, failure: $failure, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$PathStateCopyWith<$Res> implements $PathStateCopyWith<$Res> {
  factory _$PathStateCopyWith(_PathState value, $Res Function(_PathState) _then) = __$PathStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoaded, LearningPath? path, bool isCreating, QuestionFailure? failure, bool isDeleted
});


@override $LearningPathCopyWith<$Res>? get path;

}
/// @nodoc
class __$PathStateCopyWithImpl<$Res>
    implements _$PathStateCopyWith<$Res> {
  __$PathStateCopyWithImpl(this._self, this._then);

  final _PathState _self;
  final $Res Function(_PathState) _then;

/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoaded = null,Object? path = freezed,Object? isCreating = null,Object? failure = freezed,Object? isDeleted = null,}) {
  return _then(_PathState(
isLoaded: null == isLoaded ? _self.isLoaded : isLoaded // ignore: cast_nullable_to_non_nullable
as bool,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as LearningPath?,isCreating: null == isCreating ? _self.isCreating : isCreating // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PathState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LearningPathCopyWith<$Res>? get path {
    if (_self.path == null) {
    return null;
  }

  return $LearningPathCopyWith<$Res>(_self.path!, (value) {
    return _then(_self.copyWith(path: value));
  });
}
}

// dart format on
