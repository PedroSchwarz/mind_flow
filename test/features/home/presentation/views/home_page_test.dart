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

  testWidgets('empties the field once the cubit resets the question', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomePage(),
      ),
    );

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
}
