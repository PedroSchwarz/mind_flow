import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'splash_cubit.freezed.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState(navigation: null));

  Future<void> load() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (isClosed) return;
    emit(state.copyWith(navigation: .onboarding));
  }
}
