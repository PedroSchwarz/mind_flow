import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:mindflow/features/conversation/domain/diagram/diagram_layers.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Draws a [LessonDiagram] at the available width: flows and hierarchies top
/// to bottom, cycles as a ring. With [onNodeTap], every node is a button.
class LessonDiagramView extends StatelessWidget {
  const LessonDiagramView({required this.diagram, this.onNodeTap, super.key});

  final LessonDiagram diagram;
  final ValueChanged<DiagramNode>? onNodeTap;

  @override
  Widget build(BuildContext context) {
    final List<DiagramNode> nodes = diagram.nodes;
    final Map<String, int> indexOf = {
      for (final (int index, DiagramNode node) in nodes.indexed) node.id: index,
    };
    final List<(int, int)> links = [
      for (final DiagramEdge edge in diagram.edges)
        (indexOf[edge.from]!, indexOf[edge.to]!),
    ];
    final DiagramLayers? layers = diagram.kind == .cycle
        ? null
        : layerDiagram(nodes.length, links);
    final TextStyle? labelStyle = context.textTheme.labelSmall;

    return _DiagramCanvas(
      layers: layers?.layers,
      edges: [
        for (final (int index, DiagramEdge edge) in diagram.edges.indexed)
          (
            from: links[index].$1,
            to: links[index].$2,
            label: edge.label,
            isBack: layers?.backEdges.contains(links[index]) ?? false,
          ),
      ],
      lineColor: context.colors.borderStrong,
      labelStyle: labelStyle?.copyWith(color: context.colors.textSecondary),
      labelBackground: context.colors.backgroundCard,
      textDirection: Directionality.of(context),
      children: [
        for (final (int index, DiagramNode node) in nodes.indexed)
          _NodeTile(
            node: node,
            // Read in order by a screen reader, with where each step leads.
            targets: [
              for (final (int from, int to) in links)
                if (from == index) nodes[to].label,
            ],
            onTap: onNodeTap == null ? null : () => onNodeTap!(node),
          ),
      ],
    );
  }
}

class _NodeTile extends StatelessWidget {
  const _NodeTile({required this.node, required this.targets, this.onTap});

  final DiagramNode node;
  final List<String> targets;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final (Color fill, Color text, ShapeBorder shape) = switch (node.kind) {
      .step => (
        colors.backgroundMuted,
        colors.textPrimary,
        RoundedRectangleBorder(
          borderRadius: const .all(.circular(AppSpacing.md)),
          side: BorderSide(color: colors.borderDefault),
        ),
      ),
      // A question that branches stands out with the brand color.
      .decision => (
        colors.backgroundCard,
        colors.textBrand,
        RoundedRectangleBorder(
          borderRadius: const .all(.circular(AppSpacing.md)),
          side: BorderSide(color: colors.textBrand, width: 1.5),
        ),
      ),
      .terminal => (
        colors.interactiveSecondary,
        colors.onInteractiveSecondary,
        const StadiumBorder(),
      ),
    };

