import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:mindflow/app/app.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/observability/app_bloc_observer.dart';
import 'package:mindflow/app/router/app_router.dart';
import 'package:mindflow/features/backup/data/services/auto_backup.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/review_reminder_scheduler.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  Bloc.observer = AppBlocObserver();
  // Inter is bundled, so its license goes on the licenses page.
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Inter',
    ], await rootBundle.loadString('assets/fonts/inter/OFL.txt'));
  });

  await dotenv.load();

  await configureDependencies();

  locator<ReviewReminderScheduler>().start();
  locator<AutoBackup>().start();
  // A reminder tapped while the app runs opens the cards it announced. One
  // that launches the app is handled by the splash, once the user is loaded.
  locator<ReviewNotifications>().taps.listen(
    (_) => appRouter.goNamed(ReviewPage.routeName),
  );

  runApp(const App());
}
