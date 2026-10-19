// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizState()';
}


}

/// @nodoc
class $QuizStateCopyWith<$Res>  {
$QuizStateCopyWith(QuizState _, $Res Function(QuizState) __);
}


/// Adds pattern-matching-related methods to [QuizState].
extension QuizStatePatterns on QuizState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( QuizLoading value)?  loading,TResult Function( QuizFailure value)?  failure,TResult Function( QuizAnswering value)?  answering,TResult Function( QuizFinished value)?  finished,required TResult orElse(),}){
final _that = this;
switch (_that) {
case QuizLoading() when loading != null:
return loading(_that);case QuizFailure() when failure != null:
return failure(_that);case QuizAnswering() when answering != null:
return answering(_that);case QuizFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( QuizLoading value)  loading,required TResult Function( QuizFailure value)  failure,required TResult Function( QuizAnswering value)  answering,required TResult Function( QuizFinished value)  finished,}){
final _that = this;
switch (_that) {
case QuizLoading():
return loading(_that);case QuizFailure():
return failure(_that);case QuizAnswering():
return answering(_that);case QuizFinished():
return finished(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( QuizLoading value)?  loading,TResult? Function( QuizFailure value)?  failure,TResult? Function( QuizAnswering value)?  answering,TResult? Function( QuizFinished value)?  finished,}){
final _that = this;
switch (_that) {
case QuizLoading() when loading != null:
return loading(_that);case QuizFailure() when failure != null:
return failure(_that);case QuizAnswering() when answering != null:
return answering(_that);case QuizFinished() when finished != null:
return finished(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( QuestionFailure failure)?  failure,TResult Function( Quiz quiz,  List<int> answers,  int? selected)?  answering,TResult Function( Quiz quiz,  List<int> answers,  PathStepOutcome? pathOutcome)?  finished,required TResult orElse(),}) {final _that = this;
switch (_that) {
case QuizLoading() when loading != null:
return loading();case QuizFailure() when failure != null:
return failure(_that.failure);case QuizAnswering() when answering != null:
return answering(_that.quiz,_that.answers,_that.selected);case QuizFinished() when finished != null:
return finished(_that.quiz,_that.answers,_that.pathOutcome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( QuestionFailure failure)  failure,required TResult Function( Quiz quiz,  List<int> answers,  int? selected)  answering,required TResult Function( Quiz quiz,  List<int> answers,  PathStepOutcome? pathOutcome)  finished,}) {final _that = this;
switch (_that) {
case QuizLoading():
return loading();case QuizFailure():
return failure(_that.failure);case QuizAnswering():
return answering(_that.quiz,_that.answers,_that.selected);case QuizFinished():
return finished(_that.quiz,_that.answers,_that.pathOutcome);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( QuestionFailure failure)?  failure,TResult? Function( Quiz quiz,  List<int> answers,  int? selected)?  answering,TResult? Function( Quiz quiz,  List<int> answers,  PathStepOutcome? pathOutcome)?  finished,}) {final _that = this;
switch (_that) {
case QuizLoading() when loading != null:
return loading();case QuizFailure() when failure != null:
return failure(_that.failure);case QuizAnswering() when answering != null:
return answering(_that.quiz,_that.answers,_that.selected);case QuizFinished() when finished != null:
return finished(_that.quiz,_that.answers,_that.pathOutcome);case _:
  return null;

}
}

}

/// @nodoc


class QuizLoading implements QuizState {
  const QuizLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizState.loading()';
}


}




/// @nodoc


class QuizFailure implements QuizState {
  const QuizFailure(this.failure);
  

 final  QuestionFailure failure;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizFailureCopyWith<QuizFailure> get copyWith => _$QuizFailureCopyWithImpl<QuizFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'QuizState.failure(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $QuizFailureCopyWith<$Res> implements $QuizStateCopyWith<$Res> {
  factory $QuizFailureCopyWith(QuizFailure value, $Res Function(QuizFailure) _then) = _$QuizFailureCopyWithImpl;
@useResult
$Res call({
 QuestionFailure failure
});




}
/// @nodoc
class _$QuizFailureCopyWithImpl<$Res>
    implements $QuizFailureCopyWith<$Res> {
  _$QuizFailureCopyWithImpl(this._self, this._then);

  final QuizFailure _self;
  final $Res Function(QuizFailure) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(QuizFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as QuestionFailure,
  ));
}


}

