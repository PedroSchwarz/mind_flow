import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/features/study/presentation/review/widgets/grade_buttons.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  testWidgets('shows when the card comes back with each grade', (tester) async {
    final now = DateTime(2026, 3, 10, 9);
    ReviewGrade? graded;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: GradeButtons(
            schedule: CardSchedule.initial(now),
            now: now,
            onGrade: (grade) => graded = grade,
          ),
        ),
      ),
    );

    expect(find.text('Again'), findsOneWidget);
    expect(find.text('10 min'), findsOneWidget);
    // A new card: hard and good both come back tomorrow, easy later.
    expect(find.text('1 day'), findsNWidgets(2));
    expect(find.text('2 days'), findsOneWidget);

    await tester.tap(find.text('Easy'));
    expect(graded, ReviewGrade.easy);
  });
}
