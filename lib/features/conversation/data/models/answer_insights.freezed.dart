// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'answer_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AnswerInsights {

 List<String> get takeaways; List<String> get followUps;/// `null` when the answer has no process, cycle or breakdown to draw.
@LessonDiagramConverter() LessonDiagram? get diagram;
/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerInsightsCopyWith<AnswerInsights> get copyWith => _$AnswerInsightsCopyWithImpl<AnswerInsights>(this as AnswerInsights, _$identity);

  /// Serializes this AnswerInsights to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerInsights&&const DeepCollectionEquality().equals(other.takeaways, takeaways)&&const DeepCollectionEquality().equals(other.followUps, followUps)&&(identical(other.diagram, diagram) || other.diagram == diagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(takeaways),const DeepCollectionEquality().hash(followUps),diagram);

@override
String toString() {
  return 'AnswerInsights(takeaways: $takeaways, followUps: $followUps, diagram: $diagram)';
}


}

/// @nodoc
abstract mixin class $AnswerInsightsCopyWith<$Res>  {
  factory $AnswerInsightsCopyWith(AnswerInsights value, $Res Function(AnswerInsights) _then) = _$AnswerInsightsCopyWithImpl;
@useResult
$Res call({
 List<String> takeaways, List<String> followUps,@LessonDiagramConverter() LessonDiagram? diagram
});


$LessonDiagramCopyWith<$Res>? get diagram;

}
/// @nodoc
class _$AnswerInsightsCopyWithImpl<$Res>
    implements $AnswerInsightsCopyWith<$Res> {
  _$AnswerInsightsCopyWithImpl(this._self, this._then);

  final AnswerInsights _self;
  final $Res Function(AnswerInsights) _then;

/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? takeaways = null,Object? followUps = null,Object? diagram = freezed,}) {
  return _then(_self.copyWith(
takeaways: null == takeaways ? _self.takeaways : takeaways // ignore: cast_nullable_to_non_nullable
as List<String>,followUps: null == followUps ? _self.followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,diagram: freezed == diagram ? _self.diagram : diagram // ignore: cast_nullable_to_non_nullable
as LessonDiagram?,
  ));
}
/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonDiagramCopyWith<$Res>? get diagram {
    if (_self.diagram == null) {
    return null;
  }

  return $LessonDiagramCopyWith<$Res>(_self.diagram!, (value) {
    return _then(_self.copyWith(diagram: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnswerInsights].
extension AnswerInsightsPatterns on AnswerInsights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnswerInsights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnswerInsights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnswerInsights value)  $default,){
final _that = this;
switch (_that) {
case _AnswerInsights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnswerInsights value)?  $default,){
final _that = this;
switch (_that) {
case _AnswerInsights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> takeaways,  List<String> followUps, @LessonDiagramConverter()  LessonDiagram? diagram)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnswerInsights() when $default != null:
return $default(_that.takeaways,_that.followUps,_that.diagram);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> takeaways,  List<String> followUps, @LessonDiagramConverter()  LessonDiagram? diagram)  $default,) {final _that = this;
switch (_that) {
case _AnswerInsights():
return $default(_that.takeaways,_that.followUps,_that.diagram);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> takeaways,  List<String> followUps, @LessonDiagramConverter()  LessonDiagram? diagram)?  $default,) {final _that = this;
switch (_that) {
case _AnswerInsights() when $default != null:
return $default(_that.takeaways,_that.followUps,_that.diagram);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnswerInsights implements AnswerInsights {
  const _AnswerInsights({required final  List<String> takeaways, required final  List<String> followUps, @LessonDiagramConverter() this.diagram}): _takeaways = takeaways,_followUps = followUps;
  factory _AnswerInsights.fromJson(Map<String, dynamic> json) => _$AnswerInsightsFromJson(json);

 final  List<String> _takeaways;
@override List<String> get takeaways {
  if (_takeaways is EqualUnmodifiableListView) return _takeaways;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_takeaways);
}

 final  List<String> _followUps;
@override List<String> get followUps {
  if (_followUps is EqualUnmodifiableListView) return _followUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_followUps);
}

/// `null` when the answer has no process, cycle or breakdown to draw.
@override@LessonDiagramConverter() final  LessonDiagram? diagram;

/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerInsightsCopyWith<_AnswerInsights> get copyWith => __$AnswerInsightsCopyWithImpl<_AnswerInsights>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerInsightsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerInsights&&const DeepCollectionEquality().equals(other._takeaways, _takeaways)&&const DeepCollectionEquality().equals(other._followUps, _followUps)&&(identical(other.diagram, diagram) || other.diagram == diagram));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_takeaways),const DeepCollectionEquality().hash(_followUps),diagram);

@override
String toString() {
  return 'AnswerInsights(takeaways: $takeaways, followUps: $followUps, diagram: $diagram)';
}


}

/// @nodoc
abstract mixin class _$AnswerInsightsCopyWith<$Res> implements $AnswerInsightsCopyWith<$Res> {
  factory _$AnswerInsightsCopyWith(_AnswerInsights value, $Res Function(_AnswerInsights) _then) = __$AnswerInsightsCopyWithImpl;
@override @useResult
$Res call({
 List<String> takeaways, List<String> followUps,@LessonDiagramConverter() LessonDiagram? diagram
});


@override $LessonDiagramCopyWith<$Res>? get diagram;

}
/// @nodoc
class __$AnswerInsightsCopyWithImpl<$Res>
    implements _$AnswerInsightsCopyWith<$Res> {
  __$AnswerInsightsCopyWithImpl(this._self, this._then);

  final _AnswerInsights _self;
  final $Res Function(_AnswerInsights) _then;

/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? takeaways = null,Object? followUps = null,Object? diagram = freezed,}) {
  return _then(_AnswerInsights(
takeaways: null == takeaways ? _self._takeaways : takeaways // ignore: cast_nullable_to_non_nullable
as List<String>,followUps: null == followUps ? _self._followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,diagram: freezed == diagram ? _self.diagram : diagram // ignore: cast_nullable_to_non_nullable
as LessonDiagram?,
  ));
}

/// Create a copy of AnswerInsights
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonDiagramCopyWith<$Res>? get diagram {
    if (_self.diagram == null) {
    return null;
  }

  return $LessonDiagramCopyWith<$Res>(_self.diagram!, (value) {
    return _then(_self.copyWith(diagram: value));
  });
}
}

// dart format on
