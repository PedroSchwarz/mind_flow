import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mocktail/mocktail.dart';

class _MockUserRepository extends Mock implements UserRepository {}

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockBackupRepository extends Mock implements BackupRepository {}

void main() {
  const initial = OnboardingState(
    username: '',
    interests: {},
    step: OnboardingStep.username,
    isSaving: false,
    isCompleted: false,
    signInMethods: [],
  );

  late _MockUserRepository repository;
  late _MockAuthRepository auth;
  late _MockBackupRepository backups;

  setUpAll(() => registerFallbackValue(SignInMethod.google));

  setUp(() {
    repository = _MockUserRepository();
    auth = _MockAuthRepository();
    backups = _MockBackupRepository();
    // No accounts on this device unless a test offers some.
    when(() => auth.methods).thenReturn(const []);
    when(() => auth.currentAccount).thenReturn(null);
  });

  OnboardingCubit buildCubit() => OnboardingCubit(
    userRepository: repository,
    authRepository: auth,
    backupRepository: backups,
  );

  test('initial state is the empty username step', () {
    expect(buildCubit().state, initial);
  });

  group('updateUsername', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'stores the raw text and clears the error',
      build: buildCubit,
      seed: () => initial.copyWith(error: OnboardingFormError.username),
      act: (cubit) => cubit.updateUsername('John '),
      expect: () => [initial.copyWith(username: 'John ')],
    );
  });

  group('toggleInterest', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'adds and then removes an interest',
      build: buildCubit,
      act: (cubit) => cubit
        ..toggleInterest(UserInterest.music)
        ..toggleInterest(UserInterest.music),
      expect: () => [
        initial.copyWith(interests: {UserInterest.music}),
        initial,
      ],
    );
  });

  group('selectAllInterests', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'selects every interest',
      build: buildCubit,
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => [
        initial.copyWith(interests: UserInterest.builtIns.toSet()),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing when everything is already selected',
      build: buildCubit,
      seed: () => initial.copyWith(interests: UserInterest.builtIns.toSet()),
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'keeps what was picked and adds the rest',
      build: buildCubit,
      seed: () => initial.copyWith(interests: {const UserInterest('chess')}),
      act: (cubit) => cubit.selectAllInterests(UserInterest.builtIns),
      expect: () => [
        initial.copyWith(
          interests: {const UserInterest('chess'), ...UserInterest.builtIns},
        ),
      ],
    );
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'forgets a deleted topic',
    build: buildCubit,
    seed: () => initial.copyWith(
      interests: {UserInterest.food, const UserInterest('chess')},
    ),
    act: (cubit) => cubit.forgetInterest(const UserInterest('chess')),
    expect: () => [
      initial.copyWith(interests: {UserInterest.food}),
    ],
  );

  group('handleNext', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'flags a blank username',
      build: buildCubit,
      seed: () => initial.copyWith(username: '   '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: '   ', error: OnboardingFormError.username),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'trims the username and moves to interests in a single emit',
      build: buildCubit,
      seed: () => initial.copyWith(username: ' John '),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(username: 'John', step: OnboardingStep.interests),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'flags missing interests',
      build: buildCubit,
      seed: () => initial.copyWith(step: OnboardingStep.interests),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        initial.copyWith(
          step: OnboardingStep.interests,
          error: OnboardingFormError.interests,
        ),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'saves the user and completes',
      setUp: () {
        when(
          () => repository.create(
            username: 'John',
            interests: {UserInterest.food},
          ),
        ).thenAnswer(
          (_) async => const User(
            id: 'id-1',
            username: 'John',
            interests: {UserInterest.food},
          ),
        );
      },
      build: buildCubit,
      seed: () => initial.copyWith(
        username: 'John',
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () {
        final OnboardingState ready = initial.copyWith(
          username: 'John',
          step: OnboardingStep.interests,
          interests: {UserInterest.food},
        );
        return [
          ready.copyWith(isSaving: true),
          ready.copyWith(isCompleted: true),
        ];
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'reports a failed save and stays on the step',
      setUp: () {
        when(
          () => repository.create(
            username: any(named: 'username'),
            interests: any(named: 'interests'),
          ),
        ).thenThrow(PlatformException(code: 'failed'));
      },
      build: buildCubit,
      seed: () => initial.copyWith(
        username: 'John',
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () {
        final OnboardingState ready = initial.copyWith(
          username: 'John',
          step: OnboardingStep.interests,
          interests: {UserInterest.food},
        );
        return [
          ready.copyWith(isSaving: true),
          ready.copyWith(error: OnboardingFormError.saveFailed),
        ];
      },
      errors: () => [isA<PlatformException>()],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'ignores next while saving',
      build: buildCubit,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        interests: {UserInterest.food},
        isSaving: true,
      ),
      act: (cubit) => cubit.handleNext(),
      expect: () => const <OnboardingState>[],
    );
  });

  group('handleBack', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'does nothing on the first step',
      build: buildCubit,
      act: (cubit) => cubit.handleBack(),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'returns to the username step and clears the error',
      build: buildCubit,
      seed: () => initial.copyWith(
        step: OnboardingStep.interests,
        error: OnboardingFormError.interests,
      ),
      act: (cubit) => cubit.handleBack(),
      expect: () => [initial],
    );
  });

  group('with accounts on offer', () {
    const List<SignInMethod> methods = [
      SignInMethod.apple,
      SignInMethod.google,
    ];
    final OnboardingState interests = initial.copyWith(
      username: 'John',
      step: OnboardingStep.interests,
      interests: {UserInterest.food},
      signInMethods: methods,
    );
    final OnboardingState account = interests.copyWith(
      step: OnboardingStep.account,
    );

    setUp(() {
      when(() => auth.methods).thenReturn(methods);
      when(
        () =>
            repository.create(username: 'John', interests: {UserInterest.food}),
      ).thenAnswer(
        (_) async => const User(
          id: 'id-1',
          username: 'John',
          interests: {UserInterest.food},
        ),
      );
    });

    test('there are three steps, after a welcome', () {
      final OnboardingState state = buildCubit().state;

      expect(state.step, OnboardingStep.welcome);
      expect(state.steps, hasLength(3));
    });

    blocTest<OnboardingCubit, OnboardingState>(
      'interests move on to the account step without saving',
      build: buildCubit,
      seed: () => interests,
      act: (cubit) => cubit.handleNext(),
      expect: () => [account],
      verify: (_) => verifyNever(
        () => repository.create(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      ),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'skipping saves the user without signing in',
      build: buildCubit,
      seed: () => account,
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        account.copyWith(isSaving: true),
        account.copyWith(isCompleted: true),
      ],
      verify: (_) => verifyNever(() => auth.signIn(any())),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in saves the user and completes',
      setUp: () => when(() => auth.signIn(SignInMethod.apple)).thenAnswer(
        (_) async => const AuthAccount(id: 'uid-1', email: 'john@icloud.com'),
      ),
      build: buildCubit,
      seed: () => account,
      act: (cubit) => cubit.signIn(SignInMethod.apple),
      expect: () {
        final OnboardingState signedIn = account.copyWith(
          account: const AuthAccount(id: 'uid-1', email: 'john@icloud.com'),
        );
        return [
          account.copyWith(signingInWith: SignInMethod.apple),
          signedIn,
          signedIn.copyWith(isSaving: true),
          signedIn.copyWith(isCompleted: true),
        ];
      },
      // Not here: the profile was just made.
      verify: (_) => verifyNever(backups.lastBackup),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'backing out of signing in stays on the step',
      setUp: () => when(
        () => auth.signIn(SignInMethod.google),
      ).thenAnswer((_) async => null),
      build: buildCubit,
      seed: () => account,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      expect: () => [
        account.copyWith(signingInWith: SignInMethod.google),
        account,
      ],
      verify: (_) => verifyNever(
        () => repository.create(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      ),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a failed sign-in says why and stays on the step',
      setUp: () => when(
        () => auth.signIn(SignInMethod.google),
      ).thenThrow(const SignInException(SignInFailure.network)),
      build: buildCubit,
      seed: () => account,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      expect: () => [
        account.copyWith(signingInWith: SignInMethod.google),
        account.copyWith(
          signInFailure: SignInFailure.network,
          error: OnboardingFormError.signInFailed,
        ),
      ],
      errors: () => [isA<SignInException>()],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'ignores another sign-in while one is going',
      build: buildCubit,
      seed: () => account.copyWith(signingInWith: SignInMethod.apple),
      act: (cubit) => cubit.signIn(SignInMethod.google),
      expect: () => const <OnboardingState>[],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'back returns to the interests',
      build: buildCubit,
      seed: () => account,
      act: (cubit) => cubit.handleBack(),
      expect: () => [interests],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'once signed in, the interests finish without the account step',
      build: buildCubit,
      seed: () => interests.copyWith(account: const AuthAccount(id: 'uid-1')),
      act: (cubit) => cubit.handleNext(),
      expect: () => [
        interests.copyWith(
          account: const AuthAccount(id: 'uid-1'),
          isSaving: true,
        ),
        interests.copyWith(
          account: const AuthAccount(id: 'uid-1'),
          isCompleted: true,
        ),
      ],
    );
  });

  group('on the welcome', () {
    const List<SignInMethod> methods = [
      SignInMethod.apple,
      SignInMethod.google,
    ];
    const john = AuthAccount(id: 'uid-1', name: 'John Doe');
    final OnboardingState welcome = initial.copyWith(
      step: OnboardingStep.welcome,
      signInMethods: methods,
    );
    final OnboardingState signedIn = welcome.copyWith(account: john);
    final OnboardingState restoring = signedIn.copyWith(isRestoring: true);
    final backup = BackupInfo(updatedAt: DateTime(2026, 10, 24));
    const restoredUser = User(
      id: 'id-1',
      username: 'John',
      interests: {UserInterest.music},
    );

    setUp(() {
      when(() => auth.methods).thenReturn(methods);
      when(
        () => auth.signIn(SignInMethod.google),
      ).thenAnswer((_) async => john);
      when(backups.lastBackup).thenAnswer((_) async => backup);
      when(
        () => backups.restore(onProgress: any(named: 'onProgress')),
      ).thenAnswer((invocation) async {
        final onProgress =
            invocation.namedArguments[#onProgress]! as BackupProgressCallback;
        onProgress(BackupStep.downloading, 0.5);
        onProgress(BackupStep.restoring, null);
      });
      // The restore brings the profile back.
      when(() => repository.currentUser).thenReturn(restoredUser);
    });

    blocTest<OnboardingCubit, OnboardingState>(
      'get started goes on to the name',
      build: buildCubit,
      act: (cubit) => cubit.handleNext(),
      expect: () => [welcome.copyWith(step: OnboardingStep.username)],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'back from the name returns to it',
      build: buildCubit,
      seed: () => welcome.copyWith(step: OnboardingStep.username),
      act: (cubit) => cubit.handleBack(),
      expect: () => [welcome],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in restores the backup and skips the rest',
      build: buildCubit,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      expect: () => [
        welcome.copyWith(signingInWith: SignInMethod.google),
        signedIn,
        restoring,
        restoring.copyWith(
          restoreStep: BackupStep.downloading,
          restoreProgress: 0.5,
        ),
        restoring.copyWith(restoreStep: BackupStep.restoring),
        restoring.copyWith(
          restoreStep: BackupStep.restoring,
          isRestoring: false,
          isCompleted: true,
        ),
      ],
      verify: (_) => verifyNever(
        () => repository.create(
          username: any(named: 'username'),
          interests: any(named: 'interests'),
        ),
      ),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'without a backup, sets up a profile named after the account',
      setUp: () => when(backups.lastBackup).thenAnswer((_) async => null),
      build: buildCubit,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      skip: 3,
      expect: () => [
        signedIn.copyWith(
          step: OnboardingStep.username,
          username: 'John Doe',
          hasNoBackup: true,
        ),
      ],
      verify: (cubit) {
        // Signed in already: no account step at the end.
        expect(cubit.state.steps, [
          OnboardingStep.username,
          OnboardingStep.interests,
        ]);
        verifyNever(
          () => backups.restore(onProgress: any(named: 'onProgress')),
        );
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a backup without a profile sets one up, with the data back',
      setUp: () => when(() => repository.currentUser).thenReturn(null),
      build: buildCubit,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.username);
        expect(cubit.state.hasNoBackup, isFalse);
        expect(cubit.state.isCompleted, isFalse);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a failed restore says why and can be tried again',
      setUp: () => when(
        () => backups.restore(onProgress: any(named: 'onProgress')),
      ).thenThrow(const BackupException(BackupFailure.network)),
      build: buildCubit,
      act: (cubit) => cubit.signIn(SignInMethod.google),
      skip: 2,
      expect: () => [
        restoring,
        signedIn.copyWith(
          restoreFailure: BackupFailure.network,
          error: OnboardingFormError.restoreFailed,
        ),
      ],
      errors: () => [isA<BackupException>()],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signed in from before, restores without signing in again',
      setUp: () => when(() => auth.currentAccount).thenReturn(john),
      build: buildCubit,
      act: (cubit) => cubit.restore(),
      verify: (cubit) {
        expect(cubit.state.isCompleted, isTrue);
        verifyNever(() => auth.signIn(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'restoring needs an account',
      build: buildCubit,
      act: (cubit) => cubit.restore(),
      expect: () => const <OnboardingState>[],
    );
  });
}
