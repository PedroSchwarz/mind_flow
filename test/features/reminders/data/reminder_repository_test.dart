import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockPreferences extends Mock implements SharedPreferencesAsync {}

void main() {
  late _MockPreferences preferences;
  late ReminderRepository repository;

  setUp(() {
    preferences = _MockPreferences();
    repository = ReminderRepository(preferences: preferences);
    when(() => preferences.setBool(any(), any())).thenAnswer((_) async {});
    when(() => preferences.setInt(any(), any())).thenAnswer((_) async {});
    when(
      () => preferences.clear(allowList: any(named: 'allowList')),
    ).thenAnswer((_) async {});
  });

  tearDown(() => repository.dispose());

  void stored({bool? isEnabled, int? hour, int? minute}) {
    when(
      () => preferences.getBool(ReminderRepository.enabledKey),
    ).thenAnswer((_) async => isEnabled);
    when(
      () => preferences.getInt(ReminderRepository.hourKey),
    ).thenAnswer((_) async => hour);
    when(
      () => preferences.getInt(ReminderRepository.minuteKey),
    ).thenAnswer((_) async => minute);
  }

  test('loads the defaults when nothing was saved', () async {
    stored();

    expect(await repository.load(), const ReminderSettings());
    expect(repository.currentSettings.isEnabled, isFalse);
  });

  test('loads and publishes the stored settings', () async {
    stored(isEnabled: true, hour: 8, minute: 30);
    const expected = ReminderSettings(isEnabled: true, hour: 8, minute: 30);

    expect(await repository.load(), expected);
    expect(repository.settings.value, expected);
  });

  test('save writes every field and publishes them', () async {
    const settings = ReminderSettings(isEnabled: true, hour: 21, minute: 15);

    await repository.save(settings);

    verify(() => preferences.setBool(ReminderRepository.enabledKey, true));
    verify(() => preferences.setInt(ReminderRepository.hourKey, 21));
    verify(() => preferences.setInt(ReminderRepository.minuteKey, 15));
    expect(repository.currentSettings, settings);
  });

  test('clear removes only its keys and turns reminders off', () async {
    await repository.save(const ReminderSettings(isEnabled: true));

    await repository.clear();

    verify(
      () => preferences.clear(
        allowList: {
          ReminderRepository.enabledKey,
          ReminderRepository.hourKey,
          ReminderRepository.minuteKey,
          ReminderRepository.promptedKey,
        },
      ),
    );
    expect(repository.currentSettings, const ReminderSettings());
  });

  group('offering reminders after a quiz', () {
    test('offers them once, while they are off', () async {
      when(
        () => preferences.getBool(ReminderRepository.promptedKey),
      ).thenAnswer((_) async => null);
      expect(await repository.shouldOffer(), isTrue);

      await repository.markOffered();
      verify(
        () => preferences.setBool(ReminderRepository.promptedKey, true),
      );

      when(
        () => preferences.getBool(ReminderRepository.promptedKey),
      ).thenAnswer((_) async => true);
      expect(await repository.shouldOffer(), isFalse);
    });

    test('never offers them when they are already on', () async {
      await repository.save(const ReminderSettings(isEnabled: true));

      expect(await repository.shouldOffer(), isFalse);
      verifyNever(() => preferences.getBool(ReminderRepository.promptedKey));
    });
  });
}
