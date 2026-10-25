import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:mindflow/app/app.dart';
import 'package:mindflow/app/firebase/start_firebase.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/observability/app_bloc_observer.dart';
import 'package:mindflow/app/observability/error_reporter.dart';
import 'package:mindflow/app/router/app_router.dart';
import 'package:mindflow/features/backup/data/services/auto_backup.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/review_reminder_scheduler.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  // First, so crashes while the app starts are reported too.
  final reporter = await startFirebase()
      ? ErrorReporter(FirebaseCrashlytics.instance)
      : const ErrorReporter.disabled();
  await reporter.install();

  Bloc.observer = AppBlocObserver(reporter: reporter);
  // Inter is bundled, so its license goes on the licenses page.
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Inter',
    ], await rootBundle.loadString('assets/fonts/inter/OFL.txt'));
  });

  await dotenv.load();

  await configureDependencies(reporter: reporter);
  // An opaque id, so reports from one learner can be told apart.
  locator<UserRepository>().user.listen(
    (user) => unawaited(reporter.setUser(user?.id)),
  );

  locator<ReviewReminderScheduler>().start();
  locator<AutoBackup>().start();
  // A reminder tapped while the app runs opens the cards it announced. One
  // that launches the app is handled by the splash, once the user is loaded.
  locator<ReviewNotifications>().taps.listen(
    (_) => appRouter.goNamed(ReviewPage.routeName),
  );

  runApp(const App());
}
