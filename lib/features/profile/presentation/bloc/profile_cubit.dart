import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

/// The current user, as the profile menu shows it.
class ProfileCubit extends Cubit<User?> {
  ProfileCubit({required UserRepository userRepository})
    : _userRepository = userRepository,
      super(userRepository.currentUser);

  final UserRepository _userRepository;
  StreamSubscription<User?>? _userSubscription;

  /// Follows the user, so edits made on the sub-pages show up here.
  void load() {
    _userSubscription ??= _userRepository.user.listen(emit);
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    return super.close();
  }
}
