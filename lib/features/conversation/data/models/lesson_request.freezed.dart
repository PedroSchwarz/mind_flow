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

 String get topic; UserInterest? get interest; LearningLevel get level;/// The learning path step this lesson teaches; `null` for a lesson on
/// its own.
 String? get pathStepId;/// Where the lesson sits in its path, told to the model so it builds on
/// the earlier steps.
 String? get curriculum;/// The language the lesson practices hearing and saying, from its path.
 PracticeLanguage? get practiceLanguage;/// A photo or PDF the lesson teaches from. With it, [topic] may be
/// empty: the attachment's subject is named first.
 Attachment? get attachment;
/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonRequestCopyWith<LessonRequest> get copyWith => _$LessonRequestCopyWithImpl<LessonRequest>(this as LessonRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonRequest&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level)&&(identical(other.pathStepId, pathStepId) || other.pathStepId == pathStepId)&&(identical(other.curriculum, curriculum) || other.curriculum == curriculum)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage)&&(identical(other.attachment, attachment) || other.attachment == attachment));
}


@override
int get hashCode => Object.hash(runtimeType,topic,interest,level,pathStepId,curriculum,practiceLanguage,attachment);

@override
String toString() {
  return 'LessonRequest(topic: $topic, interest: $interest, level: $level, pathStepId: $pathStepId, curriculum: $curriculum, practiceLanguage: $practiceLanguage, attachment: $attachment)';
}


}

/// @nodoc
abstract mixin class $LessonRequestCopyWith<$Res>  {
  factory $LessonRequestCopyWith(LessonRequest value, $Res Function(LessonRequest) _then) = _$LessonRequestCopyWithImpl;
@useResult
$Res call({
 String topic, UserInterest? interest, LearningLevel level, String? pathStepId, String? curriculum, PracticeLanguage? practiceLanguage, Attachment? attachment
});


$AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class _$LessonRequestCopyWithImpl<$Res>
    implements $LessonRequestCopyWith<$Res> {
  _$LessonRequestCopyWithImpl(this._self, this._then);

  final LessonRequest _self;
  final $Res Function(LessonRequest) _then;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? topic = null,Object? interest = freezed,Object? level = null,Object? pathStepId = freezed,Object? curriculum = freezed,Object? practiceLanguage = freezed,Object? attachment = freezed,}) {
  return _then(_self.copyWith(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,pathStepId: freezed == pathStepId ? _self.pathStepId : pathStepId // ignore: cast_nullable_to_non_nullable
as String?,curriculum: freezed == curriculum ? _self.curriculum : curriculum // ignore: cast_nullable_to_non_nullable
as String?,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,
  ));
}
/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String topic,  UserInterest? interest,  LearningLevel level,  String? pathStepId,  String? curriculum,  PracticeLanguage? practiceLanguage,  Attachment? attachment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
return $default(_that.topic,_that.interest,_that.level,_that.pathStepId,_that.curriculum,_that.practiceLanguage,_that.attachment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String topic,  UserInterest? interest,  LearningLevel level,  String? pathStepId,  String? curriculum,  PracticeLanguage? practiceLanguage,  Attachment? attachment)  $default,) {final _that = this;
switch (_that) {
case _LessonRequest():
return $default(_that.topic,_that.interest,_that.level,_that.pathStepId,_that.curriculum,_that.practiceLanguage,_that.attachment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String topic,  UserInterest? interest,  LearningLevel level,  String? pathStepId,  String? curriculum,  PracticeLanguage? practiceLanguage,  Attachment? attachment)?  $default,) {final _that = this;
switch (_that) {
case _LessonRequest() when $default != null:
return $default(_that.topic,_that.interest,_that.level,_that.pathStepId,_that.curriculum,_that.practiceLanguage,_that.attachment);case _:
  return null;

}
}

}

/// @nodoc


class _LessonRequest implements LessonRequest {
  const _LessonRequest({required this.topic, required this.interest, required this.level, this.pathStepId, this.curriculum, this.practiceLanguage, this.attachment});
  

@override final  String topic;
@override final  UserInterest? interest;
@override final  LearningLevel level;
/// The learning path step this lesson teaches; `null` for a lesson on
/// its own.
@override final  String? pathStepId;
/// Where the lesson sits in its path, told to the model so it builds on
/// the earlier steps.
@override final  String? curriculum;
/// The language the lesson practices hearing and saying, from its path.
@override final  PracticeLanguage? practiceLanguage;
/// A photo or PDF the lesson teaches from. With it, [topic] may be
/// empty: the attachment's subject is named first.
@override final  Attachment? attachment;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonRequestCopyWith<_LessonRequest> get copyWith => __$LessonRequestCopyWithImpl<_LessonRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonRequest&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level)&&(identical(other.pathStepId, pathStepId) || other.pathStepId == pathStepId)&&(identical(other.curriculum, curriculum) || other.curriculum == curriculum)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage)&&(identical(other.attachment, attachment) || other.attachment == attachment));
}


@override
int get hashCode => Object.hash(runtimeType,topic,interest,level,pathStepId,curriculum,practiceLanguage,attachment);

@override
String toString() {
  return 'LessonRequest(topic: $topic, interest: $interest, level: $level, pathStepId: $pathStepId, curriculum: $curriculum, practiceLanguage: $practiceLanguage, attachment: $attachment)';
}


}

/// @nodoc
abstract mixin class _$LessonRequestCopyWith<$Res> implements $LessonRequestCopyWith<$Res> {
  factory _$LessonRequestCopyWith(_LessonRequest value, $Res Function(_LessonRequest) _then) = __$LessonRequestCopyWithImpl;
@override @useResult
$Res call({
 String topic, UserInterest? interest, LearningLevel level, String? pathStepId, String? curriculum, PracticeLanguage? practiceLanguage, Attachment? attachment
});


@override $AttachmentCopyWith<$Res>? get attachment;

}
/// @nodoc
class __$LessonRequestCopyWithImpl<$Res>
    implements _$LessonRequestCopyWith<$Res> {
  __$LessonRequestCopyWithImpl(this._self, this._then);

  final _LessonRequest _self;
  final $Res Function(_LessonRequest) _then;

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? topic = null,Object? interest = freezed,Object? level = null,Object? pathStepId = freezed,Object? curriculum = freezed,Object? practiceLanguage = freezed,Object? attachment = freezed,}) {
  return _then(_LessonRequest(
topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,pathStepId: freezed == pathStepId ? _self.pathStepId : pathStepId // ignore: cast_nullable_to_non_nullable
as String?,curriculum: freezed == curriculum ? _self.curriculum : curriculum // ignore: cast_nullable_to_non_nullable
as String?,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,attachment: freezed == attachment ? _self.attachment : attachment // ignore: cast_nullable_to_non_nullable
as Attachment?,
  ));
}

/// Create a copy of LessonRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttachmentCopyWith<$Res>? get attachment {
    if (_self.attachment == null) {
    return null;
  }

  return $AttachmentCopyWith<$Res>(_self.attachment!, (value) {
    return _then(_self.copyWith(attachment: value));
  });
}
}

// dart format on
