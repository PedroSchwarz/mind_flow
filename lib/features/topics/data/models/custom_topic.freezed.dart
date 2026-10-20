// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'custom_topic.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomTopic {

 String get id;/// As the learner typed it; shown untranslated.
 String get name; TopicColor get color; TopicIcon get icon; DateTime get createdAt;/// Questions to start with on Home, written for it when it's made.
/// Empty until then, or when they couldn't be written.
 List<String> get starters;
/// Create a copy of CustomTopic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomTopicCopyWith<CustomTopic> get copyWith => _$CustomTopicCopyWithImpl<CustomTopic>(this as CustomTopic, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomTopic&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.starters, starters));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,color,icon,createdAt,const DeepCollectionEquality().hash(starters));

@override
String toString() {
  return 'CustomTopic(id: $id, name: $name, color: $color, icon: $icon, createdAt: $createdAt, starters: $starters)';
}


}

/// @nodoc
abstract mixin class $CustomTopicCopyWith<$Res>  {
  factory $CustomTopicCopyWith(CustomTopic value, $Res Function(CustomTopic) _then) = _$CustomTopicCopyWithImpl;
@useResult
$Res call({
 String id, String name, TopicColor color, TopicIcon icon, DateTime createdAt, List<String> starters
});




}
/// @nodoc
class _$CustomTopicCopyWithImpl<$Res>
    implements $CustomTopicCopyWith<$Res> {
  _$CustomTopicCopyWithImpl(this._self, this._then);

  final CustomTopic _self;
  final $Res Function(CustomTopic) _then;

/// Create a copy of CustomTopic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = null,Object? icon = null,Object? createdAt = null,Object? starters = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as TopicColor,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as TopicIcon,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,starters: null == starters ? _self.starters : starters // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomTopic].
extension CustomTopicPatterns on CustomTopic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomTopic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomTopic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomTopic value)  $default,){
final _that = this;
switch (_that) {
case _CustomTopic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomTopic value)?  $default,){
final _that = this;
switch (_that) {
case _CustomTopic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  TopicColor color,  TopicIcon icon,  DateTime createdAt,  List<String> starters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomTopic() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt,_that.starters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  TopicColor color,  TopicIcon icon,  DateTime createdAt,  List<String> starters)  $default,) {final _that = this;
switch (_that) {
case _CustomTopic():
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt,_that.starters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  TopicColor color,  TopicIcon icon,  DateTime createdAt,  List<String> starters)?  $default,) {final _that = this;
switch (_that) {
case _CustomTopic() when $default != null:
return $default(_that.id,_that.name,_that.color,_that.icon,_that.createdAt,_that.starters);case _:
  return null;

}
}

}

/// @nodoc


class _CustomTopic extends CustomTopic {
  const _CustomTopic({required this.id, required this.name, required this.color, required this.icon, required this.createdAt, final  List<String> starters = const <String>[]}): _starters = starters,super._();
  

@override final  String id;
/// As the learner typed it; shown untranslated.
@override final  String name;
@override final  TopicColor color;
@override final  TopicIcon icon;
@override final  DateTime createdAt;
/// Questions to start with on Home, written for it when it's made.
/// Empty until then, or when they couldn't be written.
 final  List<String> _starters;
/// Questions to start with on Home, written for it when it's made.
/// Empty until then, or when they couldn't be written.
@override@JsonKey() List<String> get starters {
  if (_starters is EqualUnmodifiableListView) return _starters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_starters);
}


/// Create a copy of CustomTopic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomTopicCopyWith<_CustomTopic> get copyWith => __$CustomTopicCopyWithImpl<_CustomTopic>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomTopic&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._starters, _starters));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,color,icon,createdAt,const DeepCollectionEquality().hash(_starters));

@override
String toString() {
  return 'CustomTopic(id: $id, name: $name, color: $color, icon: $icon, createdAt: $createdAt, starters: $starters)';
}


}

/// @nodoc
abstract mixin class _$CustomTopicCopyWith<$Res> implements $CustomTopicCopyWith<$Res> {
  factory _$CustomTopicCopyWith(_CustomTopic value, $Res Function(_CustomTopic) _then) = __$CustomTopicCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, TopicColor color, TopicIcon icon, DateTime createdAt, List<String> starters
});




}
/// @nodoc
class __$CustomTopicCopyWithImpl<$Res>
    implements _$CustomTopicCopyWith<$Res> {
  __$CustomTopicCopyWithImpl(this._self, this._then);

  final _CustomTopic _self;
  final $Res Function(_CustomTopic) _then;

/// Create a copy of CustomTopic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = null,Object? icon = null,Object? createdAt = null,Object? starters = null,}) {
  return _then(_CustomTopic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as TopicColor,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as TopicIcon,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,starters: null == starters ? _self._starters : starters // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
