// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudyProgress {

/// Days in a row with some learning, up to today (or yesterday, while
/// today can still keep it going).
 int get streakDays;/// Learning actions (questions asked, quizzes finished, cards reviewed)
/// per local day for the last 7 days, oldest first: the last is today.
 List<int> get weekActions;/// Every question asked: opening ones and follow-ups.
 int get questionCount; int get lessonCount; int get quizCount; int get quizCorrectCount; int get quizQuestionCount; int get cardCount; int get masteredCardCount; int get dueCardCount;/// Conversations per interest, most first; interests without any are
/// left out.
 List<({UserInterest interest, int count})> get conversationsByInterest;
/// Create a copy of StudyProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudyProgressCopyWith<StudyProgress> get copyWith => _$StudyProgressCopyWithImpl<StudyProgress>(this as StudyProgress, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudyProgress&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&const DeepCollectionEquality().equals(other.weekActions, weekActions)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.lessonCount, lessonCount) || other.lessonCount == lessonCount)&&(identical(other.quizCount, quizCount) || other.quizCount == quizCount)&&(identical(other.quizCorrectCount, quizCorrectCount) || other.quizCorrectCount == quizCorrectCount)&&(identical(other.quizQuestionCount, quizQuestionCount) || other.quizQuestionCount == quizQuestionCount)&&(identical(other.cardCount, cardCount) || other.cardCount == cardCount)&&(identical(other.masteredCardCount, masteredCardCount) || other.masteredCardCount == masteredCardCount)&&(identical(other.dueCardCount, dueCardCount) || other.dueCardCount == dueCardCount)&&const DeepCollectionEquality().equals(other.conversationsByInterest, conversationsByInterest));
}


@override
int get hashCode => Object.hash(runtimeType,streakDays,const DeepCollectionEquality().hash(weekActions),questionCount,lessonCount,quizCount,quizCorrectCount,quizQuestionCount,cardCount,masteredCardCount,dueCardCount,const DeepCollectionEquality().hash(conversationsByInterest));

@override
String toString() {
  return 'StudyProgress(streakDays: $streakDays, weekActions: $weekActions, questionCount: $questionCount, lessonCount: $lessonCount, quizCount: $quizCount, quizCorrectCount: $quizCorrectCount, quizQuestionCount: $quizQuestionCount, cardCount: $cardCount, masteredCardCount: $masteredCardCount, dueCardCount: $dueCardCount, conversationsByInterest: $conversationsByInterest)';
}


}

/// @nodoc
abstract mixin class $StudyProgressCopyWith<$Res>  {
  factory $StudyProgressCopyWith(StudyProgress value, $Res Function(StudyProgress) _then) = _$StudyProgressCopyWithImpl;
@useResult
$Res call({
 int streakDays, List<int> weekActions, int questionCount, int lessonCount, int quizCount, int quizCorrectCount, int quizQuestionCount, int cardCount, int masteredCardCount, int dueCardCount, List<({UserInterest interest, int count})> conversationsByInterest
});




}
/// @nodoc
class _$StudyProgressCopyWithImpl<$Res>
    implements $StudyProgressCopyWith<$Res> {
  _$StudyProgressCopyWithImpl(this._self, this._then);

  final StudyProgress _self;
  final $Res Function(StudyProgress) _then;

/// Create a copy of StudyProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? streakDays = null,Object? weekActions = null,Object? questionCount = null,Object? lessonCount = null,Object? quizCount = null,Object? quizCorrectCount = null,Object? quizQuestionCount = null,Object? cardCount = null,Object? masteredCardCount = null,Object? dueCardCount = null,Object? conversationsByInterest = null,}) {
  return _then(_self.copyWith(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,weekActions: null == weekActions ? _self.weekActions : weekActions // ignore: cast_nullable_to_non_nullable
as List<int>,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,lessonCount: null == lessonCount ? _self.lessonCount : lessonCount // ignore: cast_nullable_to_non_nullable
as int,quizCount: null == quizCount ? _self.quizCount : quizCount // ignore: cast_nullable_to_non_nullable
as int,quizCorrectCount: null == quizCorrectCount ? _self.quizCorrectCount : quizCorrectCount // ignore: cast_nullable_to_non_nullable
as int,quizQuestionCount: null == quizQuestionCount ? _self.quizQuestionCount : quizQuestionCount // ignore: cast_nullable_to_non_nullable
as int,cardCount: null == cardCount ? _self.cardCount : cardCount // ignore: cast_nullable_to_non_nullable
as int,masteredCardCount: null == masteredCardCount ? _self.masteredCardCount : masteredCardCount // ignore: cast_nullable_to_non_nullable
as int,dueCardCount: null == dueCardCount ? _self.dueCardCount : dueCardCount // ignore: cast_nullable_to_non_nullable
as int,conversationsByInterest: null == conversationsByInterest ? _self.conversationsByInterest : conversationsByInterest // ignore: cast_nullable_to_non_nullable
as List<({UserInterest interest, int count})>,
  ));
}

}


