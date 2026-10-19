// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_diagram.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonDiagram {

@JsonKey(unknownEnumValue: DiagramKind.flow) DiagramKind get kind; String get title; List<DiagramNode> get nodes; List<DiagramEdge> get edges;
/// Create a copy of LessonDiagram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonDiagramCopyWith<LessonDiagram> get copyWith => _$LessonDiagramCopyWithImpl<LessonDiagram>(this as LessonDiagram, _$identity);

  /// Serializes this LessonDiagram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonDiagram&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.nodes, nodes)&&const DeepCollectionEquality().equals(other.edges, edges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,title,const DeepCollectionEquality().hash(nodes),const DeepCollectionEquality().hash(edges));

@override
String toString() {
  return 'LessonDiagram(kind: $kind, title: $title, nodes: $nodes, edges: $edges)';
}


}

/// @nodoc
abstract mixin class $LessonDiagramCopyWith<$Res>  {
  factory $LessonDiagramCopyWith(LessonDiagram value, $Res Function(LessonDiagram) _then) = _$LessonDiagramCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: DiagramKind.flow) DiagramKind kind, String title, List<DiagramNode> nodes, List<DiagramEdge> edges
});




}
/// @nodoc
class _$LessonDiagramCopyWithImpl<$Res>
    implements $LessonDiagramCopyWith<$Res> {
  _$LessonDiagramCopyWithImpl(this._self, this._then);

  final LessonDiagram _self;
  final $Res Function(LessonDiagram) _then;

/// Create a copy of LessonDiagram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? title = null,Object? nodes = null,Object? edges = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiagramKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,nodes: null == nodes ? _self.nodes : nodes // ignore: cast_nullable_to_non_nullable
as List<DiagramNode>,edges: null == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as List<DiagramEdge>,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonDiagram].
extension LessonDiagramPatterns on LessonDiagram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonDiagram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonDiagram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonDiagram value)  $default,){
final _that = this;
switch (_that) {
case _LessonDiagram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonDiagram value)?  $default,){
final _that = this;
switch (_that) {
case _LessonDiagram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: DiagramKind.flow)  DiagramKind kind,  String title,  List<DiagramNode> nodes,  List<DiagramEdge> edges)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonDiagram() when $default != null:
return $default(_that.kind,_that.title,_that.nodes,_that.edges);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: DiagramKind.flow)  DiagramKind kind,  String title,  List<DiagramNode> nodes,  List<DiagramEdge> edges)  $default,) {final _that = this;
switch (_that) {
case _LessonDiagram():
return $default(_that.kind,_that.title,_that.nodes,_that.edges);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: DiagramKind.flow)  DiagramKind kind,  String title,  List<DiagramNode> nodes,  List<DiagramEdge> edges)?  $default,) {final _that = this;
switch (_that) {
case _LessonDiagram() when $default != null:
return $default(_that.kind,_that.title,_that.nodes,_that.edges);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _LessonDiagram extends LessonDiagram {
  const _LessonDiagram({@JsonKey(unknownEnumValue: DiagramKind.flow) required this.kind, required this.title, required final  List<DiagramNode> nodes, final  List<DiagramEdge> edges = const <DiagramEdge>[]}): _nodes = nodes,_edges = edges,super._();
  factory _LessonDiagram.fromJson(Map<String, dynamic> json) => _$LessonDiagramFromJson(json);

@override@JsonKey(unknownEnumValue: DiagramKind.flow) final  DiagramKind kind;
@override final  String title;
 final  List<DiagramNode> _nodes;
@override List<DiagramNode> get nodes {
  if (_nodes is EqualUnmodifiableListView) return _nodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nodes);
}

 final  List<DiagramEdge> _edges;
@override@JsonKey() List<DiagramEdge> get edges {
  if (_edges is EqualUnmodifiableListView) return _edges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_edges);
}


/// Create a copy of LessonDiagram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonDiagramCopyWith<_LessonDiagram> get copyWith => __$LessonDiagramCopyWithImpl<_LessonDiagram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonDiagramToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonDiagram&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._nodes, _nodes)&&const DeepCollectionEquality().equals(other._edges, _edges));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,title,const DeepCollectionEquality().hash(_nodes),const DeepCollectionEquality().hash(_edges));

@override
String toString() {
  return 'LessonDiagram(kind: $kind, title: $title, nodes: $nodes, edges: $edges)';
}


}

