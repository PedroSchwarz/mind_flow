import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

part 'splash_cubit.freezed.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit({
    required UserRepository userRepository,
    required ReviewNotifications notifications,
    Duration minimumDuration = defaultMinimumDuration,
  }) : _userRepository = userRepository,
       _notifications = notifications,
       _minimumDuration = minimumDuration,
       super(const SplashState());

  /// The splash intro takes 1.4 s; holding a little longer lets the finished
  /// logo register before the next page.
  static const Duration defaultMinimumDuration = Duration(milliseconds: 1800);

  final UserRepository _userRepository;
  final ReviewNotifications _notifications;
  final Duration _minimumDuration;

  /// Loads the stored user while the splash stays up for at least
  /// [_minimumDuration], then goes home if onboarding was completed, or to
  /// the review when a reminder opened the app. Both run together, so a slow
  /// load doesn't add to the wait.
  Future<void> load() async {
    final (User? user, _) = await (
      _userRepository.load(),
      Future<void>.delayed(_minimumDuration),
    ).wait;
    if (isClosed) return;
    // Taken even without a user, so it can't fire on a later visit.
    final bool fromReminder = _notifications.takeLaunchedFromReminder();
    emit(
      state.copyWith(
        navigation: switch (user) {
          null => .onboarding,
          _ when fromReminder => .review,
          _ => .home,
        },
      ),
    );
  }
}
