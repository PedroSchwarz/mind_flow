part of 'reminder_settings_cubit.dart';

/// What the last change is doing or how it ended. Every change moves through
/// [saving], so the page reacts to each outcome once.
enum ReminderSettingsStatus { idle, saving, permissionDenied, saveFailed }

@freezed
abstract class ReminderSettingsState with _$ReminderSettingsState {
  const factory ReminderSettingsState({
    required ReminderSettings settings,
    @Default(ReminderSettingsStatus.idle) ReminderSettingsStatus status,
  }) = _ReminderSettingsState;

  const ReminderSettingsState._();

  bool get isBusy => status == .saving;
}
