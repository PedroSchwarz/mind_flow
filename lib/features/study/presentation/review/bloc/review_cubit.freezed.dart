// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewState {

/// Every card, soonest due first. `null` until they're read from the
/// database.
 List<ReviewCard>? get cards;/// What "due" is measured against; moved on with every change.
 DateTime get now;/// The current card's answer is showing.
 bool get isRevealed;/// Cards reviewed since the tab was opened.
 int get reviewedCount;
/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewStateCopyWith<ReviewState> get copyWith => _$ReviewStateCopyWithImpl<ReviewState>(this as ReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewState&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.now, now) || other.now == now)&&(identical(other.isRevealed, isRevealed) || other.isRevealed == isRevealed)&&(identical(other.reviewedCount, reviewedCount) || other.reviewedCount == reviewedCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cards),now,isRevealed,reviewedCount);

@override
String toString() {
  return 'ReviewState(cards: $cards, now: $now, isRevealed: $isRevealed, reviewedCount: $reviewedCount)';
}


}

/// @nodoc
abstract mixin class $ReviewStateCopyWith<$Res>  {
  factory $ReviewStateCopyWith(ReviewState value, $Res Function(ReviewState) _then) = _$ReviewStateCopyWithImpl;
@useResult
$Res call({
 List<ReviewCard>? cards, DateTime now, bool isRevealed, int reviewedCount
});




}
/// @nodoc
class _$ReviewStateCopyWithImpl<$Res>
    implements $ReviewStateCopyWith<$Res> {
  _$ReviewStateCopyWithImpl(this._self, this._then);

  final ReviewState _self;
  final $Res Function(ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cards = freezed,Object? now = null,Object? isRevealed = null,Object? reviewedCount = null,}) {
  return _then(_self.copyWith(
cards: freezed == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<ReviewCard>?,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,isRevealed: null == isRevealed ? _self.isRevealed : isRevealed // ignore: cast_nullable_to_non_nullable
as bool,reviewedCount: null == reviewedCount ? _self.reviewedCount : reviewedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewState].
extension ReviewStatePatterns on ReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewState value)  $default,){
final _that = this;
switch (_that) {
case _ReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReviewCard>? cards,  DateTime now,  bool isRevealed,  int reviewedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
return $default(_that.cards,_that.now,_that.isRevealed,_that.reviewedCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReviewCard>? cards,  DateTime now,  bool isRevealed,  int reviewedCount)  $default,) {final _that = this;
switch (_that) {
case _ReviewState():
return $default(_that.cards,_that.now,_that.isRevealed,_that.reviewedCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReviewCard>? cards,  DateTime now,  bool isRevealed,  int reviewedCount)?  $default,) {final _that = this;
switch (_that) {
case _ReviewState() when $default != null:
return $default(_that.cards,_that.now,_that.isRevealed,_that.reviewedCount);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewState extends ReviewState {
  const _ReviewState({required final  List<ReviewCard>? cards, required this.now, this.isRevealed = false, this.reviewedCount = 0}): _cards = cards,super._();
  

/// Every card, soonest due first. `null` until they're read from the
/// database.
 final  List<ReviewCard>? _cards;
/// Every card, soonest due first. `null` until they're read from the
/// database.
@override List<ReviewCard>? get cards {
  final value = _cards;
  if (value == null) return null;
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// What "due" is measured against; moved on with every change.
@override final  DateTime now;
/// The current card's answer is showing.
@override@JsonKey() final  bool isRevealed;
/// Cards reviewed since the tab was opened.
@override@JsonKey() final  int reviewedCount;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewStateCopyWith<_ReviewState> get copyWith => __$ReviewStateCopyWithImpl<_ReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewState&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.now, now) || other.now == now)&&(identical(other.isRevealed, isRevealed) || other.isRevealed == isRevealed)&&(identical(other.reviewedCount, reviewedCount) || other.reviewedCount == reviewedCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cards),now,isRevealed,reviewedCount);

@override
String toString() {
  return 'ReviewState(cards: $cards, now: $now, isRevealed: $isRevealed, reviewedCount: $reviewedCount)';
}


}

/// @nodoc
abstract mixin class _$ReviewStateCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory _$ReviewStateCopyWith(_ReviewState value, $Res Function(_ReviewState) _then) = __$ReviewStateCopyWithImpl;
@override @useResult
$Res call({
 List<ReviewCard>? cards, DateTime now, bool isRevealed, int reviewedCount
});




}
/// @nodoc
class __$ReviewStateCopyWithImpl<$Res>
    implements _$ReviewStateCopyWith<$Res> {
  __$ReviewStateCopyWithImpl(this._self, this._then);

  final _ReviewState _self;
  final $Res Function(_ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cards = freezed,Object? now = null,Object? isRevealed = null,Object? reviewedCount = null,}) {
  return _then(_ReviewState(
cards: freezed == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<ReviewCard>?,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,isRevealed: null == isRevealed ? _self.isRevealed : isRevealed // ignore: cast_nullable_to_non_nullable
as bool,reviewedCount: null == reviewedCount ? _self.reviewedCount : reviewedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