/// @nodoc


class QuizAnswering implements QuizState {
  const QuizAnswering({required this.quiz, required final  List<int> answers, this.selected}): _answers = answers;
  

 final  Quiz quiz;
 final  List<int> _answers;
 List<int> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

 final  int? selected;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizAnsweringCopyWith<QuizAnswering> get copyWith => _$QuizAnsweringCopyWithImpl<QuizAnswering>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizAnswering&&(identical(other.quiz, quiz) || other.quiz == quiz)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.selected, selected) || other.selected == selected));
}


@override
int get hashCode => Object.hash(runtimeType,quiz,const DeepCollectionEquality().hash(_answers),selected);

@override
String toString() {
  return 'QuizState.answering(quiz: $quiz, answers: $answers, selected: $selected)';
}


}

/// @nodoc
abstract mixin class $QuizAnsweringCopyWith<$Res> implements $QuizStateCopyWith<$Res> {
  factory $QuizAnsweringCopyWith(QuizAnswering value, $Res Function(QuizAnswering) _then) = _$QuizAnsweringCopyWithImpl;
@useResult
$Res call({
 Quiz quiz, List<int> answers, int? selected
});


$QuizCopyWith<$Res> get quiz;

}
/// @nodoc
class _$QuizAnsweringCopyWithImpl<$Res>
    implements $QuizAnsweringCopyWith<$Res> {
  _$QuizAnsweringCopyWithImpl(this._self, this._then);

  final QuizAnswering _self;
  final $Res Function(QuizAnswering) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quiz = null,Object? answers = null,Object? selected = freezed,}) {
  return _then(QuizAnswering(
quiz: null == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as Quiz,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<int>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuizCopyWith<$Res> get quiz {
  
  return $QuizCopyWith<$Res>(_self.quiz, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}

/// @nodoc


class QuizFinished implements QuizState {
  const QuizFinished({required this.quiz, required final  List<int> answers, this.pathOutcome}): _answers = answers;
  

 final  Quiz quiz;
 final  List<int> _answers;
 List<int> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}

 final  PathStepOutcome? pathOutcome;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizFinishedCopyWith<QuizFinished> get copyWith => _$QuizFinishedCopyWithImpl<QuizFinished>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizFinished&&(identical(other.quiz, quiz) || other.quiz == quiz)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.pathOutcome, pathOutcome) || other.pathOutcome == pathOutcome));
}


@override
int get hashCode => Object.hash(runtimeType,quiz,const DeepCollectionEquality().hash(_answers),pathOutcome);

@override
String toString() {
  return 'QuizState.finished(quiz: $quiz, answers: $answers, pathOutcome: $pathOutcome)';
}


}

/// @nodoc
abstract mixin class $QuizFinishedCopyWith<$Res> implements $QuizStateCopyWith<$Res> {
  factory $QuizFinishedCopyWith(QuizFinished value, $Res Function(QuizFinished) _then) = _$QuizFinishedCopyWithImpl;
@useResult
$Res call({
 Quiz quiz, List<int> answers, PathStepOutcome? pathOutcome
});


$QuizCopyWith<$Res> get quiz;

}
/// @nodoc
class _$QuizFinishedCopyWithImpl<$Res>
    implements $QuizFinishedCopyWith<$Res> {
  _$QuizFinishedCopyWithImpl(this._self, this._then);

  final QuizFinished _self;
  final $Res Function(QuizFinished) _then;

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quiz = null,Object? answers = null,Object? pathOutcome = freezed,}) {
  return _then(QuizFinished(
quiz: null == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as Quiz,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<int>,pathOutcome: freezed == pathOutcome ? _self.pathOutcome : pathOutcome // ignore: cast_nullable_to_non_nullable
as PathStepOutcome?,
  ));
}

/// Create a copy of QuizState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuizCopyWith<$Res> get quiz {
  
  return $QuizCopyWith<$Res>(_self.quiz, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}

// dart format on
