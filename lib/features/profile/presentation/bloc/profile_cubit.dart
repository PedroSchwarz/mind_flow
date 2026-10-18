import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_cubit.freezed.dart';
part 'profile_state.dart';

/// Edits the current user's username and interests.
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(
        ProfileState(
          user: userRepository.currentUser,
          username: userRepository.currentUser?.username ?? '',
          interests: userRepository.currentUser?.interests ?? const {},
          isSaving: false,
          isSaved: false,
        ),
      );

  final UserRepository _userRepository;

  /// Stores the raw text; it's trimmed on save so the field and the state
  /// never disagree while typing.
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

  Future<void> save() async {
    if (!state.canSave) return;
    if (state.username.trim().isEmpty) {
      emit(state.copyWith(error: .username));
      return;
    }
    if (state.interests.isEmpty) {
      emit(state.copyWith(error: .interests));
      return;
    }

    emit(state.copyWith(isSaving: true, error: null));
    try {
      final User user = await _userRepository.update(
        username: state.username,
        interests: state.interests,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          user: user,
          username: user.username,
          isSaving: false,
          isSaved: true,
        ),
      );
    } on Object catch (e, st) {
      // StateError too: there's no user to update.
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isSaving: false, error: .saveFailed));
    }
  }
}
