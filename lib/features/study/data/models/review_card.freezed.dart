// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewCard {

 String get id;/// Where it came from; `null` once that conversation is deleted.
 String? get conversationId; UserInterest? get interest; String get front; String get back; CardSchedule get schedule; DateTime get createdAt; DateTime? get lastReviewedAt;
/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewCardCopyWith<ReviewCard> get copyWith => _$ReviewCardCopyWithImpl<ReviewCard>(this as ReviewCard, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewCard&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.front, front) || other.front == front)&&(identical(other.back, back) || other.back == back)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,conversationId,interest,front,back,schedule,createdAt,lastReviewedAt);

@override
String toString() {
  return 'ReviewCard(id: $id, conversationId: $conversationId, interest: $interest, front: $front, back: $back, schedule: $schedule, createdAt: $createdAt, lastReviewedAt: $lastReviewedAt)';
}


}

/// @nodoc
abstract mixin class $ReviewCardCopyWith<$Res>  {
  factory $ReviewCardCopyWith(ReviewCard value, $Res Function(ReviewCard) _then) = _$ReviewCardCopyWithImpl;
@useResult
$Res call({
 String id, String? conversationId, UserInterest? interest, String front, String back, CardSchedule schedule, DateTime createdAt, DateTime? lastReviewedAt
});


$CardScheduleCopyWith<$Res> get schedule;

}
/// @nodoc
class _$ReviewCardCopyWithImpl<$Res>
    implements $ReviewCardCopyWith<$Res> {
  _$ReviewCardCopyWithImpl(this._self, this._then);

  final ReviewCard _self;
  final $Res Function(ReviewCard) _then;

/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? conversationId = freezed,Object? interest = freezed,Object? front = null,Object? back = null,Object? schedule = null,Object? createdAt = null,Object? lastReviewedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String?,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as String,back: null == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as CardSchedule,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardScheduleCopyWith<$Res> get schedule {
  
  return $CardScheduleCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReviewCard].
extension ReviewCardPatterns on ReviewCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewCard value)  $default,){
final _that = this;
switch (_that) {
case _ReviewCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewCard value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? conversationId,  UserInterest? interest,  String front,  String back,  CardSchedule schedule,  DateTime createdAt,  DateTime? lastReviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewCard() when $default != null:
return $default(_that.id,_that.conversationId,_that.interest,_that.front,_that.back,_that.schedule,_that.createdAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? conversationId,  UserInterest? interest,  String front,  String back,  CardSchedule schedule,  DateTime createdAt,  DateTime? lastReviewedAt)  $default,) {final _that = this;
switch (_that) {
case _ReviewCard():
return $default(_that.id,_that.conversationId,_that.interest,_that.front,_that.back,_that.schedule,_that.createdAt,_that.lastReviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? conversationId,  UserInterest? interest,  String front,  String back,  CardSchedule schedule,  DateTime createdAt,  DateTime? lastReviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _ReviewCard() when $default != null:
return $default(_that.id,_that.conversationId,_that.interest,_that.front,_that.back,_that.schedule,_that.createdAt,_that.lastReviewedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewCard implements ReviewCard {
  const _ReviewCard({required this.id, required this.conversationId, required this.interest, required this.front, required this.back, required this.schedule, required this.createdAt, this.lastReviewedAt});
  

@override final  String id;
/// Where it came from; `null` once that conversation is deleted.
@override final  String? conversationId;
@override final  UserInterest? interest;
@override final  String front;
@override final  String back;
@override final  CardSchedule schedule;
@override final  DateTime createdAt;
@override final  DateTime? lastReviewedAt;

/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewCardCopyWith<_ReviewCard> get copyWith => __$ReviewCardCopyWithImpl<_ReviewCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewCard&&(identical(other.id, id) || other.id == id)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.front, front) || other.front == front)&&(identical(other.back, back) || other.back == back)&&(identical(other.schedule, schedule) || other.schedule == schedule)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,conversationId,interest,front,back,schedule,createdAt,lastReviewedAt);

@override
String toString() {
  return 'ReviewCard(id: $id, conversationId: $conversationId, interest: $interest, front: $front, back: $back, schedule: $schedule, createdAt: $createdAt, lastReviewedAt: $lastReviewedAt)';
}


}

/// @nodoc
abstract mixin class _$ReviewCardCopyWith<$Res> implements $ReviewCardCopyWith<$Res> {
  factory _$ReviewCardCopyWith(_ReviewCard value, $Res Function(_ReviewCard) _then) = __$ReviewCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String? conversationId, UserInterest? interest, String front, String back, CardSchedule schedule, DateTime createdAt, DateTime? lastReviewedAt
});


@override $CardScheduleCopyWith<$Res> get schedule;

}
/// @nodoc
class __$ReviewCardCopyWithImpl<$Res>
    implements _$ReviewCardCopyWith<$Res> {
  __$ReviewCardCopyWithImpl(this._self, this._then);

  final _ReviewCard _self;
  final $Res Function(_ReviewCard) _then;

/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? conversationId = freezed,Object? interest = freezed,Object? front = null,Object? back = null,Object? schedule = null,Object? createdAt = null,Object? lastReviewedAt = freezed,}) {
  return _then(_ReviewCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String?,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,front: null == front ? _self.front : front // ignore: cast_nullable_to_non_nullable
as String,back: null == back ? _self.back : back // ignore: cast_nullable_to_non_nullable
as String,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as CardSchedule,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReviewedAt: freezed == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ReviewCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardScheduleCopyWith<$Res> get schedule {
  
  return $CardScheduleCopyWith<$Res>(_self.schedule, (value) {
    return _then(_self.copyWith(schedule: value));
  });
}
}

// dart format on
