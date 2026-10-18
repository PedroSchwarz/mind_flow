import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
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
        ),
      );

  void updateUsername(String value) {
    emit(state.copyWith(username: value.trim(), error: null));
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
    emit(state.copyWith(interests: Set.from(UserInterest.values), error: null));
  }

  void handleBack() {
    emit(state.copyWith(error: null));

    switch (state.step) {
      case .username:
        break;
      case .interests:
        emit(state.copyWith(step: .username));
    }
  }

  void handleNext() {
    emit(state.copyWith(error: null));

    switch (state.step) {
      case .username:
        if (state.username.isEmpty) {
          emit(state.copyWith(error: .username));
        } else {
          emit(state.copyWith(step: .interests));
        }
      case .interests:
        if (state.interests.isEmpty) {
          emit(state.copyWith(error: .interests));
        } else {
          break;
        }
    }
  }
}
