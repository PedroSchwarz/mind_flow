import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_settings.freezed.dart';

/// Whether to be reminded about due cards, and at what local time of day.
@freezed
abstract class ReminderSettings with _$ReminderSettings {
  const factory ReminderSettings({
    @Default(false) bool isEnabled,
    @Default(ReminderSettings.defaultHour) int hour,
    @Default(0) int minute,
  }) = _ReminderSettings;

  /// 7 PM: after work or school, before the evening is over.
  static const int defaultHour = 19;
}
