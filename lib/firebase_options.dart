import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// The Firebase project's options per platform, as `flutterfire configure`
/// writes them. macOS shares the iOS app: same bundle id.
abstract final class DefaultFirebaseOptions {
  /// `null` where the app has no Firebase app: the web and desktop other
  /// than macOS. Accounts aren't offered there.
  static FirebaseOptions? get currentPlatform {
    if (kIsWeb) return null;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS || TargetPlatform.macOS => ios,
      _ => null,
    };
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDlxz5jqi0C31YtSXqVPOQNe3JxFcyEhiM',
    appId: '1:35856707475:android:c790735a11ba0c7adc8266',
    messagingSenderId: '35856707475',
    projectId: 'mindflow-faa0f',
    storageBucket: 'mindflow-faa0f.firebasestorage.app',
    androidClientId:
        '35856707475-jiuduokopvfl7usd97jo2sils4lcjbjk.apps.googleusercontent.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD887u0Mr7HQjDTEo7LgT1EkjaaER5rxFQ',
    appId: '1:35856707475:ios:e5f06056e0530cc5dc8266',
    messagingSenderId: '35856707475',
    projectId: 'mindflow-faa0f',
    storageBucket: 'mindflow-faa0f.firebasestorage.app',
    iosClientId:
        '35856707475-3u9b3gofuvhsvbm3754ir55er3qm84qs.apps.googleusercontent.com',
    iosBundleId: 'com.pedroschwarz.mindflow',
  );
}
