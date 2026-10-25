import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/auth/presentation/widgets/sign_in_buttons.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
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
    signInMethods: [],
  );
  final OnboardingState interestsStep = start.copyWith(
    username: 'Ana',
    step: OnboardingStep.interests,
  );

  late _MockOnboardingCubit cubit;
  late StreamController<OnboardingState> states;

  setUpAll(() => registerFallbackValue(SignInMethod.google));

  setUp(() {
    cubit = _MockOnboardingCubit();
    when(() => cubit.signIn(any())).thenAnswer((_) async {});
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
    // The new selection reaches the button a frame later: wait for it.
    await tester.pumpAndSettle();
    expect(button(tester, 'Get started').enabled, isTrue);
    expect(find.text('Pick at least one to continue.'), findsNothing);
  });

  testWidgets('system back on the interests goes back a step', (tester) async {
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

  group('with accounts on offer', () {
    final OnboardingState withAccounts = interestsStep.copyWith(
      interests: {UserInterest.music},
      signInMethods: const [SignInMethod.apple, SignInMethod.google],
    );
    final OnboardingState accountStep = withAccounts.copyWith(
      step: OnboardingStep.account,
    );

    testWidgets('the interests step continues instead of finishing', (
      tester,
    ) async {
      await pump(tester, withAccounts);

      expect(find.text('Step 2 of 3'), findsOneWidget);
      expect(button(tester, 'Continue').enabled, isTrue);
      expect(find.text('Get started'), findsNothing);
    });

    testWidgets('the account step signs in with the tapped method', (
      tester,
    ) async {
      await pump(tester, accountStep);

      expect(find.text('Step 3 of 3'), findsOneWidget);
      expect(find.byType(SignInButtons), findsOneWidget);
      await tester.tap(find.text('Continue with Google'));
      verify(() => cubit.signIn(SignInMethod.google)).called(1);
    });

    testWidgets('skip finishes without signing in', (tester) async {
      await pump(tester, accountStep);

      await tester.tap(find.text('Skip for now'));
      verify(() => cubit.handleNext()).called(1);
      verifyNever(() => cubit.signIn(any()));
    });

    testWidgets('a sign-in in progress holds the other buttons', (
      tester,
    ) async {
      await pump(
        tester,
        accountStep.copyWith(signingInWith: SignInMethod.apple),
      );

      expect(button(tester, 'Continue with Google').enabled, isFalse);
      expect(button(tester, 'Skip for now').enabled, isFalse);
    });

    testWidgets('shows why signing in failed', (tester) async {
      await pump(
        tester,
        accountStep.copyWith(
          error: OnboardingFormError.signInFailed,
          signInFailure: SignInFailure.network,
        ),
      );

      expect(
        find.text(
          "Couldn't reach the sign-in service. Check your connection and "
          'try again.',
        ),
        findsOneWidget,
      );
    });
  });

  group('welcome', () {
    final OnboardingState welcome = start.copyWith(
      step: OnboardingStep.welcome,
      signInMethods: const [SignInMethod.apple, SignInMethod.google],
    );

    setUp(() => when(() => cubit.restore()).thenAnswer((_) async {}));

    testWidgets('offers starting fresh or signing in', (tester) async {
      await pump(tester, welcome);

      // Not a numbered step.
      expect(find.textContaining('Step '), findsNothing);
      await tester.tap(find.text('Get started'));
      verify(() => cubit.handleNext()).called(1);

      expect(find.text('Already have an account?'), findsOneWidget);
      await tester.tap(find.text('Continue with Apple'));
      verify(() => cubit.signIn(SignInMethod.apple)).called(1);
    });

    testWidgets('signed in already, offers the restore', (tester) async {
      await pump(
        tester,
        welcome.copyWith(
          account: const AuthAccount(id: 'uid-1', name: 'John Doe'),
          restoreFailure: BackupFailure.network,
          error: OnboardingFormError.restoreFailed,
        ),
      );

      expect(find.byType(SignInButtons), findsNothing);
      expect(find.text('Signed in as John Doe'), findsOneWidget);
      expect(
        find.text(
          "Couldn't reach the backup service. Check your connection and try "
          'again.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Restore your backup'));
      verify(() => cubit.restore()).called(1);
    });

    testWidgets('shows the restore progress and holds back', (tester) async {
      await pump(
        tester,
        welcome.copyWith(
          account: const AuthAccount(id: 'uid-1'),
          isRestoring: true,
          restoreStep: BackupStep.downloading,
          restoreProgress: 0.3,
        ),
      );

      expect(find.text('Downloading your backup'), findsOneWidget);
      expect(find.text('30%'), findsOneWidget);
      expect(find.text('Get started'), findsNothing);

      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(OnboardingPage), findsOneWidget);
      verifyNever(() => cubit.handleBack());
    });

    testWidgets('the name step after it has its own title', (tester) async {
      await pump(
        tester,
        welcome.copyWith(
          step: OnboardingStep.username,
          username: 'John Doe',
          account: const AuthAccount(id: 'uid-1'),
          hasNoBackup: true,
        ),
      );

      expect(find.text('What should we call you?'), findsOneWidget);
      expect(
        find.text(
          "You're signed in, but there's no backup yet. Let's set up your "
          'profile.',
        ),
        findsOneWidget,
      );
      // Signed in: no account step to count.
      expect(find.text('Step 1 of 2'), findsOneWidget);
    });
  });
}
