import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:mindflow/app/app.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/observability/app_bloc_observer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  Bloc.observer = AppBlocObserver();

  await dotenv.load();

  await configureDependencies();

  runApp(const App());
}
