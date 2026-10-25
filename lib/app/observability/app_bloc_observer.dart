import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:mindflow/app/observability/error_reporter.dart';

/// Logs the lifecycle of every bloc/cubit in debug builds.
///
/// Each line is tagged with the instance (`HomeCubit#a1b2c`) and a per-instance
/// counter, so repeated events, extra emits and blocs that are never closed
/// are easy to spot.
///
/// Errors cubits catch and pass to `addError` go to [reporter]: an [Error]
/// (a bug, such as a `TypeError`) as a report, an [Exception] (an expected
/// failure, such as being offline) only as a breadcrumb. They're caught, so
/// nothing else reports them. The app has no `Bloc`s, whose handler errors
/// would also reach the zone and be reported twice.
class AppBlocObserver extends BlocObserver {
  AppBlocObserver({
    this.reporter = const ErrorReporter.disabled(),
    this.maxValueLength = 300,
  });

  final ErrorReporter reporter;

  /// States/events longer than this are truncated (e.g. long AI answers).
  final int maxValueLength;

  final Expando<int> _changeCounts = Expando('changeCounts');
  final Expando<Map<Type, int>> _eventCounts = Expando('eventCounts');

  @override
  void onCreate(BlocBase<Object?> bloc) {
    super.onCreate(bloc);
    _log('⚪ Create', bloc, _truncate(bloc.state));
  }

  @override
  void onEvent(Bloc<Object?, Object?> bloc, Object? event) {
    super.onEvent(bloc, event);
    final Map<Type, int> counts = _eventCounts[bloc] ??= {};
    final Type type = event.runtimeType;
    final int count = counts[type] = (counts[type] ?? 0) + 1;
    _log('🟠 Event #$count', bloc, _truncate(event));
  }

  @override
  void onChange(BlocBase<Object?> bloc, Change<Object?> change) {
    super.onChange(bloc, change);
    final int count = _changeCounts[bloc] = (_changeCounts[bloc] ?? 0) + 1;
    _log(
      '🟢 Change #$count',
      bloc,
      '${_truncate(change.currentState)} → ${_truncate(change.nextState)}',
    );
  }

  @override
  void onError(BlocBase<Object?> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    _log('🔴 Error', bloc, '$error');
    // Types only: errors can quote what the learner typed.
    final where = '${bloc.runtimeType}: ${error.runtimeType}';
    if (error is Error) {
      unawaited(reporter.captureException(error, stackTrace, reason: where));
    } else {
      unawaited(reporter.breadcrumb(where));
    }
    if (kDebugMode) debugPrintStack(stackTrace: stackTrace, maxFrames: 10);
  }

  @override
  void onClose(BlocBase<Object?> bloc) {
    super.onClose(bloc);
    _log('⚫ Close', bloc, '${_changeCounts[bloc] ?? 0} change(s)');
  }

  void _log(String label, BlocBase<Object?> bloc, String message) {
    if (!kDebugMode) return;
    debugPrint('$label ${describeIdentity(bloc)}: $message');
  }

  String _truncate(Object? value) {
    final text = '$value';
    if (text.length <= maxValueLength) return text;
    return '${text.substring(0, maxValueLength)}… (${text.length} chars)';
  }
}
