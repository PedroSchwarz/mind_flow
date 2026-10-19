// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonRequest {

 String get topic; UserInterest? get interest; LearningLevel get level;
/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonRequestCopyWith<LessonRequest> get copyWith => _$LessonRequestCopyWithImpl<LessonRequest>(this as LessonRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonRequest&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,topic,interest,level);

@override
String toString() {
  return 'LessonRequest(topic: $topic, interest: $interest, level: $level)';
}


}

/// @nodoc
abstract mixin class $LessonRequestCopyWith<$Res>  {
  factory $LessonRequestCopyWith(LessonRequest value, $Res Function(LessonRequest) _then) = _$LessonRequestCopyWithImpl;
@useResult
$Res call({
 String topic, UserInterest? interest, LearningLevel level
});




}
/// @nodoc
class _$LessonRequestCopyWithImpl<$Res>
    implements $LessonRequestCopyWith<$Res> {
  _$LessonRequestCopyWithImpl(this._self, this._then);

  final LessonRequest _self;
  final $Res Function(LessonRequest) _then;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topic = null,Object? interest = freezed,Object? level = null,}) {
  return _then(_self.copyWith(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonRequest].
extension LessonRequestPatterns on LessonRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonRequest value)  $default,){
final _that = this;
switch (_that) {
case _LessonRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topic,  UserInterest? interest,  LearningLevel level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
return $default(_that.topic,_that.interest,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topic,  UserInterest? interest,  LearningLevel level)  $default,) {final _that = this;
switch (_that) {
case _LessonRequest():
return $default(_that.topic,_that.interest,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topic,  UserInterest? interest,  LearningLevel level)?  $default,) {final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
return $default(_that.topic,_that.interest,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _LessonRequest implements LessonRequest {
  const _LessonRequest({required this.topic, required this.interest, required this.level});
  

@override final  String topic;
@override final  UserInterest? interest;
@override final  LearningLevel level;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonRequestCopyWith<_LessonRequest> get copyWith => __$LessonRequestCopyWithImpl<_LessonRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonRequest&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,topic,interest,level);

@override
String toString() {
  return 'LessonRequest(topic: $topic, interest: $interest, level: $level)';
}


}

/// @nodoc
abstract mixin class _$LessonRequestCopyWith<$Res> implements $LessonRequestCopyWith<$Res> {
  factory _$LessonRequestCopyWith(_LessonRequest value, $Res Function(_LessonRequest) _then) = __$LessonRequestCopyWithImpl;
@override @useResult
$Res call({
 String topic, UserInterest? interest, LearningLevel level
});




}
/// @nodoc
class __$LessonRequestCopyWithImpl<$Res>
    implements _$LessonRequestCopyWith<$Res> {
  __$LessonRequestCopyWithImpl(this._self, this._then);

  final _LessonRequest _self;
  final $Res Function(_LessonRequest) _then;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topic = null,Object? interest = freezed,Object? level = null,}) {
  return _then(_LessonRequest(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,
  ));
}


}

// dart format on
