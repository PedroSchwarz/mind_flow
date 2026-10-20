import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'edit_interests_cubit.freezed.dart';
part 'edit_interests_state.dart';

/// Changes the current user's interests.
class EditInterestsCubit extends Cubit<EditInterestsState> {
  EditInterestsCubit({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(
        EditInterestsState(
          saved: userRepository.currentUser?.interests ?? const {},
          interests: userRepository.currentUser?.interests ?? const {},
        ),
      );

  final UserRepository _userRepository;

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
    emit(
      state.copyWith(
        interests: state.interests.difference({interest}),
        saved: state.saved.difference({interest}),
      ),
    );
  }

  Future<void> save() async {
    if (!state.canSave) return;
    if (state.interests.isEmpty) {
      emit(state.copyWith(error: .empty));
      return;
    }

    emit(state.copyWith(isSaving: true, error: null));
    try {
      final User user = await _userRepository.update(
        interests: state.interests,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          saved: user.interests,
          interests: user.interests,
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