    return Semantics(
      button: onTap != null,
      label: node.label,
      hint: targets.isEmpty
          ? null
          : context.l10n.diagramLeadsTo(targets.join(', ')),
      child: Material(
        color: fill,
        shape: shape,
        clipBehavior: .antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            // The label is read once, from the Semantics above.
            child: ExcludeSemantics(
              child: Text(
                node.label,
                textAlign: .center,
                maxLines: 3,
                overflow: .ellipsis,
                style: context.textTheme.labelMedium?.copyWith(color: text),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// An arrow between two children by index. A back edge closes a loop and
/// is drawn going up.
typedef _Edge = ({int from, int to, String? label, bool isBack});

/// Lays out the node widgets in [layers] (or a ring when `null`) and paints
/// the [edges] between them.
class _DiagramCanvas extends MultiChildRenderObjectWidget {
  const _DiagramCanvas({
    required this.layers,
    required this.edges,
    required this.lineColor,
    required this.labelStyle,
    required this.labelBackground,
    required this.textDirection,
    required super.children,
  });

  final List<List<int>>? layers;
  final List<_Edge> edges;
  final Color lineColor;
  final TextStyle? labelStyle;
  final Color labelBackground;
  final TextDirection textDirection;

  @override
  _RenderDiagram createRenderObject(BuildContext context) => _RenderDiagram(
    layers: layers,
    edges: edges,
    lineColor: lineColor,
    labelStyle: labelStyle,
    labelBackground: labelBackground,
    textDirection: textDirection,
  );

  @override
  void updateRenderObject(BuildContext context, _RenderDiagram renderObject) {
    renderObject
      ..layers = layers
      ..edges = edges
      ..lineColor = lineColor
      ..labelStyle = labelStyle
      ..labelBackground = labelBackground
      ..textDirection = textDirection;
  }
}

class _DiagramParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderDiagram extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _DiagramParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _DiagramParentData> {
  _RenderDiagram({
    required List<List<int>>? layers,
    required List<_Edge> edges,
    required Color lineColor,
    required TextStyle? labelStyle,
    required Color labelBackground,
    required TextDirection textDirection,
  }) : _layers = layers,
       _edges = edges,
       _lineColor = lineColor,
       _labelStyle = labelStyle,
       _labelBackground = labelBackground,
       _textDirection = textDirection;

  static const double _maxNodeWidth = 150;
  static const double _gap = AppSpacing.lg;

  /// Room between rows for the arrows and their labels.
  static const double _rowGap = 40;

  /// Room at the sides for arrows that go around rows.
  static const double _gutter = AppSpacing.xxl;
  static const double _arrowSize = 6;

  List<List<int>>? get layers => _layers;
  List<List<int>>? _layers;
  set layers(List<List<int>>? value) {
    if (value == _layers) return;
    _layers = value;
    markNeedsLayout();
  }

  List<_Edge> get edges => _edges;
  List<_Edge> _edges;
  set edges(List<_Edge> value) {
    if (value == _edges) return;
    _edges = value;
    markNeedsLayout();
  }

  Color get lineColor => _lineColor;
  Color _lineColor;
  set lineColor(Color value) {
    if (value == _lineColor) return;
    _lineColor = value;
    markNeedsPaint();
  }

  TextStyle? get labelStyle => _labelStyle;
  TextStyle? _labelStyle;
  set labelStyle(TextStyle? value) {
    if (value == _labelStyle) return;
    _labelStyle = value;
    markNeedsPaint();
  }

  Color get labelBackground => _labelBackground;
  Color _labelBackground;
  set labelBackground(Color value) {
    if (value == _labelBackground) return;
    _labelBackground = value;
    markNeedsPaint();
  }

  TextDirection get textDirection => _textDirection;
  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsPaint();
  }

  /// Each child's box after layout, by index.
  List<Rect> _rects = const [];

  /// The row of each child; empty for a ring.
  List<int> _rowOf = const [];

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _DiagramParentData) {
      child.parentData = _DiagramParentData();
    }
  }

  @override
  void performLayout() {
    final List<RenderBox> children = getChildrenAsList();
    final double width = constraints.hasBoundedWidth
        ? constraints.maxWidth
        : _maxNodeWidth * 3;
    final double height = switch (_layers) {
      final List<List<int>> layers => _layoutRows(children, layers, width),
      null => _layoutRing(children, width),
    };
    size = constraints.constrain(Size(width, height));
  }

  double _layoutRows(
    List<RenderBox> children,
    List<List<int>> layers,
    double width,
  ) {
    // Arrows that skip a row or go back up run along the sides.
    final bool hasSideEdges = _edges.any(_runsAlongside);
    final double usable = hasSideEdges ? width - 2 * _gutter : width;
    final int widest = layers.fold(1, (max, row) => math.max(max, row.length));
    final double nodeWidth = math.min(
      _maxNodeWidth,
      (usable - (widest - 1) * _gap) / widest,
    );

    _rects = List.filled(children.length, Rect.zero);
    _rowOf = List.filled(children.length, 0);
    var y = 0.0;
    for (final (int row, List<int> nodes) in layers.indexed) {
      var rowHeight = 0.0;
      for (final node in nodes) {
        children[node].layout(
          BoxConstraints.tightFor(width: nodeWidth),
          parentUsesSize: true,
        );
        rowHeight = math.max(rowHeight, children[node].size.height);
      }
      final double rowWidth =
          nodes.length * nodeWidth + (nodes.length - 1) * _gap;
      double x = (width - rowWidth) / 2;
      for (final node in nodes) {
        final Size size = children[node].size;
        final offset = Offset(x, y + (rowHeight - size.height) / 2);
        (children[node].parentData! as _DiagramParentData).offset = offset;
        _rects[node] = offset & size;
        _rowOf[node] = row;
        x += nodeWidth + _gap;
      }
      y += rowHeight + _rowGap;
    }
    return y - _rowGap;
  }

  double _layoutRing(List<RenderBox> children, double width) {
    final int count = children.length;
    final double nodeWidth = math.min(_maxNodeWidth - 20, width * 0.36);
    var nodeHeight = 0.0;
    for (final child in children) {
      child.layout(
        BoxConstraints.tightFor(width: nodeWidth),
        parentUsesSize: true,
      );
      nodeHeight = math.max(nodeHeight, child.size.height);
    }

    final double radiusX = (width - nodeWidth) / 2;
    // Neighbors at the top overlap side by side when the ring is crowded:
    // stretch it vertically until they clear each other.
    final double step = 2 * math.pi / count;
    final bool crowded = radiusX * math.sin(step) < nodeWidth + _gap;
    final double radiusY = crowded && count > 2
        ? math.max(radiusX, (nodeHeight + _gap) / (1 - math.cos(step)))
        : math.max(radiusX, (nodeHeight + _gap) / 2);
    final center = Offset(width / 2, radiusY + nodeHeight / 2);

    _rowOf = const [];
    _rects = [
      for (final (int index, RenderBox child) in children.indexed)
        Rect.fromCenter(
          center:
              center +
              Offset(
                radiusX * math.cos(-math.pi / 2 + step * index),
                radiusY * math.sin(-math.pi / 2 + step * index),
              ),
          width: child.size.width,
          height: child.size.height,
        ),
    ];
    for (final (int index, RenderBox child) in children.indexed) {
      (child.parentData! as _DiagramParentData).offset = _rects[index].topLeft;
    }
    return 2 * radiusY + nodeHeight;
  }

  bool _runsAlongside(_Edge edge) =>
      edge.isBack ||
      (_rowOf.isNotEmpty && (_rowOf[edge.to] - _rowOf[edge.from]).abs() > 1);

  @override
  void paint(PaintingContext context, Offset offset) {
    final Canvas canvas = context.canvas;
    final line = Paint()
      ..color = _lineColor
      ..strokeWidth = 1.5
      ..style = .stroke;
    final head = Paint()..color = _lineColor;
    final List<(Offset, String)> labels = [];

    for (final _Edge edge in _edges) {
      final (Path path, Offset tip, Offset direction, Offset middle) =
          _layers == null ? _ringArrow(edge) : _rowArrow(edge);
      canvas
        ..drawPath(path.shift(offset), line)
        ..drawPath(_arrowHead(tip + offset, direction), head);
      if (edge.label case final String label?) {
        labels.add((middle + offset, label));
      }
    }
    // Over the lines, under the nodes.
    for (final (Offset at, String label) in labels) {
      _paintLabel(canvas, at, label);
    }

    defaultPaint(context, offset);
  }

  /// Down from the source's bottom to the target's top; around the left
  /// side when skipping rows, around the right when going back up.
  (Path, Offset, Offset, Offset) _rowArrow(_Edge edge) {
    final Rect from = _rects[edge.from];
    final Rect to = _rects[edge.to];

    if (_runsAlongside(edge)) {
      final bool right = edge.isBack;
      final Offset start = right ? from.centerRight : from.centerLeft;
      final Offset end = right ? to.centerRight : to.centerLeft;
      final double side = right
          ? math.min(size.width - _arrowSize, _sideOf(edge, right: true))
          : math.max(_arrowSize, _sideOf(edge, right: false));
      final c1 = Offset(side, start.dy);
      final c2 = Offset(side, end.dy);
      return (
        Path()
          ..moveTo(start.dx, start.dy)
          ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy),
        end,
        end - c2,
        _cubicPoint(start, c1, c2, end, 0.5),
      );
    }

    final start = Offset(_spread(edge, outgoing: true), from.bottom);
    final end = Offset(_spread(edge, outgoing: false), to.top);
    final double bend = (end.dy - start.dy) / 2;
    final Offset c1 = start + Offset(0, bend);
    final Offset c2 = end - Offset(0, bend);
    return (
      Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, end.dx, end.dy),
      end,
      end - c2,
      _cubicPoint(start, c1, c2, end, 0.5),
    );
  }

