// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learning_path.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LearningPath {

 String get id;/// What the learner asked for, as typed.
 String get goal; String get title; String get summary; UserInterest? get interest; LearningLevel get level; DateTime get createdAt;/// In order; never empty.
 List<PathStep> get steps;/// The language its lessons practice hearing and saying; `null` when
/// the path isn't about speaking a language.
 PracticeLanguage? get practiceLanguage;
/// Create a copy of LearningPath
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LearningPathCopyWith<LearningPath> get copyWith => _$LearningPathCopyWithImpl<LearningPath>(this as LearningPath, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LearningPath&&(identical(other.id, id) || other.id == id)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.steps, steps)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}


@override
int get hashCode => Object.hash(runtimeType,id,goal,title,summary,interest,level,createdAt,const DeepCollectionEquality().hash(steps),practiceLanguage);

@override
String toString() {
  return 'LearningPath(id: $id, goal: $goal, title: $title, summary: $summary, interest: $interest, level: $level, createdAt: $createdAt, steps: $steps, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class $LearningPathCopyWith<$Res>  {
  factory $LearningPathCopyWith(LearningPath value, $Res Function(LearningPath) _then) = _$LearningPathCopyWithImpl;
@useResult
$Res call({
 String id, String goal, String title, String summary, UserInterest? interest, LearningLevel level, DateTime createdAt, List<PathStep> steps, PracticeLanguage? practiceLanguage
});




}
/// @nodoc
class _$LearningPathCopyWithImpl<$Res>
    implements $LearningPathCopyWith<$Res> {
  _$LearningPathCopyWithImpl(this._self, this._then);

  final LearningPath _self;
  final $Res Function(LearningPath) _then;

/// Create a copy of LearningPath
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? goal = null,Object? title = null,Object? summary = null,Object? interest = freezed,Object? level = null,Object? createdAt = null,Object? steps = null,Object? practiceLanguage = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<PathStep>,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,
  ));
}

}


/// Adds pattern-matching-related methods to [LearningPath].
extension LearningPathPatterns on LearningPath {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LearningPath value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LearningPath() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LearningPath value)  $default,){
final _that = this;
switch (_that) {
case _LearningPath():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LearningPath value)?  $default,){
final _that = this;
switch (_that) {
case _LearningPath() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String goal,  String title,  String summary,  UserInterest? interest,  LearningLevel level,  DateTime createdAt,  List<PathStep> steps,  PracticeLanguage? practiceLanguage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LearningPath() when $default != null:
return $default(_that.id,_that.goal,_that.title,_that.summary,_that.interest,_that.level,_that.createdAt,_that.steps,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String goal,  String title,  String summary,  UserInterest? interest,  LearningLevel level,  DateTime createdAt,  List<PathStep> steps,  PracticeLanguage? practiceLanguage)  $default,) {final _that = this;
switch (_that) {
case _LearningPath():
return $default(_that.id,_that.goal,_that.title,_that.summary,_that.interest,_that.level,_that.createdAt,_that.steps,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String goal,  String title,  String summary,  UserInterest? interest,  LearningLevel level,  DateTime createdAt,  List<PathStep> steps,  PracticeLanguage? practiceLanguage)?  $default,) {final _that = this;
switch (_that) {
case _LearningPath() when $default != null:
return $default(_that.id,_that.goal,_that.title,_that.summary,_that.interest,_that.level,_that.createdAt,_that.steps,_that.practiceLanguage);case _:
  return null;

}
}

}

/// @nodoc


class _LearningPath extends LearningPath {
  const _LearningPath({required this.id, required this.goal, required this.title, required this.summary, required this.interest, required this.level, required this.createdAt, required final  List<PathStep> steps, this.practiceLanguage}): _steps = steps,super._();
  

@override final  String id;
/// What the learner asked for, as typed.
@override final  String goal;
@override final  String title;
@override final  String summary;
@override final  UserInterest? interest;
@override final  LearningLevel level;
@override final  DateTime createdAt;
/// In order; never empty.
 final  List<PathStep> _steps;
/// In order; never empty.
@override List<PathStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

/// The language its lessons practice hearing and saying; `null` when
/// the path isn't about speaking a language.
@override final  PracticeLanguage? practiceLanguage;

/// Create a copy of LearningPath
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LearningPathCopyWith<_LearningPath> get copyWith => __$LearningPathCopyWithImpl<_LearningPath>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LearningPath&&(identical(other.id, id) || other.id == id)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.interest, interest) || other.interest == interest)&&(identical(other.level, level) || other.level == level)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._steps, _steps)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}


@override
int get hashCode => Object.hash(runtimeType,id,goal,title,summary,interest,level,createdAt,const DeepCollectionEquality().hash(_steps),practiceLanguage);

