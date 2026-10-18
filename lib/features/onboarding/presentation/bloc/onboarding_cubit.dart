import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_cubit.freezed.dart';
part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit()
    : super(
        const OnboardingState(
          username: '',
          interests: {},
          step: .username,
          error: null,
          isCompleted: false,
        ),
      );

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

  void selectAllInterests() {
    if (!state.canSelectAll) return;
    emit(state.copyWith(interests: UserInterest.values.toSet(), error: null));
  }

  void handleBack() {
    switch (state.step) {
      case .username:
        return;
      case .interests:
        emit(state.copyWith(step: .username, error: null));
    }
  }

  void handleNext() {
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
        emit(
          state.hasInterests
              ? state.copyWith(isCompleted: true, error: null)
              : state.copyWith(error: .interests),
        );
    }
  }
}
