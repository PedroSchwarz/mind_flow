part of 'edit_username_cubit.dart';

enum EditUsernameError { empty, saveFailed }

@freezed
abstract class EditUsernameState with _$EditUsernameState {
  const factory EditUsernameState({
    /// The username as stored; the field is compared against it.
    required String saved,
    required String username,
    @Default(false) bool isSaving,
    @Default(false) bool isSaved,
    EditUsernameError? error,
  }) = _EditUsernameState;

  const EditUsernameState._();

  bool get hasChanges => username.trim() != saved;

  bool get canSave => hasChanges && !isSaving;
}