@override
String toString() {
  return 'LearningPath(id: $id, goal: $goal, title: $title, summary: $summary, interest: $interest, level: $level, createdAt: $createdAt, steps: $steps, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class _$LearningPathCopyWith<$Res> implements $LearningPathCopyWith<$Res> {
  factory _$LearningPathCopyWith(_LearningPath value, $Res Function(_LearningPath) _then) = __$LearningPathCopyWithImpl;
@override @useResult
$Res call({
 String id, String goal, String title, String summary, UserInterest? interest, LearningLevel level, DateTime createdAt, List<PathStep> steps, PracticeLanguage? practiceLanguage
});




}
/// @nodoc
class __$LearningPathCopyWithImpl<$Res>
    implements _$LearningPathCopyWith<$Res> {
  __$LearningPathCopyWithImpl(this._self, this._then);

  final _LearningPath _self;
  final $Res Function(_LearningPath) _then;

/// Create a copy of LearningPath
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? goal = null,Object? title = null,Object? summary = null,Object? interest = freezed,Object? level = null,Object? createdAt = null,Object? steps = null,Object? practiceLanguage = freezed,}) {
  return _then(_LearningPath(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,interest: freezed == interest ? _self.interest : interest // ignore: cast_nullable_to_non_nullable
as UserInterest?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as LearningLevel,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<PathStep>,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as PracticeLanguage?,
  ));
}


}

/// @nodoc
mixin _$PathStep {

 String get id; String get title;/// What the learner can do after this step, in one sentence.
 String get objective;/// The step's lesson, once started.
 String? get conversationId;/// Best quiz score on the lesson so far, from 0 to 1.
 double? get bestScore; DateTime? get passedAt;
/// Create a copy of PathStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PathStepCopyWith<PathStep> get copyWith => _$PathStepCopyWithImpl<PathStep>(this as PathStep, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PathStep&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.passedAt, passedAt) || other.passedAt == passedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,objective,conversationId,bestScore,passedAt);

@override
String toString() {
  return 'PathStep(id: $id, title: $title, objective: $objective, conversationId: $conversationId, bestScore: $bestScore, passedAt: $passedAt)';
}


}

/// @nodoc
abstract mixin class $PathStepCopyWith<$Res>  {
  factory $PathStepCopyWith(PathStep value, $Res Function(PathStep) _then) = _$PathStepCopyWithImpl;
@useResult
$Res call({
 String id, String title, String objective, String? conversationId, double? bestScore, DateTime? passedAt
});




}
/// @nodoc
class _$PathStepCopyWithImpl<$Res>
    implements $PathStepCopyWith<$Res> {
  _$PathStepCopyWithImpl(this._self, this._then);

  final PathStep _self;
  final $Res Function(PathStep) _then;

/// Create a copy of PathStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? objective = null,Object? conversationId = freezed,Object? bestScore = freezed,Object? passedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String?,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as double?,passedAt: freezed == passedAt ? _self.passedAt : passedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PathStep].
extension PathStepPatterns on PathStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PathStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PathStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PathStep value)  $default,){
final _that = this;
switch (_that) {
case _PathStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PathStep value)?  $default,){
final _that = this;
switch (_that) {
case _PathStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String objective,  String? conversationId,  double? bestScore,  DateTime? passedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PathStep() when $default != null:
return $default(_that.id,_that.title,_that.objective,_that.conversationId,_that.bestScore,_that.passedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String objective,  String? conversationId,  double? bestScore,  DateTime? passedAt)  $default,) {final _that = this;
switch (_that) {
case _PathStep():
return $default(_that.id,_that.title,_that.objective,_that.conversationId,_that.bestScore,_that.passedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String objective,  String? conversationId,  double? bestScore,  DateTime? passedAt)?  $default,) {final _that = this;
switch (_that) {
case _PathStep() when $default != null:
return $default(_that.id,_that.title,_that.objective,_that.conversationId,_that.bestScore,_that.passedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PathStep extends PathStep {
  const _PathStep({required this.id, required this.title, required this.objective, this.conversationId, this.bestScore, this.passedAt}): super._();
  

@override final  String id;
@override final  String title;
/// What the learner can do after this step, in one sentence.
@override final  String objective;
/// The step's lesson, once started.
@override final  String? conversationId;
/// Best quiz score on the lesson so far, from 0 to 1.
@override final  double? bestScore;
@override final  DateTime? passedAt;

/// Create a copy of PathStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PathStepCopyWith<_PathStep> get copyWith => __$PathStepCopyWithImpl<_PathStep>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PathStep&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.objective, objective) || other.objective == objective)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.passedAt, passedAt) || other.passedAt == passedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,objective,conversationId,bestScore,passedAt);

@override
String toString() {
  return 'PathStep(id: $id, title: $title, objective: $objective, conversationId: $conversationId, bestScore: $bestScore, passedAt: $passedAt)';
}


}

/// @nodoc
abstract mixin class _$PathStepCopyWith<$Res> implements $PathStepCopyWith<$Res> {
  factory _$PathStepCopyWith(_PathStep value, $Res Function(_PathStep) _then) = __$PathStepCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String objective, String? conversationId, double? bestScore, DateTime? passedAt
});




}
/// @nodoc
class __$PathStepCopyWithImpl<$Res>
    implements _$PathStepCopyWith<$Res> {
  __$PathStepCopyWithImpl(this._self, this._then);

  final _PathStep _self;
  final $Res Function(_PathStep) _then;

/// Create a copy of PathStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? objective = null,Object? conversationId = freezed,Object? bestScore = freezed,Object? passedAt = freezed,}) {
  return _then(_PathStep(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String?,bestScore: freezed == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as double?,passedAt: freezed == passedAt ? _self.passedAt : passedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
