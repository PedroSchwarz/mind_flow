import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';

part 'reminder_settings_cubit.freezed.dart';
part 'reminder_settings_state.dart';

/// Turns the review reminders on or off and picks their time. Scheduling
/// follows on its own: the scheduler watches the same settings.
class ReminderSettingsCubit extends Cubit<ReminderSettingsState> {
  ReminderSettingsCubit({
    required ReminderRepository reminderRepository,
    required ReviewNotifications notifications,
  }) : _reminderRepository = reminderRepository,
       _notifications = notifications,
       super(
         ReminderSettingsState(settings: reminderRepository.currentSettings),
       );

  final ReminderRepository _reminderRepository;
  final ReviewNotifications _notifications;
  StreamSubscription<ReminderSettings>? _settingsSubscription;

  void load() {
    _settingsSubscription ??= _reminderRepository.settings.listen(
      (settings) => emit(state.copyWith(settings: settings)),
      onError: addError,
    );
  }

  /// Turning them on asks for permission first; without it they stay off.
  Future<void> setEnabled({required bool isEnabled}) async {
    if (state.isBusy) return;
    emit(state.copyWith(status: .saving));
    if (isEnabled && !await _notifications.requestPermission()) {
      if (isClosed) return;
      emit(state.copyWith(status: .permissionDenied));
      return;
    }
    await _save(state.settings.copyWith(isEnabled: isEnabled));
  }

  Future<void> setTime({required int hour, required int minute}) async {
    if (state.isBusy) return;
    emit(state.copyWith(status: .saving));
    await _save(state.settings.copyWith(hour: hour, minute: minute));
  }

  Future<void> _save(ReminderSettings settings) async {
    try {
      await _reminderRepository.save(settings);
      if (isClosed) return;
      emit(state.copyWith(settings: settings, status: .idle));
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .saveFailed));
    }
  }

  @override
  Future<void> close() async {
    await _settingsSubscription?.cancel();
    return super.close();
  }
}
