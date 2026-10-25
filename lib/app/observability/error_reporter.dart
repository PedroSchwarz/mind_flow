import 'dart:async';
import 'dart:isolate';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// The one place that talks to the crash reporter, Firebase Crashlytics.
///
/// Uncaught errors are reported once, as crashes, by the handlers [install]
/// sets. Errors caught on purpose are reported with [captureException] only
/// when they're bugs: expected failures (offline, a cancelled sign-in) stay
/// out of it. Nothing personal is sent: the user is an opaque id, and
/// breadcrumbs name types, not values.
class ErrorReporter {
  ErrorReporter(FirebaseCrashlytics crashlytics) : _crashlytics = crashlytics;

  /// Where there's no Firebase (the web, Windows, Linux, a failed start):
  /// every call does nothing.
  const ErrorReporter.disabled() : _crashlytics = null;

  final FirebaseCrashlytics? _crashlytics;

  /// Sends reports from release and profile builds; debug runs keep the
  /// usual console output and stay off the dashboard.
  Future<void> install({bool collect = !kDebugMode}) async {
    final FirebaseCrashlytics? crashlytics = _crashlytics;
    if (crashlytics == null) return;
    await crashlytics.setCrashlyticsCollectionEnabled(collect);
    if (!collect) return;
    // Build, layout and paint errors.
    FlutterError.onError = crashlytics.recordFlutterFatalError;
    // Async errors no one awaited, and errors in the root zone.
    PlatformDispatcher.instance.onError = (error, stack) {
      unawaited(crashlytics.recordError(error, stack, fatal: true));
      return true;
    };
    // What escapes both, in the main isolate.
    Isolate.current.addErrorListener(
      RawReceivePort((List<dynamic> pair) {
        final [Object error, Object? stack] = pair;
        unawaited(
          crashlytics.recordError(
            error,
            StackTrace.fromString('$stack'),
            fatal: true,
          ),
        );
      }).sendPort,
    );
  }

  /// Reports a bug that was caught, as a non-fatal error.
  Future<void> captureException(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
  }) async {
    await _crashlytics?.recordError(error, stackTrace, reason: reason);
  }

  /// Leaves a line that shows with the next report: what led to it.
  Future<void> breadcrumb(String message) async {
    await _crashlytics?.log(message);
  }

  /// Ties the next reports to [id]: an opaque one, never a name or email.
  Future<void> setUser(String? id) async {
    await _crashlytics?.setUserIdentifier(id ?? '');
  }
}
