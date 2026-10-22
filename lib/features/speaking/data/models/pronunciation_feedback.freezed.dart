// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pronunciation_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PronunciationFeedback {

/// What the learner said, as the model heard it.
 String get heard; PronunciationRating get rating;/// The sounds to work on, one short sentence each; empty when it was
/// good.
 List<String> get tips;
/// Create a copy of PronunciationFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PronunciationFeedbackCopyWith<PronunciationFeedback> get copyWith => _$PronunciationFeedbackCopyWithImpl<PronunciationFeedback>(this as PronunciationFeedback, _$identity);

  /// Serializes this PronunciationFeedback to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PronunciationFeedback&&(identical(other.heard, heard) || other.heard == heard)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.tips, tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,heard,rating,const DeepCollectionEquality().hash(tips));

@override
String toString() {
  return 'PronunciationFeedback(heard: $heard, rating: $rating, tips: $tips)';
}


}

/// @nodoc
abstract mixin class $PronunciationFeedbackCopyWith<$Res>  {
  factory $PronunciationFeedbackCopyWith(PronunciationFeedback value, $Res Function(PronunciationFeedback) _then) = _$PronunciationFeedbackCopyWithImpl;
@useResult
$Res call({
 String heard, PronunciationRating rating, List<String> tips
});




}
/// @nodoc
class _$PronunciationFeedbackCopyWithImpl<$Res>
    implements $PronunciationFeedbackCopyWith<$Res> {
  _$PronunciationFeedbackCopyWithImpl(this._self, this._then);

  final PronunciationFeedback _self;
  final $Res Function(PronunciationFeedback) _then;

/// Create a copy of PronunciationFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? heard = null,Object? rating = null,Object? tips = null,}) {
  return _then(_self.copyWith(
heard: null == heard ? _self.heard : heard // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as PronunciationRating,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [PronunciationFeedback].
extension PronunciationFeedbackPatterns on PronunciationFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PronunciationFeedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PronunciationFeedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PronunciationFeedback value)  $default,){
final _that = this;
switch (_that) {
case _PronunciationFeedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PronunciationFeedback value)?  $default,){
final _that = this;
switch (_that) {
case _PronunciationFeedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String heard,  PronunciationRating rating,  List<String> tips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PronunciationFeedback() when $default != null:
return $default(_that.heard,_that.rating,_that.tips);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String heard,  PronunciationRating rating,  List<String> tips)  $default,) {final _that = this;
switch (_that) {
case _PronunciationFeedback():
return $default(_that.heard,_that.rating,_that.tips);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String heard,  PronunciationRating rating,  List<String> tips)?  $default,) {final _that = this;
switch (_that) {
case _PronunciationFeedback() when $default != null:
return $default(_that.heard,_that.rating,_that.tips);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PronunciationFeedback implements PronunciationFeedback {
  const _PronunciationFeedback({required this.heard, required this.rating, required final  List<String> tips}): _tips = tips;
  factory _PronunciationFeedback.fromJson(Map<String, dynamic> json) => _$PronunciationFeedbackFromJson(json);

/// What the learner said, as the model heard it.
@override final  String heard;
@override final  PronunciationRating rating;
/// The sounds to work on, one short sentence each; empty when it was
/// good.
 final  List<String> _tips;
/// The sounds to work on, one short sentence each; empty when it was
/// good.
@override List<String> get tips {
  if (_tips is EqualUnmodifiableListView) return _tips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tips);
}


/// Create a copy of PronunciationFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PronunciationFeedbackCopyWith<_PronunciationFeedback> get copyWith => __$PronunciationFeedbackCopyWithImpl<_PronunciationFeedback>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PronunciationFeedbackToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PronunciationFeedback&&(identical(other.heard, heard) || other.heard == heard)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other._tips, _tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,heard,rating,const DeepCollectionEquality().hash(_tips));

@override
String toString() {
  return 'PronunciationFeedback(heard: $heard, rating: $rating, tips: $tips)';
}


}

/// @nodoc
abstract mixin class _$PronunciationFeedbackCopyWith<$Res> implements $PronunciationFeedbackCopyWith<$Res> {
  factory _$PronunciationFeedbackCopyWith(_PronunciationFeedback value, $Res Function(_PronunciationFeedback) _then) = __$PronunciationFeedbackCopyWithImpl;
@override @useResult
$Res call({
 String heard, PronunciationRating rating, List<String> tips
});




}
/// @nodoc
class __$PronunciationFeedbackCopyWithImpl<$Res>
    implements _$PronunciationFeedbackCopyWith<$Res> {
  __$PronunciationFeedbackCopyWithImpl(this._self, this._then);

  final _PronunciationFeedback _self;
  final $Res Function(_PronunciationFeedback) _then;

/// Create a copy of PronunciationFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? heard = null,Object? rating = null,Object? tips = null,}) {
  return _then(_PronunciationFeedback(
heard: null == heard ? _self.heard : heard // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as PronunciationRating,tips: null == tips ? _self._tips : tips // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
