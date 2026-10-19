import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/reminders/presentation/bloc/reminder_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockReminderRepository extends Mock implements ReminderRepository {}

class _MockReviewNotifications extends Mock implements ReviewNotifications {}

void main() {
  const off = ReminderSettings();
  const on = ReminderSettings(isEnabled: true);

  late _MockReminderRepository repository;
  late _MockReviewNotifications notifications;
  late BehaviorSubject<ReminderSettings> settings;

  setUpAll(() => registerFallbackValue(off));

  setUp(() {
    repository = _MockReminderRepository();
    notifications = _MockReviewNotifications();
    settings = BehaviorSubject.seeded(off);
    when(() => repository.currentSettings).thenAnswer((_) => settings.value);
    when(() => repository.settings).thenAnswer((_) => settings.stream);
    when(() => repository.save(any())).thenAnswer((_) async {});
    when(() => notifications.requestPermission()).thenAnswer((_) async => true);
  });

  tearDown(() => settings.close());

  ReminderSettingsCubit build() => ReminderSettingsCubit(
    reminderRepository: repository,
    notifications: notifications,
  );

  test('starts with the current settings', () {
    expect(build().state, const ReminderSettingsState(settings: off));
  });

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'follows the settings after load',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      settings.add(on);
    },
    expect: () => const [
      ReminderSettingsState(settings: off),
      ReminderSettingsState(settings: on),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'turning on asks for permission, then saves',
    build: build,
    act: (cubit) => cubit.setEnabled(isEnabled: true),
    expect: () => const [
      ReminderSettingsState(
        settings: off,
        status: ReminderSettingsStatus.saving,
      ),
      ReminderSettingsState(settings: on),
    ],
    verify: (_) => verifyInOrder([
      () => notifications.requestPermission(),
      () => repository.save(on),
    ]),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'stays off when permission is denied',
    setUp: () => when(
      () => notifications.requestPermission(),
    ).thenAnswer((_) async => false),
    build: build,
    act: (cubit) => cubit.setEnabled(isEnabled: true),
    expect: () => const [
      ReminderSettingsState(
        settings: off,
        status: ReminderSettingsStatus.saving,
      ),
      ReminderSettingsState(
        settings: off,
        status: ReminderSettingsStatus.permissionDenied,
      ),
    ],
    verify: (_) => verifyNever(() => repository.save(any())),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'turning off saves without asking',
    build: build,
    seed: () => const ReminderSettingsState(settings: on),
    act: (cubit) => cubit.setEnabled(isEnabled: false),
    expect: () => const [
      ReminderSettingsState(
        settings: on,
        status: ReminderSettingsStatus.saving,
      ),
      ReminderSettingsState(settings: off),
    ],
    verify: (_) => verifyNever(() => notifications.requestPermission()),
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'setTime saves the new time',
    build: build,
    seed: () => const ReminderSettingsState(settings: on),
    act: (cubit) => cubit.setTime(hour: 8, minute: 30),
    expect: () => [
      const ReminderSettingsState(
        settings: on,
        status: ReminderSettingsStatus.saving,
      ),
      ReminderSettingsState(settings: on.copyWith(hour: 8, minute: 30)),
    ],
  );

  blocTest<ReminderSettingsCubit, ReminderSettingsState>(
    'reports a failed save and keeps the old settings',
    setUp: () =>
        when(() => repository.save(any())).thenThrow(Exception('disk full')),
    build: build,
    seed: () => const ReminderSettingsState(settings: on),
    act: (cubit) => cubit.setTime(hour: 8, minute: 30),
    expect: () => const [
      ReminderSettingsState(
        settings: on,
        status: ReminderSettingsStatus.saving,
      ),
      ReminderSettingsState(
        settings: on,
        status: ReminderSettingsStatus.saveFailed,
      ),
    ],
    errors: () => [isA<Exception>()],
  );
}
