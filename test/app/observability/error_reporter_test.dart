import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/observability/app_bloc_observer.dart';
import 'package:mindflow/app/observability/error_reporter.dart';
import 'package:mocktail/mocktail.dart';

class _MockCrashlytics extends Mock implements FirebaseCrashlytics {}

class _MockReporter extends Mock implements ErrorReporter {}

class _Cubit extends Cubit<int> {
  _Cubit() : super(0);

  void fail(Object error) => addError(error, StackTrace.current);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockCrashlytics crashlytics;

  setUp(() {
    crashlytics = _MockCrashlytics();
    when(
      () => crashlytics.setCrashlyticsCollectionEnabled(any()),
    ).thenAnswer((_) async {});
    when(
      () => crashlytics.recordError(
        any<Object?>(),
        any<StackTrace?>(),
        reason: any<Object?>(named: 'reason'),
        fatal: any(named: 'fatal'),
      ),
    ).thenAnswer((_) async {});
    when(() => crashlytics.log(any())).thenAnswer((_) async {});
    when(() => crashlytics.setUserIdentifier(any())).thenAnswer((_) async {});
  });

  group('install', () {
    late FlutterExceptionHandler? flutterOnError;
    late ErrorCallback? platformOnError;

    // The handlers are global: put them back for the other tests.
    setUp(() {
      flutterOnError = FlutterError.onError;
      platformOnError = PlatformDispatcher.instance.onError;
    });
    tearDown(() {
      FlutterError.onError = flutterOnError;
      PlatformDispatcher.instance.onError = platformOnError;
    });

    test('reports uncaught errors as crashes', () async {
      await ErrorReporter(crashlytics).install(collect: true);

      final error = StateError('boom');
      expect(
        PlatformDispatcher.instance.onError!(error, StackTrace.empty),
        isTrue,
      );
      verify(() => crashlytics.setCrashlyticsCollectionEnabled(true)).called(1);
      verify(
        () => crashlytics.recordError(error, StackTrace.empty, fatal: true),
      ).called(1);
    });

    test('debug runs collect nothing and keep the handlers', () async {
      // Tests run as debug builds: collecting is off by default.
      await ErrorReporter(crashlytics).install();

      verify(
        () => crashlytics.setCrashlyticsCollectionEnabled(false),
      ).called(1);
      expect(FlutterError.onError, same(flutterOnError));
      expect(PlatformDispatcher.instance.onError, same(platformOnError));
    });
  });

  test(
    'reports caught bugs as non-fatal, with breadcrumbs and a user',
    () async {
      final reporter = ErrorReporter(crashlytics);
      final error = TypeError();

      await reporter.captureException(error, null, reason: 'HomeCubit');
      await reporter.breadcrumb('HomeCubit: SocketException');
      await reporter.setUser('local-1');
      await reporter.setUser(null);

      verify(
        () => crashlytics.recordError(error, null, reason: 'HomeCubit'),
      ).called(1);
      verify(() => crashlytics.log('HomeCubit: SocketException')).called(1);
      verify(() => crashlytics.setUserIdentifier('local-1')).called(1);
      verify(() => crashlytics.setUserIdentifier('')).called(1);
    },
  );

  test('without Firebase, does nothing', () async {
    const reporter = ErrorReporter.disabled();

    await reporter.install(collect: true);
    await reporter.captureException(TypeError(), null);
    await reporter.breadcrumb('x');
    await reporter.setUser('id');
  });

  group('a cubit error', () {
    late _MockReporter reporter;
    late BlocObserver previous;

    setUp(() {
      reporter = _MockReporter();
      when(
        () => reporter.captureException(
          any(),
          any(),
          reason: any(named: 'reason'),
        ),
      ).thenAnswer((_) async {});
      when(() => reporter.breadcrumb(any())).thenAnswer((_) async {});
      previous = Bloc.observer;
      Bloc.observer = AppBlocObserver(reporter: reporter);
    });
    tearDown(() => Bloc.observer = previous);

    test('that is a bug is reported, with types only', () {
      final cubit = _Cubit();
      final error = StateError('no user called John');

      cubit.fail(error);

      verify(
        () => reporter.captureException(
          error,
          any(),
          reason: '_Cubit: StateError',
        ),
      ).called(1);
      verifyNever(() => reporter.breadcrumb(any()));
    });

    test('that is expected only leaves a breadcrumb', () {
      _Cubit().fail(Exception('offline'));

      verify(() => reporter.breadcrumb('_Cubit: _Exception')).called(1);
      verifyNever(
        () => reporter.captureException(
          any(),
          any(),
          reason: any(named: 'reason'),
        ),
      );
    });
  });
}
