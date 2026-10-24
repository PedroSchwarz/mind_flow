import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/data/repositories/backup_repository.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

/// The learner's name, their interests, then, where accounts are offered,
/// signing in with Google or Apple or skipping it.
///
/// Where accounts are offered, a welcome comes first: signing in there
/// brings the account's backup back and skips the rest.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({
    required UserRepository userRepository,
    required AuthRepository authRepository,
    required BackupRepository backupRepository,
  }) : _userRepository = userRepository,
       _authRepository = authRepository,
       _backupRepository = backupRepository,
       super(
         OnboardingState(
           username: '',
           interests: const {},
           step: authRepository.methods.isEmpty ? .username : .welcome,
           isSaving: false,
           isCompleted: false,
           signInMethods: authRepository.methods,
           // Still signed in from before (Firebase keeps the session
           // through a reinstall on iOS): the welcome offers the restore.
           account: authRepository.currentAccount,
         ),
       );

  final UserRepository _userRepository;
  final AuthRepository _authRepository;
  final BackupRepository _backupRepository;

  /// Stores the raw text; it's trimmed when the step is submitted so the
  /// field and the state never disagree while typing.
  void updateUsername(String value) {
    emit(state.copyWith(username: value, error: null));
  }

  void toggleInterest(UserInterest interest) {
    final Set<UserInterest> interests = state.interests;

    emit(
      state.copyWith(
        interests: interests.contains(interest)
            ? interests.difference({interest})
            : interests.union({interest}),
        error: null,
      ),
    );
  }

  /// Picks every one of [all], the topics there are.
  void selectAllInterests(List<UserInterest> all) {
    if (state.interests.containsAll(all)) return;
    emit(
      state.copyWith(
        interests: state.interests.union(all.toSet()),
        error: null,
      ),
    );
  }

  /// Drops [interest], whose topic was deleted, from the selection.
  void forgetInterest(UserInterest interest) {
    emit(state.copyWith(interests: state.interests.difference({interest})));
  }

  void handleBack() {
    if (state.isBusy) return;

    switch (state.step) {
      case .welcome:
        return;
      case .username:
        if (state.hasWelcome) {
          emit(state.copyWith(step: .welcome, error: null));
        }
      case .interests:
        emit(state.copyWith(step: .username, error: null));
      case .account:
        emit(state.copyWith(step: .interests, error: null));
    }
  }

  /// On the account step, skips signing in.
  Future<void> handleNext() async {
    if (state.isBusy) return;

    switch (state.step) {
      case .welcome:
        emit(state.copyWith(step: .username, error: null));
      case .username:
        emit(
          state.isUsernameValid
              ? state.copyWith(
                  username: state.username.trim(),
                  step: .interests,
                  error: null,
                )
              : state.copyWith(error: .username),
        );
      case .interests:
        if (!state.hasInterests) {
          emit(state.copyWith(error: .interests));
          return;
        }
        // No account step to go to once signed in.
        if (!state.steps.contains(OnboardingStep.account)) {
          await _save();
        } else {
          emit(state.copyWith(step: .account, error: null));
        }
      case .account:
        await _save();
    }
  }

  /// Signs in with [method]. On the welcome, then brings the account's
  /// backup back; on the account step, finishes. Backing out of it stays on
  /// the step, to pick another way or skip.
  Future<void> signIn(SignInMethod method) async {
    if (state.isBusy) return;
    emit(
      state.copyWith(signingInWith: method, signInFailure: null, error: null),
    );
    try {
      final AuthAccount? account = await _authRepository.signIn(method);
      if (isClosed) return;
      emit(
        state.copyWith(signingInWith: null, account: account ?? state.account),
      );
      if (account == null) return;
      if (state.step == .welcome) {
        await _restore();
      } else {
        await _save();
      }
    } on SignInException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(
        state.copyWith(
          signingInWith: null,
          signInFailure: e.failure,
          error: .signInFailed,
        ),
      );
    }
  }

  /// Brings the signed-in account's backup back, again after a failure.
  Future<void> restore() async {
    if (state.isBusy || state.account == null) return;
    await _restore();
  }

  /// With a backup, restores it and finishes: the profile comes with it.
  /// Without one, goes on to set up a profile, named after the account.
  Future<void> _restore() async {
    emit(
      state.copyWith(
        isRestoring: true,
        restoreStep: null,
        restoreProgress: null,
        restoreFailure: null,
        error: null,
      ),
    );
    try {
      final BackupInfo? backup = await _backupRepository.lastBackup();
      if (isClosed) return;
      if (backup != null) {
        await _backupRepository.restore(onProgress: _onRestoreProgress);
        if (isClosed) return;
        // A backup from before profiles were backed up has none: set one
        // up, with the data already back.
        if (_userRepository.currentUser != null) {
          emit(state.copyWith(isRestoring: false, isCompleted: true));
          return;
        }
      }
      emit(
        state.copyWith(
          isRestoring: false,
          hasNoBackup: backup == null,
          step: .username,
          username: state.username.isEmpty
              ? state.account?.name?.trim() ?? ''
              : state.username,
        ),
      );
    } on BackupException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(
        state.copyWith(
          isRestoring: false,
          restoreFailure: e.failure,
          error: .restoreFailed,
        ),
      );
    } on Object catch (e, st) {
      // The database refused the rows; it's unchanged.
      addError(e, st);
      if (isClosed) return;
      emit(
        state.copyWith(
          isRestoring: false,
          restoreFailure: .unknown,
          error: .restoreFailed,
        ),
      );
    }
  }

  /// In whole percents, like the account page's.
  void _onRestoreProgress(BackupStep step, double? progress) {
    if (isClosed) return;
    emit(
      state.copyWith(
        restoreStep: step,
        restoreProgress: progress == null
            ? null
            : (progress * 100).floor() / 100,
      ),
    );
  }

  Future<void> _save() async {
    emit(state.copyWith(isSaving: true, error: null));

    try {
      await _userRepository.create(
        username: state.username,
        interests: state.interests,
      );
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, isCompleted: true));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, error: .saveFailed));
    }
  }
}
