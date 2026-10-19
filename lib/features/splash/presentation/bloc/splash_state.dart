part of 'splash_cubit.dart';

enum SplashNavigation {
  home,
  onboarding,

  /// A tapped reminder opened the app: straight to the due cards.
  review,
}

@freezed
abstract class SplashState with _$SplashState {
  const factory SplashState({SplashNavigation? navigation}) = _SplashState;
}
