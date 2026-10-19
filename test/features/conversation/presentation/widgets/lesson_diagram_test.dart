import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:mindflow/features/conversation/presentation/widgets/lesson_diagram_view.dart';
import 'package:mindflow/features/conversation/presentation/widgets/study_notes.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  // Retry loop: a decision, a way back up, and a shortcut past a row.
  const flow = LessonDiagram(
    kind: DiagramKind.flow,
    title: 'Debugging',
    nodes: [
      DiagramNode(id: 'start', label: 'Bug found', kind: .terminal),
      DiagramNode(id: 'fix', label: 'Write a fix'),
      DiagramNode(id: 'pass', label: 'Tests pass?', kind: .decision),
      DiagramNode(id: 'review', label: 'Code review'),
      DiagramNode(id: 'done', label: 'Ship it', kind: .terminal),
    ],
    edges: [
      DiagramEdge(from: 'start', to: 'fix'),
      DiagramEdge(from: 'fix', to: 'pass'),
      DiagramEdge(from: 'pass', to: 'fix', label: 'no'),
      DiagramEdge(from: 'pass', to: 'review', label: 'yes'),
      DiagramEdge(from: 'review', to: 'done'),
      DiagramEdge(from: 'pass', to: 'done', label: 'trivial'),
    ],
  );

  Future<void> pump(WidgetTester tester, Widget child, {double width = 320}) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Center(
              child: SizedBox(width: width, child: child),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('draws every node of a flow inside its width', (tester) async {
    await pump(tester, const LessonDiagramView(diagram: flow));

    for (final DiagramNode node in flow.nodes) {
      final Rect rect = tester.getRect(find.text(node.label));
      expect(
        rect.left,
        greaterThanOrEqualTo(
          tester.getRect(find.byType(LessonDiagramView)).left,
        ),
      );
      expect(
        rect.right,
        lessThanOrEqualTo(tester.getRect(find.byType(LessonDiagramView)).right),
      );
    }
    // Top to bottom in reading order.
    expect(
      tester.getCenter(find.text('Bug found')).dy,
      lessThan(tester.getCenter(find.text('Ship it')).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('places branches side by side', (tester) async {
    await pump(
      tester,
      const LessonDiagramView(
        diagram: LessonDiagram(
          kind: DiagramKind.hierarchy,
          title: 'Cell',
          nodes: [
            DiagramNode(id: 'cell', label: 'Cell'),
            DiagramNode(id: 'n', label: 'Nucleus'),
            DiagramNode(id: 'm', label: 'Mitochondria'),
            DiagramNode(id: 'r', label: 'Ribosomes'),
          ],
          edges: [
            DiagramEdge(from: 'cell', to: 'n'),
            DiagramEdge(from: 'cell', to: 'm'),
            DiagramEdge(from: 'cell', to: 'r'),
          ],
        ),
      ),
    );

    final double row = tester.getCenter(find.text('Nucleus')).dy;
    expect(tester.getCenter(find.text('Mitochondria')).dy, row);
    expect(tester.getCenter(find.text('Ribosomes')).dy, row);
  });

  testWidgets('lays a crowded cycle out without overlaps', (tester) async {
    await pump(
      tester,
      LessonDiagramView(
        diagram: LessonDiagram(
          kind: DiagramKind.cycle,
          title: 'Water cycle',
          nodes: [
            for (var i = 0; i < 8; i++)
              DiagramNode(id: '$i', label: 'Stage number $i'),
          ],
        ).sanitized()!,
      ),
    );

    final List<Rect> rects = [
      for (var i = 0; i < 8; i++)
        tester.getRect(
          find
              .ancestor(
                of: find.text('Stage number $i'),
                matching: find.byType(Material),
              )
              .first,
        ),
    ];
    for (var i = 0; i < rects.length; i++) {
      for (int j = i + 1; j < rects.length; j++) {
        expect(
          rects[i].overlaps(rects[j]),
          isFalse,
          reason: 'Stage $i overlaps stage $j',
        );
      }
    }
  });

  testWidgets('a tapped step asks about it', (tester) async {
    final List<String> asked = [];
    await pump(
      tester,
      StudyNotes(
        insights: const AnswerInsights(
          takeaways: ['Tests first'],
          followUps: [],
          diagram: flow,
        ),
        onFollowUp: asked.add,
      ),
    );

    await tester.tap(find.text('Code review'));

    expect(asked, ['Explain “Code review” in more detail']);
  });

  testWidgets('steps are not buttons without follow-ups', (tester) async {
    await pump(
      tester,
      const StudyNotes(
        insights: AnswerInsights(takeaways: [], followUps: [], diagram: flow),
      ),
    );

    expect(find.text('Tap a step to learn more about it'), findsNothing);
    expect(
      tester.getSemantics(find.text('Code review')),
      isNot(matchesSemantics(isButton: true)),
    );
  });

  testWidgets('tells a screen reader where a step leads', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, LessonDiagramView(diagram: flow, onNodeTap: (_) {}));

    expect(find.bySemanticsLabel('Tests pass?'), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Tests pass?')),
      matchesSemantics(
        label: 'Tests pass?',
        hint: 'Leads to Write a fix, Code review, Ship it',
        isButton: true,
        hasTapAction: true,
        hasFocusAction: true,
        isFocusable: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('an older answer starts with its diagram collapsed', (
    tester,
  ) async {
    await pump(
      tester,
      const StudyNotes(
        insights: AnswerInsights(takeaways: [], followUps: [], diagram: flow),
        initiallyExpanded: false,
      ),
    );

    expect(find.text('Debugging'), findsOneWidget);
    expect(find.text('Code review'), findsNothing);

    await tester.tap(find.text('Debugging'));
    await tester.pumpAndSettle();

    expect(find.text('Code review'), findsOneWidget);
  });

  testWidgets('opens full screen and closes on a tapped step', (tester) async {
    final List<String> asked = [];
    await pump(
      tester,
      StudyNotes(
        insights: const AnswerInsights(
          takeaways: [],
          followUps: [],
          diagram: flow,
        ),
        onFollowUp: asked.add,
      ),
    );

    await tester.tap(find.byTooltip('Full screen'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);

    await tester.tap(find.text('Ship it').last);
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
    expect(asked, ['Explain “Ship it” in more detail']);
  });
}