/// Adds pattern-matching-related methods to [StudyProgress].
extension StudyProgressPatterns on StudyProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudyProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudyProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudyProgress value)  $default,){
final _that = this;
switch (_that) {
case _StudyProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudyProgress value)?  $default,){
final _that = this;
switch (_that) {
case _StudyProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int streakDays,  List<int> weekActions,  int questionCount,  int lessonCount,  int quizCount,  int quizCorrectCount,  int quizQuestionCount,  int cardCount,  int masteredCardCount,  int dueCardCount,  List<({UserInterest interest, int count})> conversationsByInterest)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudyProgress() when $default != null:
return $default(_that.streakDays,_that.weekActions,_that.questionCount,_that.lessonCount,_that.quizCount,_that.quizCorrectCount,_that.quizQuestionCount,_that.cardCount,_that.masteredCardCount,_that.dueCardCount,_that.conversationsByInterest);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int streakDays,  List<int> weekActions,  int questionCount,  int lessonCount,  int quizCount,  int quizCorrectCount,  int quizQuestionCount,  int cardCount,  int masteredCardCount,  int dueCardCount,  List<({UserInterest interest, int count})> conversationsByInterest)  $default,) {final _that = this;
switch (_that) {
case _StudyProgress():
return $default(_that.streakDays,_that.weekActions,_that.questionCount,_that.lessonCount,_that.quizCount,_that.quizCorrectCount,_that.quizQuestionCount,_that.cardCount,_that.masteredCardCount,_that.dueCardCount,_that.conversationsByInterest);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int streakDays,  List<int> weekActions,  int questionCount,  int lessonCount,  int quizCount,  int quizCorrectCount,  int quizQuestionCount,  int cardCount,  int masteredCardCount,  int dueCardCount,  List<({UserInterest interest, int count})> conversationsByInterest)?  $default,) {final _that = this;
switch (_that) {
case _StudyProgress() when $default != null:
return $default(_that.streakDays,_that.weekActions,_that.questionCount,_that.lessonCount,_that.quizCount,_that.quizCorrectCount,_that.quizQuestionCount,_that.cardCount,_that.masteredCardCount,_that.dueCardCount,_that.conversationsByInterest);case _:
  return null;

}
}

}

/// @nodoc


class _StudyProgress extends StudyProgress {
  const _StudyProgress({required this.streakDays, required final  List<int> weekActions, required this.questionCount, required this.lessonCount, required this.quizCount, required this.quizCorrectCount, required this.quizQuestionCount, required this.cardCount, required this.masteredCardCount, required this.dueCardCount, required final  List<({UserInterest interest, int count})> conversationsByInterest}): _weekActions = weekActions,_conversationsByInterest = conversationsByInterest,super._();
  

/// Days in a row with some learning, up to today (or yesterday, while
/// today can still keep it going).
@override final  int streakDays;
/// Learning actions (questions asked, quizzes finished, cards reviewed)
/// per local day for the last 7 days, oldest first: the last is today.
 final  List<int> _weekActions;
/// Learning actions (questions asked, quizzes finished, cards reviewed)
/// per local day for the last 7 days, oldest first: the last is today.
@override List<int> get weekActions {
  if (_weekActions is EqualUnmodifiableListView) return _weekActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekActions);
}

/// Every question asked: opening ones and follow-ups.
@override final  int questionCount;
@override final  int lessonCount;
@override final  int quizCount;
@override final  int quizCorrectCount;
@override final  int quizQuestionCount;
@override final  int cardCount;
@override final  int masteredCardCount;
@override final  int dueCardCount;
/// Conversations per interest, most first; interests without any are
/// left out.
 final  List<({UserInterest interest, int count})> _conversationsByInterest;
/// Conversations per interest, most first; interests without any are
/// left out.
@override List<({UserInterest interest, int count})> get conversationsByInterest {
  if (_conversationsByInterest is EqualUnmodifiableListView) return _conversationsByInterest;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conversationsByInterest);
}