  /// Beyond every node between the two ends, so the arrow doesn't cross
  /// them.
  double _sideOf(_Edge edge, {required bool right}) {
    final int top = math.min(_rowOf[edge.from], _rowOf[edge.to]);
    final int bottom = math.max(_rowOf[edge.from], _rowOf[edge.to]);
    final Iterable<Rect> between = [
      for (final (int index, Rect rect) in _rects.indexed)
        if (_rowOf[index] >= top && _rowOf[index] <= bottom) rect,
    ];
    return right
        ? between.map((rect) => rect.right).reduce(math.max) + _gutter * 0.8
        : between.map((rect) => rect.left).reduce(math.min) - _gutter * 0.8;
  }

  /// Where along a node's bottom (or top) this arrow leaves (or arrives),
  /// so several arrows don't share one point.
  double _spread(_Edge edge, {required bool outgoing}) {
    final int node = outgoing ? edge.from : edge.to;
    final List<_Edge> siblings =
        [
          for (final _Edge other in _edges)
            if ((outgoing ? other.from : other.to) == node &&
                !_runsAlongside(other))
              other,
        ]..sort(
          (a, b) => _rects[outgoing ? a.to : a.from].center.dx.compareTo(
            _rects[outgoing ? b.to : b.from].center.dx,
          ),
        );
    final Rect rect = _rects[node];
    final int position = siblings.indexOf(edge);
    return rect.left + rect.width * (position + 1) / (siblings.length + 1);
  }

