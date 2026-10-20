import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit {}

class _MockProgressCubit extends MockCubit<ProgressState>
    implements ProgressCubit {}

void main() {
  const idle = HomeState(
    question: '',
    user: User(id: 'id-1', username: 'John', interests: {UserInterest.music}),
    answer: AnswerState.initial(),
    history: [],
  );

  late _MockHomeCubit cubit;
  late StreamController<HomeState> states;

  setUp(() {
    cubit = _MockHomeCubit();
    states = StreamController<HomeState>();
    whenListen(cubit, states.stream, initialState: idle);
    locator.registerFactory<HomeCubit>(() => cubit);
    final progress = _MockProgressCubit();
    whenListen(
      progress,
      const Stream<ProgressState>.empty(),
      initialState: const ProgressState(goal: DailyGoal.casual),
    );
    locator.registerFactory<ProgressCubit>(() => progress);
  });

  tearDown(() async {
    await states.close();
    await locator.reset();
  });

  Future<void> pumpHome(WidgetTester tester) {
    return tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomePage(),
      ),
    );
  }

  testWidgets('empties the field once the cubit resets the question', (
    tester,
  ) async {
    await pumpHome(tester);

    await tester.enterText(find.byType(TextField), 'Best album?');
    states.add(idle.copyWith(question: 'Best album?'));
    await tester.pump();
    expect(find.text('Best album?'), findsOneWidget);

    // Answered: submit resets the question.
    states.add(idle.copyWith(answer: const AnswerState.success('Abbey Road')));
    await tester.pump();

    final TextField field = tester.widget(find.byType(TextField));
    expect(field.controller?.text, isEmpty);
  });

  testWidgets('a question opens a sheet that follows its answer', (
    tester,
  ) async {
    when(() => cubit.onDismissAnswer()).thenReturn(null);
    await pumpHome(tester);
    expect(find.byType(BottomSheet), findsNothing);

    states.add(idle.copyWith(answer: const AnswerState.loading()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(BottomSheet), findsOneWidget);

    states.add(idle.copyWith(answer: const AnswerState.success('Abbey Road')));
    await tester.pump();
    expect(find.text('Abbey Road'), findsOneWidget);

    // Dismissed by tapping outside: the answer is cleared.
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    verify(() => cubit.onDismissAnswer()).called(1);
  });

  testWidgets('the sheet closes once the answer is cleared', (tester) async {
    await pumpHome(tester);

    states.add(idle.copyWith(answer: const AnswerState.success('Abbey Road')));
    await tester.pumpAndSettle();
    // Not opened: a finished answer only shows if its question did.
    expect(find.byType(BottomSheet), findsNothing);

    states
      ..add(idle.copyWith(answer: const AnswerState.loading()))
      ..add(idle.copyWith(answer: const AnswerState.success('Abbey Road')));
    await tester.pumpAndSettle();
    expect(find.text('Abbey Road'), findsOneWidget);

    // Its close button: the cubit clears the answer.
    states.add(idle);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    verifyNever(() => cubit.onDismissAnswer());
  });
}