/// Create a copy of StudyProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudyProgressCopyWith<_StudyProgress> get copyWith => __$StudyProgressCopyWithImpl<_StudyProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudyProgress&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&const DeepCollectionEquality().equals(other._weekActions, _weekActions)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.lessonCount, lessonCount) || other.lessonCount == lessonCount)&&(identical(other.quizCount, quizCount) || other.quizCount == quizCount)&&(identical(other.quizCorrectCount, quizCorrectCount) || other.quizCorrectCount == quizCorrectCount)&&(identical(other.quizQuestionCount, quizQuestionCount) || other.quizQuestionCount == quizQuestionCount)&&(identical(other.cardCount, cardCount) || other.cardCount == cardCount)&&(identical(other.masteredCardCount, masteredCardCount) || other.masteredCardCount == masteredCardCount)&&(identical(other.dueCardCount, dueCardCount) || other.dueCardCount == dueCardCount)&&const DeepCollectionEquality().equals(other._conversationsByInterest, _conversationsByInterest));
}


@override
int get hashCode => Object.hash(runtimeType,streakDays,const DeepCollectionEquality().hash(_weekActions),questionCount,lessonCount,quizCount,quizCorrectCount,quizQuestionCount,cardCount,masteredCardCount,dueCardCount,const DeepCollectionEquality().hash(_conversationsByInterest));

@override
String toString() {
  return 'StudyProgress(streakDays: $streakDays, weekActions: $weekActions, questionCount: $questionCount, lessonCount: $lessonCount, quizCount: $quizCount, quizCorrectCount: $quizCorrectCount, quizQuestionCount: $quizQuestionCount, cardCount: $cardCount, masteredCardCount: $masteredCardCount, dueCardCount: $dueCardCount, conversationsByInterest: $conversationsByInterest)';
}


}

/// @nodoc
abstract mixin class _$StudyProgressCopyWith<$Res> implements $StudyProgressCopyWith<$Res> {
  factory _$StudyProgressCopyWith(_StudyProgress value, $Res Function(_StudyProgress) _then) = __$StudyProgressCopyWithImpl;
@override @useResult
$Res call({
 int streakDays, List<int> weekActions, int questionCount, int lessonCount, int quizCount, int quizCorrectCount, int quizQuestionCount, int cardCount, int masteredCardCount, int dueCardCount, List<({UserInterest interest, int count})> conversationsByInterest
});




}
/// @nodoc
class __$StudyProgressCopyWithImpl<$Res>
    implements _$StudyProgressCopyWith<$Res> {
  __$StudyProgressCopyWithImpl(this._self, this._then);

  final _StudyProgress _self;
  final $Res Function(_StudyProgress) _then;

/// Create a copy of StudyProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? streakDays = null,Object? weekActions = null,Object? questionCount = null,Object? lessonCount = null,Object? quizCount = null,Object? quizCorrectCount = null,Object? quizQuestionCount = null,Object? cardCount = null,Object? masteredCardCount = null,Object? dueCardCount = null,Object? conversationsByInterest = null,}) {
  return _then(_StudyProgress(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,weekActions: null == weekActions ? _self._weekActions : weekActions // ignore: cast_nullable_to_non_nullable
as List<int>,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,lessonCount: null == lessonCount ? _self.lessonCount : lessonCount // ignore: cast_nullable_to_non_nullable
as int,quizCount: null == quizCount ? _self.quizCount : quizCount // ignore: cast_nullable_to_non_nullable
as int,quizCorrectCount: null == quizCorrectCount ? _self.quizCorrectCount : quizCorrectCount // ignore: cast_nullable_to_non_nullable
as int,quizQuestionCount: null == quizQuestionCount ? _self.quizQuestionCount : quizQuestionCount // ignore: cast_nullable_to_non_nullable
as int,cardCount: null == cardCount ? _self.cardCount : cardCount // ignore: cast_nullable_to_non_nullable
as int,masteredCardCount: null == masteredCardCount ? _self.masteredCardCount : masteredCardCount // ignore: cast_nullable_to_non_nullable
as int,dueCardCount: null == dueCardCount ? _self.dueCardCount : dueCardCount // ignore: cast_nullable_to_non_nullable
as int,conversationsByInterest: null == conversationsByInterest ? _self._conversationsByInterest : conversationsByInterest // ignore: cast_nullable_to_non_nullable
as List<({UserInterest interest, int count})>,
  ));
}


}

// dart format on
