/// Nodes split into rows for a top-down drawing: every arrow points to a
/// lower row, except the back edges that close a loop and point up.
typedef DiagramLayers = ({
  /// Rows top to bottom, each holding node indexes left to right.
  List<List<int>> layers,

  /// Edges, as `(from, to)` node indexes, drawn going back up.
  Set<(int, int)> backEdges,
});

/// Arranges [nodeCount] nodes connected by [edges] (`(from, to)` indexes) in
/// rows, a simplified Sugiyama layout:
///
/// 1. Loops are broken by reversing the edges that close them.
/// 2. Each node goes one row below its lowest parent (longest path).
/// 3. Rows are reordered a few times by the average position of the
///    neighbors above and below, which removes most crossings.
DiagramLayers layerDiagram(int nodeCount, List<(int, int)> edges) {
  final Set<(int, int)> backEdges = _backEdges(nodeCount, edges);
  final List<(int, int)> forward = [
    for (final (int from, int to) in edges)
      if (backEdges.contains((from, to))) (to, from) else (from, to),
  ];

  final List<List<int>> parents = [for (var i = 0; i < nodeCount; i++) []];
  final List<List<int>> children = [for (var i = 0; i < nodeCount; i++) []];
  for (final (int from, int to) in forward) {
    parents[to].add(from);
    children[from].add(to);
  }

  final List<int> rowOf = _longestPathRows(nodeCount, parents, children);
  final int rowCount = rowOf.fold(0, (max, row) => row > max ? row : max) + 1;
  // Node order within a row starts as the model wrote them.
  final List<List<int>> layers = [
    for (var row = 0; row < rowCount; row++)
      [
        for (var node = 0; node < nodeCount; node++)
          if (rowOf[node] == row) node,
      ],
  ];

  for (var sweep = 0; sweep < 4; sweep++) {
    for (var row = 1; row < rowCount; row++) {
      _orderByNeighbors(layers[row], layers[row - 1], parents);
    }
    for (int row = rowCount - 2; row >= 0; row--) {
      _orderByNeighbors(layers[row], layers[row + 1], children);
    }
  }

  return (layers: layers, backEdges: backEdges);
}

/// The edges that point back to a node still being explored: removing them
/// leaves no loops. Explored in the order nodes were given, so the first
/// node stays at the top.
Set<(int, int)> _backEdges(int nodeCount, List<(int, int)> edges) {
  final List<List<int>> outgoing = [for (var i = 0; i < nodeCount; i++) []];
  for (final (int from, int to) in edges) {
    outgoing[from].add(to);
  }

  final Set<(int, int)> back = {};
  final List<bool> visited = List.filled(nodeCount, false);
  final List<bool> onPath = List.filled(nodeCount, false);

  void visit(int node) {
    visited[node] = true;
    onPath[node] = true;
    for (final int next in outgoing[node]) {
      if (onPath[next]) {
        back.add((node, next));
      } else if (!visited[next]) {
        visit(next);
      }
    }
    onPath[node] = false;
  }

  for (var node = 0; node < nodeCount; node++) {
    if (!visited[node]) visit(node);
  }
  return back;
}

/// Each node's row: one below its lowest parent, so every arrow points
/// down. Expects no loops.
List<int> _longestPathRows(
  int nodeCount,
  List<List<int>> parents,
  List<List<int>> children,
) {
  final List<int> row = List.filled(nodeCount, 0);
  final List<int> waiting = [for (final p in parents) p.length];
  final List<int> ready = [
    for (var node = 0; node < nodeCount; node++)
      if (waiting[node] == 0) node,
  ];
  while (ready.isNotEmpty) {
    final int node = ready.removeAt(0);
    for (final int child in children[node]) {
      if (row[node] + 1 > row[child]) row[child] = row[node] + 1;
      if (--waiting[child] == 0) ready.add(child);
    }
  }
  return row;
}

/// Sorts [row] by the average position of each node's [neighbors] in
/// [adjacent]. Nodes without any keep their place.
void _orderByNeighbors(
  List<int> row,
  List<int> adjacent,
  List<List<int>> neighbors,
) {
  final Map<int, int> positionOf = {
    for (final (int position, int node) in adjacent.indexed) node: position,
  };
  final Map<int, double> weight = {
    for (final (int position, int node) in row.indexed)
      node: switch ([
        for (final int neighbor in neighbors[node]) ?positionOf[neighbor],
      ]) {
        [] => position.toDouble(),
        final List<int> positions =>
          positions.reduce((a, b) => a + b) / positions.length,
      },
  };
  // Ties keep their current order: List.sort isn't stable.
  final List<(int, int)> sorted = row.indexed.toList()
    ..sort((a, b) {
      final int byWeight = weight[a.$2]!.compareTo(weight[b.$2]!);
      return byWeight != 0 ? byWeight : a.$1.compareTo(b.$1);
    });
  row.setAll(0, [for (final (_, int node) in sorted) node]);
}
