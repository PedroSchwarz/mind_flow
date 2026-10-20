import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockOnboardingCubit extends MockCubit<OnboardingState>
    implements OnboardingCubit {}

void main() {
  const start = OnboardingState(
    username: '',
    interests: {},
    step: OnboardingStep.username,
    isSaving: false,
    isCompleted: false,
  );
  final OnboardingState interestsStep = start.copyWith(
    username: 'Ana',
    step: OnboardingStep.interests,
  );

  late _MockOnboardingCubit cubit;
  late StreamController<OnboardingState> states;

  setUp(() {
    cubit = _MockOnboardingCubit();
    states = StreamController<OnboardingState>();
    when(() => cubit.handleNext()).thenAnswer((_) async {});
    when(() => cubit.handleBack()).thenAnswer((_) {});
    when(() => cubit.updateUsername(any())).thenAnswer((_) {});
    locator.registerFactory<OnboardingCubit>(() => cubit);
  });

  tearDown(() async {
    await states.close();
    await locator.reset();
  });

  Future<void> pump(WidgetTester tester, OnboardingState initial) async {
    whenListen(cubit, states.stream, initialState: initial);
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OnboardingPage(),
      ),
    );
    // Not pumpAndSettle: the focused field's cursor keeps blinking.
    await tester.pump(const Duration(milliseconds: 300));
  }

  /// The main button, found by its label.
  ButtonStyleButton button(WidgetTester tester, String label) {
    return tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    );
  }

  testWidgets('continues only once a name is typed', (tester) async {
    await pump(tester, start);

    expect(button(tester, 'Continue').enabled, isFalse);

    states.add(start.copyWith(username: 'Ana'));
    await tester.pump();
    expect(button(tester, 'Continue').enabled, isTrue);

    await tester.tap(find.text('Continue'));
    verify(() => cubit.handleNext()).called(1);
  });

  testWidgets('opens the keyboard on the name and caps its length', (
    tester,
  ) async {
    await pump(tester, start);

    final TextField field = tester.widget(find.byType(TextField));
    expect(field.autofocus, isTrue);
    expect(field.maxLength, 30);
  });

  testWidgets('asks for an interest before finishing', (tester) async {
    await pump(tester, interestsStep);

    expect(button(tester, 'Get started').enabled, isFalse);
    expect(find.text('Pick at least one to continue.'), findsOneWidget);

    states.add(interestsStep.copyWith(interests: {UserInterest.music}));
    await tester.pump();
    expect(button(tester, 'Get started').enabled, isTrue);
    expect(find.text('Pick at least one to continue.'), findsNothing);
  });

  testWidgets('system back on the interests goes back a step', (
    tester,
  ) async {
    await pump(tester, interestsStep);

    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(milliseconds: 300));

    verify(() => cubit.handleBack()).called(1);
    expect(find.byType(OnboardingPage), findsOneWidget);
  });

  testWidgets('shows why saving failed', (tester) async {
    await pump(
      tester,
      interestsStep.copyWith(
        interests: {UserInterest.music},
        error: OnboardingFormError.saveFailed,
      ),
    );

    expect(
      find.text("Couldn't save your profile. Please try again."),
      findsOneWidget,
    );
  });
}
