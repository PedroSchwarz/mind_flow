import 'package:freezed_annotation/freezed_annotation.dart';

part 'lesson_diagram.freezed.dart';
part 'lesson_diagram.g.dart';

/// How a diagram is laid out.
enum DiagramKind {
  /// Steps top to bottom, branching at decisions.
  flow,

  /// Steps around a ring that comes back to the start.
  cycle,

  /// A whole broken down into parts, top to bottom.
  hierarchy,
}

/// How a node is drawn.
enum DiagramNodeKind { step, decision, terminal }

/// A diagram of an answer's structure, drawn by the app instead of generated
/// as an image: sharp, themed and tappable.
@freezed
abstract class LessonDiagram with _$LessonDiagram {
  // Nodes and edges as maps too, not objects, so it reads back from toJson.
  // Freezed passes it on to the generated class.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory LessonDiagram({
    @JsonKey(unknownEnumValue: DiagramKind.flow) required DiagramKind kind,
    required String title,
    required List<DiagramNode> nodes,
    @Default(<DiagramEdge>[]) List<DiagramEdge> edges,
  }) = _LessonDiagram;

  factory LessonDiagram.fromJson(Map<String, dynamic> json) =>
      _$LessonDiagramFromJson(json);

  const LessonDiagram._();

  /// More would be unreadable at phone width.
  static const int maxNodes = 10;

  /// The diagram with what can't be drawn removed: blank or repeated nodes,
  /// edges to unknown nodes, loops and duplicates. A cycle is always drawn
  /// as a ring in node order. `null` when fewer than two nodes or no edges
  /// are left.
  LessonDiagram? sanitized() {
    final Set<String> ids = {};
    final List<DiagramNode> nodes = [
      for (final DiagramNode node in this.nodes)
        if (node.label.trim().isNotEmpty && ids.add(node.id))
          node.copyWith(label: node.label.trim()),
    ].take(maxNodes).toList();
    final Set<String> kept = {for (final DiagramNode node in nodes) node.id};

    final Set<(String, String)> seen = {};
    final List<DiagramEdge> edges = switch (kind) {
      .cycle => [
        for (final (int index, DiagramNode node) in nodes.indexed)
          DiagramEdge(from: node.id, to: nodes[(index + 1) % nodes.length].id),
      ],
      .flow || .hierarchy => [
        for (final DiagramEdge edge in this.edges)
          if (kept.contains(edge.from) &&
              kept.contains(edge.to) &&
              edge.from != edge.to &&
              seen.add((edge.from, edge.to)))
            edge.copyWith(
              label: switch (edge.label?.trim()) {
                final String label? when label.isNotEmpty => label,
                _ => null,
              },
            ),
      ],
    };

    if (nodes.length < 2 || edges.isEmpty) return null;
    return copyWith(title: title.trim(), nodes: nodes, edges: edges);
  }
}

@freezed
abstract class DiagramNode with _$DiagramNode {
  const factory DiagramNode({
    required String id,
    required String label,
    @JsonKey(unknownEnumValue: DiagramNodeKind.step)
    @Default(DiagramNodeKind.step)
    DiagramNodeKind kind,
  }) = _DiagramNode;

  factory DiagramNode.fromJson(Map<String, dynamic> json) =>
      _$DiagramNodeFromJson(json);
}

@freezed
abstract class DiagramEdge with _$DiagramEdge {
  const factory DiagramEdge({
    required String from,
    required String to,

    /// Short text on the arrow, like "yes" or "no" after a decision.
    String? label,
  }) = _DiagramEdge;

  factory DiagramEdge.fromJson(Map<String, dynamic> json) =>
      _$DiagramEdgeFromJson(json);
}

/// Reads a diagram leniently: one that doesn't parse is dropped instead of
/// failing the study notes around it.
class LessonDiagramConverter
    implements JsonConverter<LessonDiagram?, Map<String, dynamic>?> {
  const LessonDiagramConverter();

  @override
  LessonDiagram? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    try {
      return LessonDiagram.fromJson(json);
    } on Object {
      return null;
    }
  }

  @override
  Map<String, dynamic>? toJson(LessonDiagram? diagram) => diagram?.toJson();
}
