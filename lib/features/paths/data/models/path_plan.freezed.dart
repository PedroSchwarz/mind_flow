// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'path_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PathPlan {

 String get title; String get summary; List<PlannedStep> get steps;/// A [PracticeLanguage.tag] when the goal is to speak a language.
 String? get practiceLanguage;
/// Create a copy of PathPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PathPlanCopyWith<PathPlan> get copyWith => _$PathPlanCopyWithImpl<PathPlan>(this as PathPlan, _$identity);

  /// Serializes this PathPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PathPlan&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.steps, steps)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,summary,const DeepCollectionEquality().hash(steps),practiceLanguage);

@override
String toString() {
  return 'PathPlan(title: $title, summary: $summary, steps: $steps, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class $PathPlanCopyWith<$Res>  {
  factory $PathPlanCopyWith(PathPlan value, $Res Function(PathPlan) _then) = _$PathPlanCopyWithImpl;
@useResult
$Res call({
 String title, String summary, List<PlannedStep> steps, String? practiceLanguage
});




}
/// @nodoc
class _$PathPlanCopyWithImpl<$Res>
    implements $PathPlanCopyWith<$Res> {
  _$PathPlanCopyWithImpl(this._self, this._then);

  final PathPlan _self;
  final $Res Function(PathPlan) _then;

/// Create a copy of PathPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? summary = null,Object? steps = null,Object? practiceLanguage = freezed,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<PlannedStep>,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PathPlan].
extension PathPlanPatterns on PathPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PathPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PathPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PathPlan value)  $default,){
final _that = this;
switch (_that) {
case _PathPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PathPlan value)?  $default,){
final _that = this;
switch (_that) {
case _PathPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String summary,  List<PlannedStep> steps,  String? practiceLanguage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PathPlan() when $default != null:
return $default(_that.title,_that.summary,_that.steps,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String summary,  List<PlannedStep> steps,  String? practiceLanguage)  $default,) {final _that = this;
switch (_that) {
case _PathPlan():
return $default(_that.title,_that.summary,_that.steps,_that.practiceLanguage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String summary,  List<PlannedStep> steps,  String? practiceLanguage)?  $default,) {final _that = this;
switch (_that) {
case _PathPlan() when $default != null:
return $default(_that.title,_that.summary,_that.steps,_that.practiceLanguage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PathPlan implements PathPlan {
  const _PathPlan({required this.title, required this.summary, required final  List<PlannedStep> steps, this.practiceLanguage}): _steps = steps;
  factory _PathPlan.fromJson(Map<String, dynamic> json) => _$PathPlanFromJson(json);

@override final  String title;
@override final  String summary;
 final  List<PlannedStep> _steps;
@override List<PlannedStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

/// A [PracticeLanguage.tag] when the goal is to speak a language.
@override final  String? practiceLanguage;

/// Create a copy of PathPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PathPlanCopyWith<_PathPlan> get copyWith => __$PathPlanCopyWithImpl<_PathPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PathPlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PathPlan&&(identical(other.title, title) || other.title == title)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._steps, _steps)&&(identical(other.practiceLanguage, practiceLanguage) || other.practiceLanguage == practiceLanguage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,summary,const DeepCollectionEquality().hash(_steps),practiceLanguage);

@override
String toString() {
  return 'PathPlan(title: $title, summary: $summary, steps: $steps, practiceLanguage: $practiceLanguage)';
}


}

/// @nodoc
abstract mixin class _$PathPlanCopyWith<$Res> implements $PathPlanCopyWith<$Res> {
  factory _$PathPlanCopyWith(_PathPlan value, $Res Function(_PathPlan) _then) = __$PathPlanCopyWithImpl;
@override @useResult
$Res call({
 String title, String summary, List<PlannedStep> steps, String? practiceLanguage
});




}
/// @nodoc
class __$PathPlanCopyWithImpl<$Res>
    implements _$PathPlanCopyWith<$Res> {
  __$PathPlanCopyWithImpl(this._self, this._then);

  final _PathPlan _self;
  final $Res Function(_PathPlan) _then;

/// Create a copy of PathPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? summary = null,Object? steps = null,Object? practiceLanguage = freezed,}) {
  return _then(_PathPlan(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<PlannedStep>,practiceLanguage: freezed == practiceLanguage ? _self.practiceLanguage : practiceLanguage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlannedStep {

 String get title; String get objective;
/// Create a copy of PlannedStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlannedStepCopyWith<PlannedStep> get copyWith => _$PlannedStepCopyWithImpl<PlannedStep>(this as PlannedStep, _$identity);

  /// Serializes this PlannedStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlannedStep&&(identical(other.title, title) || other.title == title)&&(identical(other.objective, objective) || other.objective == objective));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,objective);

@override
String toString() {
  return 'PlannedStep(title: $title, objective: $objective)';
}


}

/// @nodoc
abstract mixin class $PlannedStepCopyWith<$Res>  {
  factory $PlannedStepCopyWith(PlannedStep value, $Res Function(PlannedStep) _then) = _$PlannedStepCopyWithImpl;
@useResult
$Res call({
 String title, String objective
});




}
/// @nodoc
class _$PlannedStepCopyWithImpl<$Res>
    implements $PlannedStepCopyWith<$Res> {
  _$PlannedStepCopyWithImpl(this._self, this._then);

  final PlannedStep _self;
  final $Res Function(PlannedStep) _then;

/// Create a copy of PlannedStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? objective = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlannedStep].
extension PlannedStepPatterns on PlannedStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlannedStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlannedStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlannedStep value)  $default,){
final _that = this;
switch (_that) {
case _PlannedStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlannedStep value)?  $default,){
final _that = this;
switch (_that) {
case _PlannedStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String objective)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlannedStep() when $default != null:
return $default(_that.title,_that.objective);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String objective)  $default,) {final _that = this;
switch (_that) {
case _PlannedStep():
return $default(_that.title,_that.objective);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String objective)?  $default,) {final _that = this;
switch (_that) {
case _PlannedStep() when $default != null:
return $default(_that.title,_that.objective);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlannedStep implements PlannedStep {
  const _PlannedStep({required this.title, required this.objective});
  factory _PlannedStep.fromJson(Map<String, dynamic> json) => _$PlannedStepFromJson(json);

@override final  String title;
@override final  String objective;

/// Create a copy of PlannedStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlannedStepCopyWith<_PlannedStep> get copyWith => __$PlannedStepCopyWithImpl<_PlannedStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlannedStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlannedStep&&(identical(other.title, title) || other.title == title)&&(identical(other.objective, objective) || other.objective == objective));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,objective);

@override
String toString() {
  return 'PlannedStep(title: $title, objective: $objective)';
}


}

/// @nodoc
abstract mixin class _$PlannedStepCopyWith<$Res> implements $PlannedStepCopyWith<$Res> {
  factory _$PlannedStepCopyWith(_PlannedStep value, $Res Function(_PlannedStep) _then) = __$PlannedStepCopyWithImpl;
@override @useResult
$Res call({
 String title, String objective
});




}
/// @nodoc
class __$PlannedStepCopyWithImpl<$Res>
    implements _$PlannedStepCopyWith<$Res> {
  __$PlannedStepCopyWithImpl(this._self, this._then);

  final _PlannedStep _self;
  final $Res Function(_PlannedStep) _then;

/// Create a copy of PlannedStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? objective = null,}) {
  return _then(_PlannedStep(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,objective: null == objective ? _self.objective : objective // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
