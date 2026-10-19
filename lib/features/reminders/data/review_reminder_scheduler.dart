import 'dart:async';
import 'dart:developer';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/reminders/domain/review_reminder_plan.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:rxdart/rxdart.dart';

/// Keeps the pending reminders in line with the cards and the settings:
/// every review, new quiz or settings change plans them again, so a reminder
/// never announces cards that were already reviewed.
class ReviewReminderScheduler {
  ReviewReminderScheduler({
    required ReminderRepository reminderRepository,
    required StudyRepository studyRepository,
    required ReviewNotifications notifications,
    AppLocalizations Function()? localizations,
    DateTime Function()? clock,
  }) : _reminderRepository = reminderRepository,
       _studyRepository = studyRepository,
       _notifications = notifications,
       _localizations = localizations ?? _systemLocalizations,
       _clock = clock ?? DateTime.now;

  final ReminderRepository _reminderRepository;
  final StudyRepository _studyRepository;
  final ReviewNotifications _notifications;
  final AppLocalizations Function() _localizations;
  final DateTime Function() _clock;
  StreamSubscription<void>? _subscription;

  void start() {
    _subscription ??=
        Rx.combineLatest2(
              _reminderRepository.settings,
              _studyRepository
                  .watchCards()
                  .map(
                    (cards) => [
                      for (final ReviewCard card in cards) card.schedule.dueAt,
                    ],
                  )
                  // A card's text changing doesn't move any reminder.
                  .distinct(listEquals),
              (settings, dueDates) => (settings: settings, dueDates: dueDates),
            )
            // One at a time: a newer plan never interleaves with an older one.
            .asyncMap((state) => _reschedule(state.settings, state.dueDates))
            .listen(
              null,
              onError: (Object e, StackTrace st) => log(
                "Couldn't schedule the review reminders",
                error: e,
                stackTrace: st,
                name: 'ReviewReminderScheduler',
              ),
            );
  }

  Future<void> _reschedule(ReminderSettings settings, List<DateTime> dueDates) {
    final AppLocalizations l10n = _localizations();
    return _notifications.schedule(
      settings.isEnabled
          ? planReviewReminders(
              dueDates: dueDates,
              now: _clock(),
              hour: settings.hour,
              minute: settings.minute,
            )
          : const [],
      title: l10n.reminderNotificationTitle,
      body: l10n.reminderNotificationBody,
    );
  }

  Future<void> dispose() async => _subscription?.cancel();

  /// The device language when the app supports it, English otherwise.
  static AppLocalizations _systemLocalizations() {
    final Locale locale = PlatformDispatcher.instance.locale;
    final bool isSupported = AppLocalizations.supportedLocales.any(
      (supported) => supported.languageCode == locale.languageCode,
    );
    return lookupAppLocalizations(
      isSupported ? Locale(locale.languageCode) : const Locale('en'),
    );
  }
}
