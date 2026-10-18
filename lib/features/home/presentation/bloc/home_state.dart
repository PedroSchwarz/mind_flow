part of 'home_cubit.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeStateInitial;
  const factory HomeState.loading() = HomeStateLoading;
  const factory HomeState.success({required String answer}) = HomeStateSuccess;
  const factory HomeState.failure({required QuestionFailure failure}) =
      HomeStateFailure;
}
