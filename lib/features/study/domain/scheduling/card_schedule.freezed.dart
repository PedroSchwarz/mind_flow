// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardSchedule {

/// How fast the interval grows; easier cards grow faster.
 double get easeFactor;/// Days until the next review; `0` while the card is being learned.
 int get intervalDays;/// Good recalls in a row.
 int get repetitions; DateTime get dueAt;
/// Create a copy of CardSchedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardScheduleCopyWith<CardSchedule> get copyWith => _$CardScheduleCopyWithImpl<CardSchedule>(this as CardSchedule, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardSchedule&&(identical(other.easeFactor, easeFactor) || other.easeFactor == easeFactor)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt));
}


@override
int get hashCode => Object.hash(runtimeType,easeFactor,intervalDays,repetitions,dueAt);

@override
String toString() {
  return 'CardSchedule(easeFactor: $easeFactor, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt)';
}


}

/// @nodoc
abstract mixin class $CardScheduleCopyWith<$Res>  {
  factory $CardScheduleCopyWith(CardSchedule value, $Res Function(CardSchedule) _then) = _$CardScheduleCopyWithImpl;
@useResult
$Res call({
 double easeFactor, int intervalDays, int repetitions, DateTime dueAt
});




}
/// @nodoc
class _$CardScheduleCopyWithImpl<$Res>
    implements $CardScheduleCopyWith<$Res> {
  _$CardScheduleCopyWithImpl(this._self, this._then);

  final CardSchedule _self;
  final $Res Function(CardSchedule) _then;

/// Create a copy of CardSchedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? easeFactor = null,Object? intervalDays = null,Object? repetitions = null,Object? dueAt = null,}) {
  return _then(_self.copyWith(
easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CardSchedule].
extension CardSchedulePatterns on CardSchedule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardSchedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardSchedule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardSchedule value)  $default,){
final _that = this;
switch (_that) {
case _CardSchedule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardSchedule value)?  $default,){
final _that = this;
switch (_that) {
case _CardSchedule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double easeFactor,  int intervalDays,  int repetitions,  DateTime dueAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardSchedule() when $default != null:
return $default(_that.easeFactor,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double easeFactor,  int intervalDays,  int repetitions,  DateTime dueAt)  $default,) {final _that = this;
switch (_that) {
case _CardSchedule():
return $default(_that.easeFactor,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double easeFactor,  int intervalDays,  int repetitions,  DateTime dueAt)?  $default,) {final _that = this;
switch (_that) {
case _CardSchedule() when $default != null:
return $default(_that.easeFactor,_that.intervalDays,_that.repetitions,_that.dueAt);case _:
  return null;

}
}

}

/// @nodoc


class _CardSchedule extends CardSchedule {
  const _CardSchedule({required this.easeFactor, required this.intervalDays, required this.repetitions, required this.dueAt}): super._();
  

/// How fast the interval grows; easier cards grow faster.
@override final  double easeFactor;
/// Days until the next review; `0` while the card is being learned.
@override final  int intervalDays;
/// Good recalls in a row.
@override final  int repetitions;
@override final  DateTime dueAt;

/// Create a copy of CardSchedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardScheduleCopyWith<_CardSchedule> get copyWith => __$CardScheduleCopyWithImpl<_CardSchedule>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardSchedule&&(identical(other.easeFactor, easeFactor) || other.easeFactor == easeFactor)&&(identical(other.intervalDays, intervalDays) || other.intervalDays == intervalDays)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.dueAt, dueAt) || other.dueAt == dueAt));
}


@override
int get hashCode => Object.hash(runtimeType,easeFactor,intervalDays,repetitions,dueAt);

@override
String toString() {
  return 'CardSchedule(easeFactor: $easeFactor, intervalDays: $intervalDays, repetitions: $repetitions, dueAt: $dueAt)';
}


}

/// @nodoc
abstract mixin class _$CardScheduleCopyWith<$Res> implements $CardScheduleCopyWith<$Res> {
  factory _$CardScheduleCopyWith(_CardSchedule value, $Res Function(_CardSchedule) _then) = __$CardScheduleCopyWithImpl;
@override @useResult
$Res call({
 double easeFactor, int intervalDays, int repetitions, DateTime dueAt
});




}
/// @nodoc
class __$CardScheduleCopyWithImpl<$Res>
    implements _$CardScheduleCopyWith<$Res> {
  __$CardScheduleCopyWithImpl(this._self, this._then);

  final _CardSchedule _self;
  final $Res Function(_CardSchedule) _then;

/// Create a copy of CardSchedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? easeFactor = null,Object? intervalDays = null,Object? repetitions = null,Object? dueAt = null,}) {
  return _then(_CardSchedule(
easeFactor: null == easeFactor ? _self.easeFactor : easeFactor // ignore: cast_nullable_to_non_nullable
as double,intervalDays: null == intervalDays ? _self.intervalDays : intervalDays // ignore: cast_nullable_to_non_nullable
as int,repetitions: null == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int,dueAt: null == dueAt ? _self.dueAt : dueAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
