import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(
        const OnboardingState(
          username: '',
          interests: {},
          step: .username,
          isSaving: false,
          isCompleted: false,
        ),
      );

  final UserRepository _userRepository;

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
    if (state.isSaving) return;

    switch (state.step) {
      case .username:
        return;
      case .interests:
        emit(state.copyWith(step: .username, error: null));
    }
  }

  Future<void> handleNext() async {
    if (state.isSaving) return;

    switch (state.step) {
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
        await _save();
    }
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
