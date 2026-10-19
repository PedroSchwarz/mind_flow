part of 'explain_cubit.dart';

enum ExplainCardStatus { none, saving, saved, failed }

@freezed
abstract class ExplainState with _$ExplainState {
  const factory ExplainState({
    required String phrase,

    /// Written so far; complete once [isDone].
    @Default('') String explanation,
    @Default(false) bool isDone,
    QuestionFailure? failure,
    @Default(ExplainCardStatus.none) ExplainCardStatus cardStatus,
  }) = _ExplainState;

  const ExplainState._();

  bool get canSaveCard =>
      isDone && (cardStatus == .none || cardStatus == .failed);
}
