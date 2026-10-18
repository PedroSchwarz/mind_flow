part of 'profile_cubit.dart';

enum ProfileFormError { username, interests, saveFailed }

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    /// The user as stored; the form is compared against it.
    required User? user,
    required String username,
    required Set<UserInterest> interests,
    required bool isSaving,
    required bool isSaved,
    ProfileFormError? error,
  }) = _ProfileState;

  const ProfileState._();

  bool get canSelectAll => interests.length < UserInterest.values.length;

  bool get hasChanges {
    final Set<UserInterest> saved = user?.interests ?? const {};
    return username.trim() != user?.username ||
        interests.length != saved.length ||
        !interests.containsAll(saved);
  }

  bool get canSave => hasChanges && !isSaving;
}
