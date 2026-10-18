part of 'home_cubit.dart';

enum HomeStatus { initial, loading, success, failure }

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    required HomeStatus status,
    required String question,
    required User? user,
    UserInterest? selectedInterest,

    /// Most recent conversations for [selectedInterest] (all interests when
    /// it's `null`). `null` until the first rows are read from the database.
    List<Conversation>? history,
    String? answer,
    QuestionFailure? failure,
  }) = _HomeState;

  const HomeState._();

  Set<UserInterest> get userInterests => user?.interests ?? const {};

  bool get canSubmit =>
      status != HomeStatus.loading && question.trim().isNotEmpty;
}
