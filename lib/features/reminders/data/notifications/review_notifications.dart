import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:mindflow/features/reminders/domain/review_reminder_plan.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// The review reminders as the OS sees them: permission, scheduling and taps.
///
/// Only Android, iOS and macOS can schedule notifications; elsewhere
/// [isSupported] is false and every call does nothing.
class ReviewNotifications {
  ReviewNotifications({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Marks our notifications, so a tap on anything else is ignored.
  static const String reviewPayload = 'review';

  static const AndroidNotificationDetails _androidDetails =
      AndroidNotificationDetails(
        'review_reminders',
        'Review reminders',
        channelDescription: 'A daily reminder when cards are due',
      );

  final FlutterLocalNotificationsPlugin _plugin;
  final StreamController<void> _taps = StreamController.broadcast();
  bool _launchedFromReminder = false;

  bool get isSupported =>
      !kIsWeb &&
      switch (defaultTargetPlatform) {
        .android || .iOS || .macOS => true,
        _ => false,
      };

  /// Every tap on a reminder while the app is running.
  Stream<void> get taps => _taps.stream;

  /// Must complete before scheduling. Called once while configuring
  /// dependencies.
  Future<void> init() async {
    if (!isSupported) return;

    tz.initializeTimeZones();
    try {
      final TimezoneInfo zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } on Object catch (e, st) {
      // Stays on UTC: reminders still fire, at the wrong hour, instead of
      // the app failing to start.
      log(
        'Unknown local time zone',
        error: e,
        stackTrace: st,
        name: 'ReviewNotifications',
      );
    }

    // No permission prompt here: it's asked when reminders are turned on.
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        // The launcher icon's foreground: Android draws it as a silhouette.
        android: AndroidInitializationSettings('ic_launcher_foreground'),
        iOS: darwin,
        macOS: darwin,
      ),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == reviewPayload) _taps.add(null);
      },
    );

    final NotificationAppLaunchDetails? launch = await _plugin
        .getNotificationAppLaunchDetails();
    _launchedFromReminder =
        (launch?.didNotificationLaunchApp ?? false) &&
        launch?.notificationResponse?.payload == reviewPayload;
  }

  /// Whether a reminder tap started the app. True only on the first call, so
  /// it's acted on once.
  bool takeLaunchedFromReminder() {
    final bool launched = _launchedFromReminder;
    _launchedFromReminder = false;
    return launched;
  }

  /// Asks to show notifications, prompting the first time. Whether they're
  /// allowed.
  Future<bool> requestPermission() async {
    if (!isSupported) return false;
    final bool? granted = switch (defaultTargetPlatform) {
      .android => await _android?.requestNotificationsPermission(),
      .iOS =>
        await _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true),
      .macOS =>
        await _plugin
            .resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true),
      _ => false,
    };
    // Below Android 13 there's no prompt: they're on unless turned off.
    return granted ?? await _android?.areNotificationsEnabled() ?? false;
  }

  /// Replaces every pending reminder with [reminders], titled and worded by
  /// [title] and [body].
  Future<void> schedule(
    List<ReviewReminder> reminders, {
    required String title,
    required String Function(int dueCount) body,
  }) async {
    if (!isSupported) return;
    await _plugin.cancelAllPendingNotifications();
    for (final (int index, ReviewReminder reminder) in reminders.indexed) {
      await _plugin.zonedSchedule(
        id: index,
        scheduledDate: tz.TZDateTime.from(reminder.at, tz.local),
        notificationDetails: const NotificationDetails(
          android: _androidDetails,
        ),
        // Inexact: a few minutes late is fine for a daily nudge, and it
        // needs no exact-alarm permission.
        androidScheduleMode: .inexactAllowWhileIdle,
        title: title,
        body: body(reminder.dueCount),
        payload: reviewPayload,
      );
    }
  }

  Future<void> dispose() => _taps.close();

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();
}
