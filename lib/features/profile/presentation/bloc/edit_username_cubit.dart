import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

part 'edit_username_cubit.freezed.dart';
part 'edit_username_state.dart';

/// Changes the current user's username.
class EditUsernameCubit extends Cubit<EditUsernameState> {
  EditUsernameCubit({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(
        EditUsernameState(
          saved: userRepository.currentUser?.username ?? '',
          username: userRepository.currentUser?.username ?? '',
        ),
      );

  final UserRepository _userRepository;

  /// Stores the raw text; it's trimmed on save so the field and the state
  /// never disagree while typing.
  void usernameChanged(String value) {
    emit(state.copyWith(username: value, error: null));
  }

  Future<void> save() async {
    if (!state.canSave) return;
    if (state.username.trim().isEmpty) {
      emit(state.copyWith(error: .empty));
      return;
    }

    emit(state.copyWith(isSaving: true, error: null));
    try {
      final User user = await _userRepository.update(username: state.username);
      if (isClosed) return;
      emit(
        state.copyWith(
          saved: user.username,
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