/// @nodoc
abstract mixin class _$LessonDiagramCopyWith<$Res> implements $LessonDiagramCopyWith<$Res> {
  factory _$LessonDiagramCopyWith(_LessonDiagram value, $Res Function(_LessonDiagram) _then) = __$LessonDiagramCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: DiagramKind.flow) DiagramKind kind, String title, List<DiagramNode> nodes, List<DiagramEdge> edges
});




}
/// @nodoc
class __$LessonDiagramCopyWithImpl<$Res>
    implements _$LessonDiagramCopyWith<$Res> {
  __$LessonDiagramCopyWithImpl(this._self, this._then);

  final _LessonDiagram _self;
  final $Res Function(_LessonDiagram) _then;

/// Create a copy of LessonDiagram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? title = null,Object? nodes = null,Object? edges = null,}) {
  return _then(_LessonDiagram(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiagramKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,nodes: null == nodes ? _self._nodes : nodes // ignore: cast_nullable_to_non_nullable
as List<DiagramNode>,edges: null == edges ? _self._edges : edges // ignore: cast_nullable_to_non_nullable
as List<DiagramEdge>,
  ));
}


}


/// @nodoc
mixin _$DiagramNode {

 String get id; String get label;@JsonKey(unknownEnumValue: DiagramNodeKind.step) DiagramNodeKind get kind;
/// Create a copy of DiagramNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiagramNodeCopyWith<DiagramNode> get copyWith => _$DiagramNodeCopyWithImpl<DiagramNode>(this as DiagramNode, _$identity);

  /// Serializes this DiagramNode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiagramNode&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,kind);

@override
String toString() {
  return 'DiagramNode(id: $id, label: $label, kind: $kind)';
}


}

/// @nodoc
abstract mixin class $DiagramNodeCopyWith<$Res>  {
  factory $DiagramNodeCopyWith(DiagramNode value, $Res Function(DiagramNode) _then) = _$DiagramNodeCopyWithImpl;
@useResult
$Res call({
 String id, String label,@JsonKey(unknownEnumValue: DiagramNodeKind.step) DiagramNodeKind kind
});




}
/// @nodoc
class _$DiagramNodeCopyWithImpl<$Res>
    implements $DiagramNodeCopyWith<$Res> {
  _$DiagramNodeCopyWithImpl(this._self, this._then);

  final DiagramNode _self;
  final $Res Function(DiagramNode) _then;

/// Create a copy of DiagramNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? kind = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiagramNodeKind,
  ));
}

}


