// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'explain_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExplainState {

 String get phrase;/// Written so far; complete once [isDone].
 String get explanation; bool get isDone; QuestionFailure? get failure; ExplainCardStatus get cardStatus;
/// Create a copy of ExplainState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExplainStateCopyWith<ExplainState> get copyWith => _$ExplainStateCopyWithImpl<ExplainState>(this as ExplainState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExplainState&&(identical(other.phrase, phrase) || other.phrase == phrase)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.cardStatus, cardStatus) || other.cardStatus == cardStatus));
}


@override
int get hashCode => Object.hash(runtimeType,phrase,explanation,isDone,failure,cardStatus);

@override
String toString() {
  return 'ExplainState(phrase: $phrase, explanation: $explanation, isDone: $isDone, failure: $failure, cardStatus: $cardStatus)';
}


}

/// @nodoc
abstract mixin class $ExplainStateCopyWith<$Res>  {
  factory $ExplainStateCopyWith(ExplainState value, $Res Function(ExplainState) _then) = _$ExplainStateCopyWithImpl;
@useResult
$Res call({
 String phrase, String explanation, bool isDone, QuestionFailure? failure, ExplainCardStatus cardStatus
});




}
/// @nodoc
class _$ExplainStateCopyWithImpl<$Res>
    implements $ExplainStateCopyWith<$Res> {
  _$ExplainStateCopyWithImpl(this._self, this._then);

  final ExplainState _self;
  final $Res Function(ExplainState) _then;

/// Create a copy of ExplainState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phrase = null,Object? explanation = null,Object? isDone = null,Object? failure = freezed,Object? cardStatus = null,}) {
  return _then(_self.copyWith(
phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,cardStatus: null == cardStatus ? _self.cardStatus : cardStatus // ignore: cast_nullable_to_non_nullable
as ExplainCardStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [ExplainState].
extension ExplainStatePatterns on ExplainState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExplainState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExplainState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExplainState value)  $default,){
final _that = this;
switch (_that) {
case _ExplainState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExplainState value)?  $default,){
final _that = this;
switch (_that) {
case _ExplainState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phrase,  String explanation,  bool isDone,  QuestionFailure? failure,  ExplainCardStatus cardStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExplainState() when $default != null:
return $default(_that.phrase,_that.explanation,_that.isDone,_that.failure,_that.cardStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phrase,  String explanation,  bool isDone,  QuestionFailure? failure,  ExplainCardStatus cardStatus)  $default,) {final _that = this;
switch (_that) {
case _ExplainState():
return $default(_that.phrase,_that.explanation,_that.isDone,_that.failure,_that.cardStatus);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phrase,  String explanation,  bool isDone,  QuestionFailure? failure,  ExplainCardStatus cardStatus)?  $default,) {final _that = this;
switch (_that) {
case _ExplainState() when $default != null:
return $default(_that.phrase,_that.explanation,_that.isDone,_that.failure,_that.cardStatus);case _:
  return null;

}
}

}

/// @nodoc


class _ExplainState extends ExplainState {
  const _ExplainState({required this.phrase, this.explanation = '', this.isDone = false, this.failure, this.cardStatus = ExplainCardStatus.none}): super._();
  

@override final  String phrase;
/// Written so far; complete once [isDone].
@override@JsonKey() final  String explanation;
@override@JsonKey() final  bool isDone;
@override final  QuestionFailure? failure;
@override@JsonKey() final  ExplainCardStatus cardStatus;

/// Create a copy of ExplainState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExplainStateCopyWith<_ExplainState> get copyWith => __$ExplainStateCopyWithImpl<_ExplainState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExplainState&&(identical(other.phrase, phrase) || other.phrase == phrase)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.isDone, isDone) || other.isDone == isDone)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.cardStatus, cardStatus) || other.cardStatus == cardStatus));
}


@override
int get hashCode => Object.hash(runtimeType,phrase,explanation,isDone,failure,cardStatus);

@override
String toString() {
  return 'ExplainState(phrase: $phrase, explanation: $explanation, isDone: $isDone, failure: $failure, cardStatus: $cardStatus)';
}


}

/// @nodoc
abstract mixin class _$ExplainStateCopyWith<$Res> implements $ExplainStateCopyWith<$Res> {
  factory _$ExplainStateCopyWith(_ExplainState value, $Res Function(_ExplainState) _then) = __$ExplainStateCopyWithImpl;
@override @useResult
$Res call({
 String phrase, String explanation, bool isDone, QuestionFailure? failure, ExplainCardStatus cardStatus
});




}
/// @nodoc
class __$ExplainStateCopyWithImpl<$Res>
    implements _$ExplainStateCopyWith<$Res> {
  __$ExplainStateCopyWithImpl(this._self, this._then);

  final _ExplainState _self;
  final $Res Function(_ExplainState) _then;

/// Create a copy of ExplainState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phrase = null,Object? explanation = null,Object? isDone = null,Object? failure = freezed,Object? cardStatus = null,}) {
  return _then(_ExplainState(
phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as String,explanation: null == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String,isDone: null == isDone ? _self.isDone : isDone // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,cardStatus: null == cardStatus ? _self.cardStatus : cardStatus // ignore: cast_nullable_to_non_nullable
as ExplainCardStatus,
  ));
}


}

// dart format on
