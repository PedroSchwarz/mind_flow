// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Conversation {

 String get id; UserInterest? get interest; String get question; String get answer; DateTime get createdAt;/// Set for lessons; `null` for quick questions.
 LearningLevel? get level;/// Study notes for [answer]; `null` until they're generated.
 AnswerInsights? get insights;/// For lessons practicing a language: the one its phrases to hear and
/// say are in.
 PracticeLanguage? get practiceLanguage;
/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationCopyWith<Conversation> get copyWith => _$ConversationCopyWithImpl<Conversation>(this as Conversation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Conversation&&(identical(other.id, id) || other.id == id)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.question, question) || other.question == question)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.level, level) || other.level == level)&&(identical(other.insights, insights) || other.insights == insights)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}


@override
int get hashCode => Object.hash(runtimeType,id,interest,question,answer,createdAt,level,insights,practiceLanguage);

@override
String toString() {
  return 'Conversation(id: $id, interest: $interest, question: $question, answer: $answer, createdAt: $createdAt, level: $level, insights: $insights, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class $ConversationCopyWith<$Res>  {
  factory $ConversationCopyWith(Conversation value, $Res Function(Conversation) _then) = _$ConversationCopyWithImpl;
@useResult
$Res call({
 String id, UserInterest? interest, String question, String answer, DateTime createdAt, LearningLevel? level, AnswerInsights? insights, PracticeLanguage? practiceLanguage
});


$AnswerInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class _$ConversationCopyWithImpl<$Res>
    implements $ConversationCopyWith<$Res> {
  _$ConversationCopyWithImpl(this._self, this._then);

  final Conversation _self;
  final $Res Function(Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? interest = freezed,Object? question = null,Object? answer = null,Object? createdAt = null,Object? level = freezed,Object? insights = freezed,Object? practiceLanguage = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel?,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as AnswerInsights?,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,
  ));
}
/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswerInsightsCopyWith<$Res>? get insights {
    if (_self.insights == null) {
    return null;
  }

  return $AnswerInsightsCopyWith<$Res>(_self.insights!, (value) {
    return _then(_self.copyWith(insights: value));
  });
}
}


/// Adds pattern-matching-related methods to [Conversation].
extension ConversationPatterns on Conversation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Conversation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Conversation value)  $default,){
final _that = this;
switch (_that) {
case _Conversation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Conversation value)?  $default,){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  UserInterest? interest,  String question,  String answer,  DateTime createdAt,  LearningLevel? level,  AnswerInsights? insights,  PracticeLanguage? practiceLanguage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.interest,_that.question,_that.answer,_that.createdAt,_that.level,_that.insights,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  UserInterest? interest,  String question,  String answer,  DateTime createdAt,  LearningLevel? level,  AnswerInsights? insights,  PracticeLanguage? practiceLanguage)  $default,) {final _that = this;
switch (_that) {
case _Conversation():
return $default(_that.id,_that.interest,_that.question,_that.answer,_that.createdAt,_that.level,_that.insights,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  UserInterest? interest,  String question,  String answer,  DateTime createdAt,  LearningLevel? level,  AnswerInsights? insights,  PracticeLanguage? practiceLanguage)?  $default,) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.interest,_that.question,_that.answer,_that.createdAt,_that.level,_that.insights,_that.practiceLanguage);case _:
  return null;

}
}

}

/// @nodoc


class _Conversation extends Conversation {
  const _Conversation({required this.id, required this.interest, required this.question, required this.answer, required this.createdAt, this.level, this.insights, this.practiceLanguage}): super._();
  

@override final  String id;
@override final  UserInterest? interest;
@override final  String question;
@override final  String answer;
@override final  DateTime createdAt;
/// Set for lessons; `null` for quick questions.
@override final  LearningLevel? level;
/// Study notes for [answer]; `null` until they're generated.
@override final  AnswerInsights? insights;
/// For lessons practicing a language: the one its phrases to hear and
/// say are in.
@override final  PracticeLanguage? practiceLanguage;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationCopyWith<_Conversation> get copyWith => __$ConversationCopyWithImpl<_Conversation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conversation&&(identical(other.id, id) || other.id == id)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.question, question) || other.question == question)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.level, level) || other.level == level)&&(identical(other.insights, insights) || other.insights == insights)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}


@override
int get hashCode => Object.hash(runtimeType,id,interest,question,answer,createdAt,level,insights,practiceLanguage);

@override
String toString() {
  return 'Conversation(id: $id, interest: $interest, question: $question, answer: $answer, createdAt: $createdAt, level: $level, insights: $insights, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class _$ConversationCopyWith<$Res> implements $ConversationCopyWith<$Res> {
  factory _$ConversationCopyWith(_Conversation value, $Res Function(_Conversation) _then) = __$ConversationCopyWithImpl;
@override @useResult
$Res call({
 String id, UserInterest? interest, String question, String answer, DateTime createdAt, LearningLevel? level, AnswerInsights? insights, PracticeLanguage? practiceLanguage
});


@override $AnswerInsightsCopyWith<$Res>? get insights;

}
/// @nodoc
class __$ConversationCopyWithImpl<$Res>
    implements _$ConversationCopyWith<$Res> {
  __$ConversationCopyWithImpl(this._self, this._then);

  final _Conversation _self;
  final $Res Function(_Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? interest = freezed,Object? question = null,Object? answer = null,Object? createdAt = null,Object? level = freezed,Object? insights = freezed,Object? practiceLanguage = freezed,}) {
  return _then(_Conversation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel?,insights: freezed == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as AnswerInsights?,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,
  ));
}

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnswerInsightsCopyWith<$Res>? get insights {
    if (_self.insights == null) {
    return null;
  }

  return $AnswerInsightsCopyWith<$Res>(_self.insights!, (value) {
    return _then(_self.copyWith(insights: value));
  });
}
}

// dart format on
