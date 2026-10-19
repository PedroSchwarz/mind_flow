part of 'path_cubit.dart';

@freezed
abstract class PathState with _$PathState {
  const factory PathState({
    /// The path was read (or just planned); [path] is `null` after that only
    /// when it no longer exists.
    @Default(false) bool isLoaded,
    LearningPath? path,

    /// Being planned by the model.
    @Default(false) bool isCreating,

    /// Why planning failed; cleared by a retry.
    QuestionFailure? failure,

    /// Deleted from this page: it's on its way out.
    @Default(false) bool isDeleted,
  }) = _PathState;
}
