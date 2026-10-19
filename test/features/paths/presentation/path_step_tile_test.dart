import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/presentation/widgets/path_step_tile.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  const step = PathStep(
    id: 's-1',
    title: 'Averages',
    objective: 'Pick the right average.',
  );

  late List<String> taps;

  setUp(() => taps = []);

  Future<void> pump(WidgetTester tester, PathStep step, PathStepStatus status) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: PathStepTile(
            number: 1,
            step: step,
            status: status,
            isLast: true,
            passScore: 0.7,
            onStart: () => taps.add('start'),
            onOpenLesson: (id) => taps.add('open $id'),
            onTakeQuiz: (id) => taps.add('quiz $id'),
          ),
        ),
      ),
    );
  }

  testWidgets('a locked step offers nothing', (tester) async {
    await pump(tester, step, PathStepStatus.locked);

    expect(find.text('Pass the step above to unlock it.'), findsOneWidget);
    expect(find.byType(ButtonStyleButton), findsNothing);
  });

  testWidgets('an available step starts its lesson', (tester) async {
    await pump(tester, step, PathStepStatus.available);

    await tester.tap(find.text('Start lesson'));

    expect(taps, ['start']);
    expect(
      find.text('Get 70% on its quiz to unlock the next step.'),
      findsOneWidget,
    );
  });

  testWidgets('a started step offers its quiz and its lesson', (tester) async {
    await pump(
      tester,
      step.copyWith(conversationId: 'c-1', bestScore: 0.6),
      PathStepStatus.available,
    );

    await tester.tap(find.text('Take the quiz'));
    await tester.tap(find.text('Continue lesson'));

    expect(taps, ['quiz c-1', 'open c-1']);
    expect(
      find.text('Best so far: 60%. 70% unlocks the next step.'),
      findsOneWidget,
    );
  });

  testWidgets('a passed step shows its score and opens its lesson', (
    tester,
  ) async {
    await pump(
      tester,
      step.copyWith(
        conversationId: 'c-1',
        bestScore: 0.8,
        passedAt: DateTime(2026),
      ),
      PathStepStatus.passed,
    );

    await tester.tap(find.text('Open lesson'));

    expect(find.text('Passed with 80%'), findsOneWidget);
    expect(taps, ['open c-1']);
  });

  test('steps unlock one after another', () {
    final path = LearningPath(
      id: 'p-1',
      goal: 'G',
      title: 'T',
      summary: 'S',
      interest: null,
      level: .student,
      createdAt: DateTime(2026),
      steps: [
        step.copyWith(passedAt: DateTime(2026)),
        step.copyWith(id: 's-2'),
        step.copyWith(id: 's-3'),
      ],
    );

    expect(
      [for (var i = 0; i < 3; i++) path.statusOf(i)],
      [PathStepStatus.passed, PathStepStatus.available, PathStepStatus.locked],
    );
    expect(path.currentIndex, 1);
    expect(path.passedCount, 1);
    expect(path.isComplete, isFalse);
  });
}
