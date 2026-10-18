part of 'home_cubit.dart';

enum HomeStatus { initial, loading, success, failure }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required HomeStatus status,
    required String question,
    required Set<UserInterest> selectedInsterest,
    String? answer,
    QuestionFailure? failure,
  }) = _HomeState;

  const HomeState._();

  bool get canSubmit =>
      status != HomeStatus.loading && question.trim().isNotEmpty;
}
