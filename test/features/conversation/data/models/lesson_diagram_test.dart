import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';

void main() {
  const a = DiagramNode(id: 'a', label: 'Seed');
  const b = DiagramNode(id: 'b', label: 'Sprout');
  const c = DiagramNode(id: 'c', label: 'Tree');

  group('sanitized', () {
    test('keeps a valid diagram', () {
      const diagram = LessonDiagram(
        kind: DiagramKind.flow,
        title: 'Growth',
        nodes: [a, b],
        edges: [DiagramEdge(from: 'a', to: 'b', label: 'water')],
      );

      expect(diagram.sanitized(), diagram);
    });

    test('drops blank and repeated nodes and the edges they leave', () {
      const diagram = LessonDiagram(
        kind: DiagramKind.flow,
        title: ' Growth ',
        nodes: [
          a,
          b,
          DiagramNode(id: 'a', label: 'Again'),
          DiagramNode(id: 'x', label: '  '),
        ],
        edges: [
          DiagramEdge(from: 'a', to: 'b', label: ' '),
          DiagramEdge(from: 'a', to: 'b'),
          DiagramEdge(from: 'b', to: 'b'),
          DiagramEdge(from: 'b', to: 'x'),
          DiagramEdge(from: 'b', to: 'missing'),
        ],
      );

      expect(
        diagram.sanitized(),
        const LessonDiagram(
          kind: DiagramKind.flow,
          title: 'Growth',
          nodes: [a, b],
          edges: [DiagramEdge(from: 'a', to: 'b')],
        ),
      );
    });

    test('draws a cycle as a ring in node order', () {
      const diagram = LessonDiagram(
        kind: DiagramKind.cycle,
        title: 'Life',
        nodes: [a, b, c],
      );

      expect(diagram.sanitized()?.edges, const [
        DiagramEdge(from: 'a', to: 'b'),
        DiagramEdge(from: 'b', to: 'c'),
        DiagramEdge(from: 'c', to: 'a'),
      ]);
    });

    test('is null with nothing to connect', () {
      expect(
        const LessonDiagram(
          kind: DiagramKind.flow,
          title: 'Alone',
          nodes: [a, b],
        ).sanitized(),
        isNull,
      );
      expect(
        const LessonDiagram(
          kind: DiagramKind.cycle,
          title: 'Alone',
          nodes: [a],
        ).sanitized(),
        isNull,
      );
    });

    test('keeps at most ${LessonDiagram.maxNodes} nodes', () {
      final diagram = LessonDiagram(
        kind: DiagramKind.cycle,
        title: 'Many',
        nodes: [
          for (var i = 0; i < 15; i++) DiagramNode(id: '$i', label: 'N$i'),
        ],
      );

      expect(diagram.sanitized()?.nodes, hasLength(LessonDiagram.maxNodes));
    });
  });

  group('in study notes', () {
    test('round-trips through JSON', () {
      const insights = AnswerInsights(
        takeaways: ['One'],
        followUps: ['Why?'],
        diagram: LessonDiagram(
          kind: DiagramKind.hierarchy,
          title: 'Parts',
          nodes: [
            a,
            DiagramNode(id: 'b', label: 'Root', kind: .terminal),
          ],
          edges: [DiagramEdge(from: 'a', to: 'b')],
        ),
      );

      expect(AnswerInsights.fromJson(insights.toJson()), insights);
    });

    test('reads notes stored before diagrams existed', () {
      expect(
        AnswerInsights.fromJson({
          'takeaways': ['One'],
          'followUps': <String>[],
        }).diagram,
        isNull,
      );
    });

    test('drops a diagram that does not parse and keeps the notes', () {
      final insights = AnswerInsights.fromJson({
        'takeaways': ['One'],
        'followUps': <String>[],
        'diagram': {'kind': 'flow'},
      });

      expect(insights.diagram, isNull);
      expect(insights.takeaways, ['One']);
    });

    test('reads unknown kinds as the default', () {
      final LessonDiagram? diagram = AnswerInsights.fromJson({
        'takeaways': <String>[],
        'followUps': <String>[],
        'diagram': {
          'kind': 'venn',
          'title': 'T',
          'nodes': [
            {'id': 'a', 'label': 'A', 'kind': 'cloud'},
          ],
          'edges': <Object>[],
        },
      }).diagram;

      expect(diagram?.kind, DiagramKind.flow);
      expect(diagram?.nodes.single.kind, DiagramNodeKind.step);
    });
  });
}
