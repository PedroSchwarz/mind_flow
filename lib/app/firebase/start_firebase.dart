import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:mindflow/firebase_options.dart';

/// Starts Firebase where the app has it: iOS, macOS and Android. Returns
/// whether it runs; without it, accounts, backups and crash reports are
/// off and the rest of the app works the same.
Future<bool> startFirebase() async {
  final FirebaseOptions? options = DefaultFirebaseOptions.currentPlatform;
  if (options == null) return false;
  try {
    await Firebase.initializeApp(options: options);
    return true;
  } on Object catch (e, st) {
    log(
      'Firebase did not start; accounts and crash reports are off',
      error: e,
      stackTrace: st,
      name: 'Firebase',
    );
    return false;
  }
}
