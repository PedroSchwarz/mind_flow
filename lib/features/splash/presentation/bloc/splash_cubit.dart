import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_cubit.freezed.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit({
    required UserRepository userRepository,
    Duration minimumDuration = const Duration(seconds: 1),
  }) : _userRepository = userRepository,
       _minimumDuration = minimumDuration,
       super(const SplashState(navigation: null));

  final UserRepository _userRepository;
  final Duration _minimumDuration;

  /// Loads the stored user while the splash stays up for at least
  /// [_minimumDuration], then goes home if onboarding was completed.
  Future<void> load() async {
    final User? user = await _userRepository.load();
    await Future<void>.delayed(_minimumDuration);
    if (isClosed) return;
    emit(state.copyWith(navigation: user == null ? .onboarding : .home));
  }
}
