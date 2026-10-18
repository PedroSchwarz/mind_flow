part of 'edit_interests_cubit.dart';

enum EditInterestsError { empty, saveFailed }

@freezed
abstract class EditInterestsState with _$EditInterestsState {
  const factory EditInterestsState({
    /// The interests as stored; the selection is compared against them.
    required Set<UserInterest> saved,
    required Set<UserInterest> interests,
    @Default(false) bool isSaving,
    @Default(false) bool isSaved,
    EditInterestsError? error,
  }) = _EditInterestsState;

  const EditInterestsState._();

  bool get canSelectAll => interests.length < UserInterest.values.length;

  bool get hasChanges =>
      interests.length != saved.length || !interests.containsAll(saved);

  bool get canSave => hasChanges && !isSaving;
}