  /// From border to border, bowed outward along the ring.
  (Path, Offset, Offset, Offset) _ringArrow(_Edge edge) {
    final Rect from = _rects[edge.from];
    final Rect to = _rects[edge.to];
    final ringCenter = Offset(
      size.width / 2,
      _rects.map((rect) => rect.center.dy).reduce((a, b) => a + b) /
          _rects.length,
    );
    final Offset middle = (from.center + to.center) / 2;
    final Offset outward = middle - ringCenter;
    final Offset control =
        middle +
        (outward.distance == 0
            ? Offset.zero
            : outward /
                  outward.distance *
                  (to.center - from.center).distance *
                  0.15);
    final Offset start = _borderPoint(from, control);
    final Offset end = _borderPoint(to, control);
    return (
      Path()
        ..moveTo(start.dx, start.dy)
        ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy),
      end,
      end - control,
      control,
    );
  }

  /// Where the line from [rect]'s center toward [toward] leaves it, with a
  /// little room.
  static Offset _borderPoint(Rect rect, Offset toward) {
    final Offset direction = toward - rect.center;
    if (direction == Offset.zero) return rect.center;
    final double scale = math.min(
      direction.dx == 0 ? double.infinity : rect.width / 2 / direction.dx.abs(),
      direction.dy == 0
          ? double.infinity
          : rect.height / 2 / direction.dy.abs(),
    );
    final Offset border = rect.center + direction * scale;
    return border + direction / direction.distance * 2;
  }

  static Offset _cubicPoint(
    Offset p0,
    Offset p1,
    Offset p2,
    Offset p3,
    double t,
  ) {
    final double u = 1 - t;
    return p0 * (u * u * u) +
        p1 * (3 * u * u * t) +
        p2 * (3 * u * t * t) +
        p3 * (t * t * t);
  }

  static Path _arrowHead(Offset tip, Offset direction) {
    if (direction == Offset.zero) return Path();
    final Offset back = -direction / direction.distance * _arrowSize * 1.6;
    final Offset side = Offset(-back.dy, back.dx) * 0.55;
    return Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(tip.dx + back.dx + side.dx, tip.dy + back.dy + side.dy)
      ..lineTo(tip.dx + back.dx - side.dx, tip.dy + back.dy - side.dy)
      ..close();
  }

  void _paintLabel(Canvas canvas, Offset center, String label) {
    final painter = TextPainter(
      text: TextSpan(text: label, style: _labelStyle),
      textDirection: _textDirection,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: _maxNodeWidth * 0.6);
    final pill = Rect.fromCenter(
      center: center,
      width: painter.width + AppSpacing.md,
      height: painter.height + AppSpacing.xs,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(pill, Radius.circular(pill.height / 2)),
      Paint()..color = _labelBackground,
    );
    painter
      ..paint(canvas, center - Offset(painter.width / 2, painter.height / 2))
      ..dispose();
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
