// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phrase_practice_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhrasePracticeState {

 PracticeStep get step;/// The latest attempt's rating; kept while the next one is recorded.
 PronunciationFeedback? get feedback;/// Why the latest attempt couldn't be rated; cleared by the next one.
 QuestionFailure? get failure;/// The microphone was denied: recording needs it allowed in Settings.
 bool get isMicrophoneDenied;/// The device has no voice for the language, so it can't read the
/// phrase aloud.
 bool get isVoiceMissing;
/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhrasePracticeStateCopyWith<PhrasePracticeState> get copyWith => _$PhrasePracticeStateCopyWithImpl<PhrasePracticeState>(this as PhrasePracticeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhrasePracticeState&&(identical(other.step, step) || other.step == step)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isMicrophoneDenied, isMicrophoneDenied) || other.isMicrophoneDenied == isMicrophoneDenied)&&(identical(other.isVoiceMissing, isVoiceMissing) || other.isVoiceMissing == isVoiceMissing));
}


@override
int get hashCode => Object.hash(runtimeType,step,feedback,failure,isMicrophoneDenied,isVoiceMissing);

@override
String toString() {
  return 'PhrasePracticeState(step: $step, feedback: $feedback, failure: $failure, isMicrophoneDenied: $isMicrophoneDenied, isVoiceMissing: $isVoiceMissing)';
}


}

/// @nodoc
abstract mixin class $PhrasePracticeStateCopyWith<$Res>  {
  factory $PhrasePracticeStateCopyWith(PhrasePracticeState value, $Res Function(PhrasePracticeState) _then) = _$PhrasePracticeStateCopyWithImpl;
@useResult
$Res call({
 PracticeStep step, PronunciationFeedback? feedback, QuestionFailure? failure, bool isMicrophoneDenied, bool isVoiceMissing
});


$PronunciationFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$PhrasePracticeStateCopyWithImpl<$Res>
    implements $PhrasePracticeStateCopyWith<$Res> {
  _$PhrasePracticeStateCopyWithImpl(this._self, this._then);

  final PhrasePracticeState _self;
  final $Res Function(PhrasePracticeState) _then;

/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? feedback = freezed,Object? failure = freezed,Object? isMicrophoneDenied = null,Object? isVoiceMissing = null,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as PracticeStep,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as PronunciationFeedback?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,isMicrophoneDenied: null == isMicrophoneDenied ? _self.isMicrophoneDenied : isMicrophoneDenied // ignore: cast_nullable_to_non_nullable
as bool,isVoiceMissing: null == isVoiceMissing ? _self.isVoiceMissing : isVoiceMissing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PronunciationFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $PronunciationFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhrasePracticeState].
extension PhrasePracticeStatePatterns on PhrasePracticeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhrasePracticeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhrasePracticeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhrasePracticeState value)  $default,){
final _that = this;
switch (_that) {
case _PhrasePracticeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhrasePracticeState value)?  $default,){
final _that = this;
switch (_that) {
case _PhrasePracticeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PracticeStep step,  PronunciationFeedback? feedback,  QuestionFailure? failure,  bool isMicrophoneDenied,  bool isVoiceMissing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhrasePracticeState() when $default != null:
return $default(_that.step,_that.feedback,_that.failure,_that.isMicrophoneDenied,_that.isVoiceMissing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PracticeStep step,  PronunciationFeedback? feedback,  QuestionFailure? failure,  bool isMicrophoneDenied,  bool isVoiceMissing)  $default,) {final _that = this;
switch (_that) {
case _PhrasePracticeState():
return $default(_that.step,_that.feedback,_that.failure,_that.isMicrophoneDenied,_that.isVoiceMissing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PracticeStep step,  PronunciationFeedback? feedback,  QuestionFailure? failure,  bool isMicrophoneDenied,  bool isVoiceMissing)?  $default,) {final _that = this;
switch (_that) {
case _PhrasePracticeState() when $default != null:
return $default(_that.step,_that.feedback,_that.failure,_that.isMicrophoneDenied,_that.isVoiceMissing);case _:
  return null;

}
}

}

/// @nodoc


class _PhrasePracticeState implements PhrasePracticeState {
  const _PhrasePracticeState({this.step = PracticeStep.ready, this.feedback, this.failure, this.isMicrophoneDenied = false, this.isVoiceMissing = false});
  

@override@JsonKey() final  PracticeStep step;
/// The latest attempt's rating; kept while the next one is recorded.
@override final  PronunciationFeedback? feedback;
/// Why the latest attempt couldn't be rated; cleared by the next one.
@override final  QuestionFailure? failure;
/// The microphone was denied: recording needs it allowed in Settings.
@override@JsonKey() final  bool isMicrophoneDenied;
/// The device has no voice for the language, so it can't read the
/// phrase aloud.
@override@JsonKey() final  bool isVoiceMissing;

/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhrasePracticeStateCopyWith<_PhrasePracticeState> get copyWith => __$PhrasePracticeStateCopyWithImpl<_PhrasePracticeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhrasePracticeState&&(identical(other.step, step) || other.step == step)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.isMicrophoneDenied, isMicrophoneDenied) || other.isMicrophoneDenied == isMicrophoneDenied)&&(identical(other.isVoiceMissing, isVoiceMissing) || other.isVoiceMissing == isVoiceMissing));
}


@override
int get hashCode => Object.hash(runtimeType,step,feedback,failure,isMicrophoneDenied,isVoiceMissing);

@override
String toString() {
  return 'PhrasePracticeState(step: $step, feedback: $feedback, failure: $failure, isMicrophoneDenied: $isMicrophoneDenied, isVoiceMissing: $isVoiceMissing)';
}


}

/// @nodoc
abstract mixin class _$PhrasePracticeStateCopyWith<$Res> implements $PhrasePracticeStateCopyWith<$Res> {
  factory _$PhrasePracticeStateCopyWith(_PhrasePracticeState value, $Res Function(_PhrasePracticeState) _then) = __$PhrasePracticeStateCopyWithImpl;
@override @useResult
$Res call({
 PracticeStep step, PronunciationFeedback? feedback, QuestionFailure? failure, bool isMicrophoneDenied, bool isVoiceMissing
});


@override $PronunciationFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$PhrasePracticeStateCopyWithImpl<$Res>
    implements _$PhrasePracticeStateCopyWith<$Res> {
  __$PhrasePracticeStateCopyWithImpl(this._self, this._then);

  final _PhrasePracticeState _self;
  final $Res Function(_PhrasePracticeState) _then;

/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? feedback = freezed,Object? failure = freezed,Object? isMicrophoneDenied = null,Object? isVoiceMissing = null,}) {
  return _then(_PhrasePracticeState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as PracticeStep,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as PronunciationFeedback?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure?,isMicrophoneDenied: null == isMicrophoneDenied ? _self.isMicrophoneDenied : isMicrophoneDenied // ignore: cast_nullable_to_non_nullable
as bool,isVoiceMissing: null == isVoiceMissing ? _self.isVoiceMissing : isVoiceMissing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PhrasePracticeState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PronunciationFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $PronunciationFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
