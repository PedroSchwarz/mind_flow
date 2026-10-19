import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/progress/widgets/streak_goal_card.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockDailyGoalRepository extends Mock implements DailyGoalRepository {}

void main() {
  StudyProgress progress({
    int streak = 3,
    List<int> week = const [0, 2, 5, 0, 7, 1, 3],
  }) => StudyProgress(
    streakDays: streak,
    weekActions: week,
    questionCount: 0,
    lessonCount: 0,
    quizCount: 0,
    quizCorrectCount: 0,
    quizQuestionCount: 0,
    cardCount: 0,
    masteredCardCount: 0,
    dueCardCount: 0,
    conversationsByInterest: const [],
  );

  group('state', () {
    test("today's share of the goal stops at full", () {
      expect(
        ProgressState(goal: .casual, progress: progress()).todayShare,
        3 / 5,
      );
      expect(
        ProgressState(
          goal: .casual,
          progress: progress(week: [0, 0, 0, 0, 0, 0, 9]),
        ).todayShare,
        1,
      );
      expect(const ProgressState(goal: .casual).todayShare, 0);
    });

    test('marks the days that reached the goal', () {
      expect(ProgressState(goal: .casual, progress: progress()).weekGoalMet, [
        false,
        false,
        true,
        false,
        true,
        false,
        false,
      ]);
    });
  });

  group('cubit', () {
    late _MockStudyRepository studyRepository;
    late _MockDailyGoalRepository goalRepository;
    late BehaviorSubject<DailyGoal> goals;

    setUp(() {
      studyRepository = _MockStudyRepository();
      goalRepository = _MockDailyGoalRepository();
      goals = BehaviorSubject.seeded(DailyGoal.casual);
      when(
        () => studyRepository.watchProgress(),
      ).thenAnswer((_) => Stream.value(progress()));
      when(() => goalRepository.goal).thenAnswer((_) => goals.stream);
      when(() => goalRepository.currentGoal).thenAnswer((_) => goals.value);
      when(() => goalRepository.save(DailyGoal.serious)).thenAnswer((_) async {
        goals.add(DailyGoal.serious);
      });
    });

    tearDown(() => goals.close());

    ProgressCubit build() => ProgressCubit(
      studyRepository: studyRepository,
      dailyGoalRepository: goalRepository,
    );

    blocTest<ProgressCubit, ProgressState>(
      'follows the progress and the goal',
      build: build,
      act: (cubit) async {
        cubit.load();
        await Future<void>.delayed(Duration.zero);
        await cubit.setGoal(DailyGoal.serious);
      },
      verify: (cubit) {
        expect(cubit.state.progress, progress());
        expect(cubit.state.goal, DailyGoal.serious);
      },
    );
  });

  group('card', () {
    Future<void> pump(
      WidgetTester tester,
      ProgressState state, {
      VoidCallback? onChangeGoal,
    }) {
      return tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: StreakGoalCard(
              state: state,
              onChangeGoal: onChangeGoal ?? () {},
              // A Tuesday.
              today: DateTime(2026, 3, 10),
            ),
          ),
        ),
      );
    }

    testWidgets("shows the streak and what's left for today", (tester) async {
      await pump(tester, ProgressState(goal: .casual, progress: progress()));

      expect(find.text('3-day streak'), findsOneWidget);
      expect(find.text('3/5'), findsOneWidget);
      expect(
        find.text("2 more actions to reach today's goal."),
        findsOneWidget,
      );
      // Wednesday to Tuesday.
      expect(find.text('W'), findsOneWidget);
      expect(find.text('M'), findsOneWidget);
    });

    testWidgets('celebrates a reached goal', (tester) async {
      await pump(
        tester,
        ProgressState(
          goal: .casual,
          progress: progress(week: [0, 0, 0, 0, 0, 0, 6]),
        ),
      );

      expect(
        find.text('Daily goal reached. See you tomorrow!'),
        findsOneWidget,
      );
    });

    testWidgets('tells a screen reader how each day went', (tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await pump(tester, ProgressState(goal: .casual, progress: progress()));

      expect(find.bySemanticsLabel('Friday'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Friday')),
        matchesSemantics(label: 'Friday', value: 'Goal reached'),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Monday')),
        matchesSemantics(label: 'Monday', value: '1 action'),
      );
      handle.dispose();
    });

    testWidgets('the picker returns the chosen goal', (tester) async {
      DailyGoal? picked;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async => picked = await showDailyGoalPicker(
                context,
                selected: DailyGoal.casual,
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('20 actions a day'), findsOneWidget);
      await tester.tap(find.text('Serious'));
      await tester.pumpAndSettle();

      expect(picked, DailyGoal.serious);
    });
  });
}