/// Adds pattern-matching-related methods to [DiagramNode].
extension DiagramNodePatterns on DiagramNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiagramNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiagramNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiagramNode value)  $default,){
final _that = this;
switch (_that) {
case _DiagramNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiagramNode value)?  $default,){
final _that = this;
switch (_that) {
case _DiagramNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label, @JsonKey(unknownEnumValue: DiagramNodeKind.step)  DiagramNodeKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiagramNode() when $default != null:
return $default(_that.id,_that.label,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label, @JsonKey(unknownEnumValue: DiagramNodeKind.step)  DiagramNodeKind kind)  $default,) {final _that = this;
switch (_that) {
case _DiagramNode():
return $default(_that.id,_that.label,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label, @JsonKey(unknownEnumValue: DiagramNodeKind.step)  DiagramNodeKind kind)?  $default,) {final _that = this;
switch (_that) {
case _DiagramNode() when $default != null:
return $default(_that.id,_that.label,_that.kind);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiagramNode implements DiagramNode {
  const _DiagramNode({required this.id, required this.label, @JsonKey(unknownEnumValue: DiagramNodeKind.step) this.kind = DiagramNodeKind.step});
  factory _DiagramNode.fromJson(Map<String, dynamic> json) => _$DiagramNodeFromJson(json);

@override final  String id;
@override final  String label;
@override@JsonKey(unknownEnumValue: DiagramNodeKind.step) final  DiagramNodeKind kind;

/// Create a copy of DiagramNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiagramNodeCopyWith<_DiagramNode> get copyWith => __$DiagramNodeCopyWithImpl<_DiagramNode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiagramNodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiagramNode&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.kind, kind) || other.kind == kind));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,kind);

@override
String toString() {
  return 'DiagramNode(id: $id, label: $label, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$DiagramNodeCopyWith<$Res> implements $DiagramNodeCopyWith<$Res> {
  factory _$DiagramNodeCopyWith(_DiagramNode value, $Res Function(_DiagramNode) _then) = __$DiagramNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String label,@JsonKey(unknownEnumValue: DiagramNodeKind.step) DiagramNodeKind kind
});




}
/// @nodoc
class __$DiagramNodeCopyWithImpl<$Res>
    implements _$DiagramNodeCopyWith<$Res> {
  __$DiagramNodeCopyWithImpl(this._self, this._then);

  final _DiagramNode _self;
  final $Res Function(_DiagramNode) _then;

/// Create a copy of DiagramNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? kind = null,}) {
  return _then(_DiagramNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as DiagramNodeKind,
  ));
}


}


/// @nodoc
mixin _$DiagramEdge {

 String get from; String get to;/// Short text on the arrow, like "yes" or "no" after a decision.
 String? get label;
/// Create a copy of DiagramEdge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiagramEdgeCopyWith<DiagramEdge> get copyWith => _$DiagramEdgeCopyWithImpl<DiagramEdge>(this as DiagramEdge, _$identity);

  /// Serializes this DiagramEdge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiagramEdge&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,label);

@override
String toString() {
  return 'DiagramEdge(from: $from, to: $to, label: $label)';
}


}

/// @nodoc
abstract mixin class $DiagramEdgeCopyWith<$Res>  {
  factory $DiagramEdgeCopyWith(DiagramEdge value, $Res Function(DiagramEdge) _then) = _$DiagramEdgeCopyWithImpl;
@useResult
$Res call({
 String from, String to, String? label
});




}
/// @nodoc
class _$DiagramEdgeCopyWithImpl<$Res>
    implements $DiagramEdgeCopyWith<$Res> {
  _$DiagramEdgeCopyWithImpl(this._self, this._then);

  final DiagramEdge _self;
  final $Res Function(DiagramEdge) _then;

/// Create a copy of DiagramEdge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? from = null,Object? to = null,Object? label = freezed,}) {
  return _then(_self.copyWith(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiagramEdge].
extension DiagramEdgePatterns on DiagramEdge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiagramEdge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiagramEdge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiagramEdge value)  $default,){
final _that = this;
switch (_that) {
case _DiagramEdge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiagramEdge value)?  $default,){
final _that = this;
switch (_that) {
case _DiagramEdge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String from,  String to,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiagramEdge() when $default != null:
return $default(_that.from,_that.to,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String from,  String to,  String? label)  $default,) {final _that = this;
switch (_that) {
case _DiagramEdge():
return $default(_that.from,_that.to,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String from,  String to,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _DiagramEdge() when $default != null:
return $default(_that.from,_that.to,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiagramEdge implements DiagramEdge {
  const _DiagramEdge({required this.from, required this.to, this.label});
  factory _DiagramEdge.fromJson(Map<String, dynamic> json) => _$DiagramEdgeFromJson(json);

@override final  String from;
@override final  String to;
/// Short text on the arrow, like "yes" or "no" after a decision.
@override final  String? label;

/// Create a copy of DiagramEdge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiagramEdgeCopyWith<_DiagramEdge> get copyWith => __$DiagramEdgeCopyWithImpl<_DiagramEdge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiagramEdgeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiagramEdge&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,from,to,label);

@override
String toString() {
  return 'DiagramEdge(from: $from, to: $to, label: $label)';
}


}

/// @nodoc
abstract mixin class _$DiagramEdgeCopyWith<$Res> implements $DiagramEdgeCopyWith<$Res> {
  factory _$DiagramEdgeCopyWith(_DiagramEdge value, $Res Function(_DiagramEdge) _then) = __$DiagramEdgeCopyWithImpl;
@override @useResult
$Res call({
 String from, String to, String? label
});




}
/// @nodoc
class __$DiagramEdgeCopyWithImpl<$Res>
    implements _$DiagramEdgeCopyWith<$Res> {
  __$DiagramEdgeCopyWithImpl(this._self, this._then);

  final _DiagramEdge _self;
  final $Res Function(_DiagramEdge) _then;

/// Create a copy of DiagramEdge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,Object? label = freezed,}) {
  return _then(_DiagramEdge(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
