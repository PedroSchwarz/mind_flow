import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/domain/diagram/diagram_layers.dart';

void main() {
  test('a chain is one node per row, in order', () {
    final DiagramLayers result = layerDiagram(3, [(0, 1), (1, 2)]);

    expect(result.layers, [
      [0],
      [1],
      [2],
    ]);
    expect(result.backEdges, isEmpty);
  });

  test('a node goes one row below its lowest parent', () {
    // 0 -> 1 -> 2 -> 3 and a shortcut 0 -> 3.
    final DiagramLayers result = layerDiagram(4, [
      (0, 1),
      (1, 2),
      (2, 3),
      (0, 3),
    ]);

    expect(result.layers.last, [3]);
    expect(result.layers, hasLength(4));
  });

  test('children of one parent share a row', () {
    final DiagramLayers result = layerDiagram(4, [(0, 1), (0, 2), (0, 3)]);

    expect(result.layers, [
      [0],
      [1, 2, 3],
    ]);
  });

  test('a loop is broken by the edge that closes it', () {
    // Try again: 2 goes back to 1.
    final DiagramLayers result = layerDiagram(4, [
      (0, 1),
      (1, 2),
      (2, 1),
      (2, 3),
    ]);

    expect(result.backEdges, {(2, 1)});
    expect(result.layers, [
      [0],
      [1],
      [2],
      [3],
    ]);
  });

  test('reorders a row to undo crossings', () {
    // 0 and 1 on top; 2 hangs from 1 and 3 from 0, given in crossing order.
    final DiagramLayers result = layerDiagram(4, [(1, 2), (0, 3)]);

    expect(result.layers, [
      [0, 1],
      [3, 2],
    ]);
  });

  test('keeps unconnected nodes', () {
    final DiagramLayers result = layerDiagram(3, [(0, 1)]);

    expect(result.layers.expand((row) => row), containsAll([0, 1, 2]));
  });
}
