// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'topic_editor_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TopicEditorState {

 String get name; TopicColor get color; TopicIcon get icon;/// The topic being changed; `null` while making a new one.
 CustomTopic? get editing; bool get isSaving; TopicEditorError? get error; TopicEditorOutcome? get outcome;/// The topic as saved: the new one, or the changed one.
 CustomTopic? get saved;
/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopicEditorStateCopyWith<TopicEditorState> get copyWith => _$TopicEditorStateCopyWithImpl<TopicEditorState>(this as TopicEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopicEditorState&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.editing, editing) || other.editing == editing)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.error, error) || other.error == error)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,name,color,icon,editing,isSaving,error,outcome,saved);

@override
String toString() {
  return 'TopicEditorState(name: $name, color: $color, icon: $icon, editing: $editing, isSaving: $isSaving, error: $error, outcome: $outcome, saved: $saved)';
}


}

/// @nodoc
abstract mixin class $TopicEditorStateCopyWith<$Res>  {
  factory $TopicEditorStateCopyWith(TopicEditorState value, $Res Function(TopicEditorState) _then) = _$TopicEditorStateCopyWithImpl;
@useResult
$Res call({
 String name, TopicColor color, TopicIcon icon, CustomTopic? editing, bool isSaving, TopicEditorError? error, TopicEditorOutcome? outcome, CustomTopic? saved
});


$CustomTopicCopyWith<$Res>? get editing;$CustomTopicCopyWith<$Res>? get saved;

}
/// @nodoc
class _$TopicEditorStateCopyWithImpl<$Res>
    implements $TopicEditorStateCopyWith<$Res> {
  _$TopicEditorStateCopyWithImpl(this._self, this._then);

  final TopicEditorState _self;
  final $Res Function(TopicEditorState) _then;

/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? color = null,Object? icon = null,Object? editing = freezed,Object? isSaving = null,Object? error = freezed,Object? outcome = freezed,Object? saved = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as TopicColor,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as TopicIcon,editing: freezed == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as CustomTopic?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as TopicEditorError?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TopicEditorOutcome?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as CustomTopic?,
  ));
}
/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomTopicCopyWith<$Res>? get editing {
    if (_self.editing == null) {
    return null;
  }

  return $CustomTopicCopyWith<$Res>(_self.editing!, (value) {
    return _then(_self.copyWith(editing: value));
  });
}/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomTopicCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $CustomTopicCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}


/// Adds pattern-matching-related methods to [TopicEditorState].
extension TopicEditorStatePatterns on TopicEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopicEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopicEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopicEditorState value)  $default,){
final _that = this;
switch (_that) {
case _TopicEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopicEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _TopicEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  TopicColor color,  TopicIcon icon,  CustomTopic? editing,  bool isSaving,  TopicEditorError? error,  TopicEditorOutcome? outcome,  CustomTopic? saved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopicEditorState() when $default != null:
return $default(_that.name,_that.color,_that.icon,_that.editing,_that.isSaving,_that.error,_that.outcome,_that.saved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  TopicColor color,  TopicIcon icon,  CustomTopic? editing,  bool isSaving,  TopicEditorError? error,  TopicEditorOutcome? outcome,  CustomTopic? saved)  $default,) {final _that = this;
switch (_that) {
case _TopicEditorState():
return $default(_that.name,_that.color,_that.icon,_that.editing,_that.isSaving,_that.error,_that.outcome,_that.saved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  TopicColor color,  TopicIcon icon,  CustomTopic? editing,  bool isSaving,  TopicEditorError? error,  TopicEditorOutcome? outcome,  CustomTopic? saved)?  $default,) {final _that = this;
switch (_that) {
case _TopicEditorState() when $default != null:
return $default(_that.name,_that.color,_that.icon,_that.editing,_that.isSaving,_that.error,_that.outcome,_that.saved);case _:
  return null;

}
}

}

/// @nodoc


class _TopicEditorState extends TopicEditorState {
  const _TopicEditorState({required this.name, required this.color, required this.icon, this.editing, this.isSaving = false, this.error, this.outcome, this.saved}): super._();
  

@override final  String name;
@override final  TopicColor color;
@override final  TopicIcon icon;
/// The topic being changed; `null` while making a new one.
@override final  CustomTopic? editing;
@override@JsonKey() final  bool isSaving;
@override final  TopicEditorError? error;
@override final  TopicEditorOutcome? outcome;
/// The topic as saved: the new one, or the changed one.
@override final  CustomTopic? saved;

/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopicEditorStateCopyWith<_TopicEditorState> get copyWith => __$TopicEditorStateCopyWithImpl<_TopicEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopicEditorState&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.editing, editing) || other.editing == editing)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.error, error) || other.error == error)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.saved, saved) || other.saved == saved));
}


@override
int get hashCode => Object.hash(runtimeType,name,color,icon,editing,isSaving,error,outcome,saved);

@override
String toString() {
  return 'TopicEditorState(name: $name, color: $color, icon: $icon, editing: $editing, isSaving: $isSaving, error: $error, outcome: $outcome, saved: $saved)';
}


}

/// @nodoc
abstract mixin class _$TopicEditorStateCopyWith<$Res> implements $TopicEditorStateCopyWith<$Res> {
  factory _$TopicEditorStateCopyWith(_TopicEditorState value, $Res Function(_TopicEditorState) _then) = __$TopicEditorStateCopyWithImpl;
@override @useResult
$Res call({
 String name, TopicColor color, TopicIcon icon, CustomTopic? editing, bool isSaving, TopicEditorError? error, TopicEditorOutcome? outcome, CustomTopic? saved
});


@override $CustomTopicCopyWith<$Res>? get editing;@override $CustomTopicCopyWith<$Res>? get saved;

}
/// @nodoc
class __$TopicEditorStateCopyWithImpl<$Res>
    implements _$TopicEditorStateCopyWith<$Res> {
  __$TopicEditorStateCopyWithImpl(this._self, this._then);

  final _TopicEditorState _self;
  final $Res Function(_TopicEditorState) _then;

/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? color = null,Object? icon = null,Object? editing = freezed,Object? isSaving = null,Object? error = freezed,Object? outcome = freezed,Object? saved = freezed,}) {
  return _then(_TopicEditorState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as TopicColor,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as TopicIcon,editing: freezed == editing ? _self.editing : editing // ignore: cast_nullable_to_non_nullable
as CustomTopic?,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as TopicEditorError?,outcome: freezed == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TopicEditorOutcome?,saved: freezed == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as CustomTopic?,
  ));
}

/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomTopicCopyWith<$Res>? get editing {
    if (_self.editing == null) {
    return null;
  }

  return $CustomTopicCopyWith<$Res>(_self.editing!, (value) {
    return _then(_self.copyWith(editing: value));
  });
}/// Create a copy of TopicEditorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomTopicCopyWith<$Res>? get saved {
    if (_self.saved == null) {
    return null;
  }

  return $CustomTopicCopyWith<$Res>(_self.saved!, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}

// dart format on
