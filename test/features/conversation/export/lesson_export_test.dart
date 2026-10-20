import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/export/lesson_exporter.dart';
import 'package:mindflow/features/conversation/export/lesson_pdf.dart';
import 'package:mindflow/features/conversation/export/markdown_pdf.dart';
import 'package:mindflow/features/conversation/export/widget_capture.dart';
import 'package:mindflow/features/conversation/presentation/bloc/lesson_export_cubit.dart';
import 'package:mindflow/features/conversation/presentation/widgets/lesson_diagram_view.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class _MockLessonExporter extends Mock implements LessonExporter {}

/// Everything Gemini tends to write.
const String _richAnswer = r'''
# Compound interest

You earn **interest on your interest**, not just on the *principal*.

1. Year one: $100 → $110
2. Year two:
   - You start with $110
   - You earn `10%` of it
3. Year three — and so on.

> Time is your best friend here.

| Year | Total |
| ---- | ----- |
| 1    | 110   |
| 2    | 121   |

```
total = principal * (1 + rate) ^ years
```

---

See [the formula](https://example.com) and ~~guessing~~.
''';

const _diagram = LessonDiagram(
  kind: DiagramKind.flow,
  title: 'Growth',
  nodes: [
    DiagramNode(id: 'a', label: 'Deposit', kind: .terminal),
    DiagramNode(id: 'b', label: 'Earn interest'),
    DiagramNode(id: 'c', label: 'Reinvest?', kind: .decision),
  ],
  edges: [
    DiagramEdge(from: 'a', to: 'b'),
    DiagramEdge(from: 'b', to: 'c'),
    DiagramEdge(from: 'c', to: 'b', label: 'yes'),
  ],
);

final ConversationThread _thread = ConversationThread(
  conversation: Conversation(
    id: 'c-1',
    interest: UserInterest.technology,
    question: 'How does compound interest work?',
    answer: _richAnswer,
    createdAt: DateTime(2026, 3, 10),
    level: LearningLevel.beginner,
    insights: const AnswerInsights(
      takeaways: ['Interest earns interest.', 'Start early.'],
      followUps: [],
      diagram: _diagram,
    ),
  ),
  replies: [
    ConversationMessage(
      id: 'm-1',
      role: MessageRole.user,
      text: 'What about inflation?',
      createdAt: DateTime(2026, 3, 10, 1),
    ),
    ConversationMessage(
      id: 'm-2',
      role: MessageRole.model,
      text: 'Inflation eats into “real” returns — subtract it.',
      createdAt: DateTime(2026, 3, 10, 2),
    ),
  ],
);

bool _isPdf(Uint8List bytes) => String.fromCharCodes(bytes.take(5)) == '%PDF-';

bool _isPng(Uint8List bytes) =>
    bytes.length > 8 &&
    bytes[0] == 0x89 &&
    String.fromCharCodes(bytes.sublist(1, 4)) == 'PNG';

void main() {
  final AppLocalizations l10n = lookupAppLocalizations(const Locale('en'));

  group('fileName', () {
    test('slugs the title', () {
      expect(
        LessonExporter.fileName('How does Compound Interest work?'),
        'mindflow-how-does-compound-interest-work.pdf',
      );
    });

    test('keeps letters of any language and shortens long titles', () {
      expect(
        LessonExporter.fileName('¿Qué es la fotosíntesis?'),
        'mindflow-qué-es-la-fotosíntesis.pdf',
      );
      expect(
        LessonExporter.fileName('word ' * 30).length,
        lessThanOrEqualTo('mindflow-.pdf'.length + 60),
      );
      expect(LessonExporter.fileName('???'), 'mindflow-lesson.pdf');
    });
  });

  test('turns every kind of Markdown block into a widget', () {
    final List<pw.Widget> widgets = markdownToPdf(
      _richAnswer,
      const MarkdownPdfStyle(
        body: pw.TextStyle(fontSize: 11),
        code: pw.TextStyle(fontSize: 9),
        accent: PdfColors.purple,
        muted: PdfColors.grey,
        codeBackground: PdfColors.grey100,
      ),
    );

    // Heading, paragraph, list, quote, table, code, rule, paragraph.
    expect(widgets, hasLength(8));
  });

  testWidgets('builds the PDF with a drawn diagram and takeaways', (
    tester,
  ) async {
    final Uint8List? bytes = await tester.runAsync(() async {
      final Uint8List png = await captureWidget(
        const LessonDiagramView(diagram: _diagram),
        width: LessonExporter.diagramWidth,
        locale: const Locale('en'),
      );
      return buildLessonPdf(
        _thread,
        l10n: l10n,
        diagrams: {'c-1-answer': png},
        exportedAt: DateTime(2026, 3, 11),
      );
    });

    expect(_isPdf(bytes!), isTrue);
  });

  testWidgets('draws a diagram off screen as a PNG', (tester) async {
    final Uint8List? png = await tester.runAsync(
      () => captureWidget(
        const LessonDiagramView(diagram: _diagram),
        width: LessonExporter.diagramWidth,
        locale: const Locale('en'),
      ),
    );

    expect(_isPng(png!), isTrue);
  });

  testWidgets('shares the whole thread as a named PDF', (tester) async {
    final List<(Uint8List, String)> shared = [];
    final exporter = LessonExporter(
      loadFonts: () async => null,
      share: (bytes, filename) async {
        shared.add((bytes, filename));
        return true;
      },
    );

    await tester.runAsync(
      () => exporter.share(_thread, locale: const Locale('es')),
    );

    final (Uint8List bytes, String filename) = shared.single;
    expect(_isPdf(bytes), isTrue);
    expect(filename, 'mindflow-how-does-compound-interest-work.pdf');
  });

  group('cubit', () {
    late _MockLessonExporter exporter;

    setUpAll(() {
      registerFallbackValue(_thread);
      registerFallbackValue(const Locale('en'));
    });

    setUp(() => exporter = _MockLessonExporter());

    blocTest<LessonExportCubit, LessonExportStatus>(
      'goes back to idle once shared',
      setUp: () => when(
        () => exporter.share(any(), locale: any(named: 'locale')),
      ).thenAnswer((_) async => true),
      build: () => LessonExportCubit(exporter: exporter),
      act: (cubit) => cubit.export(_thread, locale: const Locale('en')),
      expect: () => [LessonExportStatus.exporting, LessonExportStatus.idle],
    );

    blocTest<LessonExportCubit, LessonExportStatus>(
      'reports a failure',
      setUp: () => when(
        () => exporter.share(any(), locale: any(named: 'locale')),
      ).thenThrow(Exception('disk full')),
      build: () => LessonExportCubit(exporter: exporter),
      act: (cubit) => cubit.export(_thread, locale: const Locale('en')),
      expect: () => [LessonExportStatus.exporting, LessonExportStatus.failed],
      errors: () => [isA<Exception>()],
    );
  });
}
