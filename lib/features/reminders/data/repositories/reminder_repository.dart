import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns the reminder settings: persisted in shared_preferences (they aren't
/// secret) and exposed as a [ValueStream] so the scheduler and the settings
/// page follow every change.
class ReminderRepository {
  ReminderRepository({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const String enabledKey = 'reminders.enabled';
  static const String hourKey = 'reminders.hour';
  static const String minuteKey = 'reminders.minute';

  /// Set once the learner was offered reminders after a quiz, whatever
  /// they answered, so the offer comes only once.
  static const String promptedKey = 'reminders.prompted';

  final SharedPreferencesAsync _preferences;
  final BehaviorSubject<ReminderSettings> _settings = BehaviorSubject.seeded(
    const ReminderSettings(),
  );

  ValueStream<ReminderSettings> get settings => _settings.stream;

  ReminderSettings get currentSettings => _settings.value;

  /// Reads the stored settings; the defaults for whatever was never saved.
  Future<ReminderSettings> load() async {
    const defaults = ReminderSettings();
    final (bool? isEnabled, int? hour, int? minute) = await (
      _preferences.getBool(enabledKey),
      _preferences.getInt(hourKey),
      _preferences.getInt(minuteKey),
    ).wait;
    final settings = ReminderSettings(
      isEnabled: isEnabled ?? defaults.isEnabled,
      hour: hour ?? defaults.hour,
      minute: minute ?? defaults.minute,
    );
    _set(settings);
    return settings;
  }

  Future<void> save(ReminderSettings settings) async {
    await (
      _preferences.setBool(enabledKey, settings.isEnabled),
      _preferences.setInt(hourKey, settings.hour),
      _preferences.setInt(minuteKey, settings.minute),
    ).wait;
    _set(settings);
  }

  /// Whether to offer reminders after a quiz: they're off and were never
  /// offered.
  Future<bool> shouldOffer() async {
    if (currentSettings.isEnabled) return false;
    return !(await _preferences.getBool(promptedKey) ?? false);
  }

  Future<void> markOffered() => _preferences.setBool(promptedKey, true);

  /// Back to the defaults, reminders off and not offered yet.
  Future<void> clear() async {
    await _preferences.clear(
      allowList: {enabledKey, hourKey, minuteKey, promptedKey},
    );
    _set(const ReminderSettings());
  }

  Future<void> dispose() => _settings.close();

  void _set(ReminderSettings settings) {
    if (_settings.isClosed) return;
    _settings.add(settings);
  }
}
