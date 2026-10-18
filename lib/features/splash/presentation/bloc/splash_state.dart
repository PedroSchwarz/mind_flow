part of 'splash_cubit.dart';

enum SplashNavigation { home, onboarding }

@freezed
abstract class SplashState with _$SplashState {
  const factory SplashState({required SplashNavigation? navigation}) =
      _SplashState;
}
