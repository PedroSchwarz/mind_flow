part of 'home_cubit.dart';

enum HomeStatus { initial, loading, success, failure }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required HomeStatus status,
    required String question,
    required User? user,
    required Set<UserInterest> selectedInterests,
    String? answer,
    QuestionFailure? failure,
  }) = _HomeState;

  const HomeState._();

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  bool get canSubmit =>
      status != HomeStatus.loading && question.trim().isNotEmpty;
}
