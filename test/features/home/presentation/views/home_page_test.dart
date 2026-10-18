import 'dart:async';

import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/home/presentation/views/home_page.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit {}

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
