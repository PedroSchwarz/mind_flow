// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_diagram.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LessonDiagram _$LessonDiagramFromJson(Map<String, dynamic> json) =>
    _LessonDiagram(
      kind: $enumDecode(
        _$DiagramKindEnumMap,
        json['kind'],
        unknownValue: DiagramKind.flow,
      ),
      title: json['title'] as String,
      nodes: (json['nodes'] as List<dynamic>)
          .map((e) => DiagramNode.fromJson(e as Map<String, dynamic>))
          .toList(),
      edges:
          (json['edges'] as List<dynamic>?)
              ?.map((e) => DiagramEdge.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DiagramEdge>[],
    );

Map<String, dynamic> _$LessonDiagramToJson(_LessonDiagram instance) =>
    <String, dynamic>{
      'kind': _$DiagramKindEnumMap[instance.kind]!,
      'title': instance.title,
      'nodes': instance.nodes.map((e) => e.toJson()).toList(),
      'edges': instance.edges.map((e) => e.toJson()).toList(),
    };

const _$DiagramKindEnumMap = {
  DiagramKind.flow: 'flow',
  DiagramKind.cycle: 'cycle',
  DiagramKind.hierarchy: 'hierarchy',
};

_DiagramNode _$DiagramNodeFromJson(Map<String, dynamic> json) => _DiagramNode(
  id: json['id'] as String,
  label: json['label'] as String,
  kind:
      $enumDecodeNullable(
        _$DiagramNodeKindEnumMap,
        json['kind'],
        unknownValue: DiagramNodeKind.step,
      ) ??
      DiagramNodeKind.step,
);

Map<String, dynamic> _$DiagramNodeToJson(_DiagramNode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'kind': _$DiagramNodeKindEnumMap[instance.kind]!,
    };

const _$DiagramNodeKindEnumMap = {
  DiagramNodeKind.step: 'step',
  DiagramNodeKind.decision: 'decision',
  DiagramNodeKind.terminal: 'terminal',
};

_DiagramEdge _$DiagramEdgeFromJson(Map<String, dynamic> json) => _DiagramEdge(
  from: json['from'] as String,
  to: json['to'] as String,
  label: json['label'] as String?,
);

Map<String, dynamic> _$DiagramEdgeToJson(_DiagramEdge instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'label': instance.label,
    };
