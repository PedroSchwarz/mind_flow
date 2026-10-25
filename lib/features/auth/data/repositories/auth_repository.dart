import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:rxdart/rxdart.dart';

/// Signs the learner in to Firebase with Google or Apple, and exposes the
/// account as a [ValueStream]. Signing in is optional: the app works the
/// same without an account.
///
/// Without Firebase (the web, Windows and Linux, or a failed start) there's
/// nothing to sign in with: [methods] is empty and [account] stays `null`.
class AuthRepository {
  AuthRepository({
    required FirebaseAuth auth,
    required GoogleSignIn googleSignIn,
    String? googleClientId,
    TargetPlatform? platform,
  }) : _auth = auth,
       _googleSignIn = googleSignIn,
       _googleClientId = googleClientId,
       _platform = platform ?? defaultTargetPlatform {
    _subscription = auth.authStateChanges().map(_toAccount).listen(_set);
  }

  AuthRepository.unavailable()
    : _auth = null,
      _googleSignIn = null,
      _googleClientId = null,
      _platform = defaultTargetPlatform;

  final FirebaseAuth? _auth;
  final GoogleSignIn? _googleSignIn;

  /// The iOS and macOS OAuth client; Android finds its own.
  final String? _googleClientId;
  final TargetPlatform _platform;
  final BehaviorSubject<AuthAccount?> _account = BehaviorSubject.seeded(null);
  StreamSubscription<AuthAccount?>? _subscription;
  Future<void>? _googleReady;

  ValueStream<AuthAccount?> get account => _account.stream;

  AuthAccount? get currentAccount => _account.value;

  /// What this device can sign in with, in the order to offer them. Apple
  /// only on Apple's platforms, where it's native.
  List<SignInMethod> get methods {
    if (_auth == null) return const [];
    return switch (_platform) {
      .iOS || .macOS => const [.apple, .google],
      .android => const [.google],
      _ => const [],
    };
  }

  /// Signs in with [method]. Returns `null` when the learner backs out of
  /// it, so the caller can simply stay where it was.
  ///
  /// Throws a [SignInException] when it fails.
  Future<AuthAccount?> signIn(SignInMethod method) async {
    final FirebaseAuth? auth = _auth;
    if (auth == null || !methods.contains(method)) {
      throw const SignInException(.unavailable);
    }
    try {
      final UserCredential credential = switch (method) {
        .google => await auth.signInWithCredential(await _googleCredential()),
        .apple => await auth.signInWithProvider(
          AppleAuthProvider()
            ..addScope('email')
            ..addScope('name'),
        ),
      };
      final AuthAccount account = _toAccount(credential.user)!;
      _set(account);
      return account;
    } on FirebaseAuthException catch (e) {
      if (_canceledCodes.contains(e.code)) return null;
      throw SignInException(_firebaseFailure(e), cause: e);
    } on GoogleSignInException catch (e) {
      if (e.code == .canceled) return null;
      throw SignInException(_googleFailure(e), cause: e);
    }
  }

  /// Deletes the account. Firebase only does it right after a sign-in, so
  /// the learner signs in again first, which also confirms it's them.
  /// [deleteData] runs in between, while the account can still reach its
  /// data: if it throws, the account stays.
  ///
  /// Returns `false` when the learner backs out of signing in. Throws a
  /// [SignInException] when it fails.
  Future<bool> deleteAccount({
    required Future<void> Function() deleteData,
  }) async {
    final FirebaseAuth? auth = _auth;
    final User? user = auth?.currentUser;
    final SignInMethod? method = user == null ? null : _methodOf(user);
    if (auth == null || user == null || method == null) {
      throw const SignInException(.unavailable);
    }
    try {
      final UserCredential credential = switch (method) {
        .google => await user.reauthenticateWithCredential(
          await _googleCredential(),
        ),
        .apple => await user.reauthenticateWithProvider(AppleAuthProvider()),
      };
      await deleteData();
      // Apple asks apps to revoke its token when the account goes.
      if (credential.additionalUserInfo?.authorizationCode case final code?
          when method == .apple) {
        await auth.revokeTokenWithAuthorizationCode(code);
      }
      await user.delete();
    } on FirebaseAuthException catch (e) {
      if (_canceledCodes.contains(e.code)) return false;
      throw SignInException(_firebaseFailure(e), cause: e);
    } on GoogleSignInException catch (e) {
      if (e.code == .canceled) return false;
      throw SignInException(_googleFailure(e), cause: e);
    }
    if (_googleReady != null) await _googleSignIn?.signOut();
    _set(null);
    return true;
  }

  /// Signs out of Firebase and of Google, so the next sign-in asks which
  /// account again.
  Future<void> signOut() async {
    final FirebaseAuth? auth = _auth;
    if (auth == null) return;
    if (_googleReady != null) await _googleSignIn?.signOut();
    await auth.signOut();
    _set(null);
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _account.close();
  }

  /// Asks Google who's signing in. Throws a [GoogleSignInException] when
  /// the learner backs out.
  Future<AuthCredential> _googleCredential() async {
    final GoogleSignIn google = _googleSignIn!;
    // Once per launch, on first use: it reads the app's configuration.
    await (_googleReady ??= google.initialize(clientId: _googleClientId));
    final GoogleSignInAccount account = await google.authenticate();
    final String? idToken = account.authentication.idToken;
    if (idToken == null) throw const SignInException(.unknown);
    return GoogleAuthProvider.credential(idToken: idToken);
  }

  /// What [user] signed in with, of the ways this app offers.
  static SignInMethod? _methodOf(User user) {
    for (final UserInfo info in user.providerData) {
      switch (info.providerId) {
        case 'google.com':
          return .google;
        case 'apple.com':
          return .apple;
      }
    }
    return null;
  }

  static SignInFailure _firebaseFailure(FirebaseAuthException e) =>
      switch (e.code) {
        'network-request-failed' => .network,
        // Confirming with another account than the one being deleted.
        'user-mismatch' => .wrongAccount,
        'operation-not-allowed' ||
        'invalid-credential' ||
        'internal-error' => .unavailable,
        _ => .unknown,
      };

  static SignInFailure _googleFailure(GoogleSignInException e) =>
      switch (e.code) {
        .clientConfigurationError ||
        .providerConfigurationError => .unavailable,
        _ => .unknown,
      };

  /// What Firebase says when the learner closes the Apple sheet or the
  /// browser it opened.
  static const Set<String> _canceledCodes = {
    'canceled',
    'web-context-canceled',
    'web-context-cancelled',
    'user-cancelled',
  };

  static AuthAccount? _toAccount(User? user) => switch (user) {
    null => null,
    final User user => AuthAccount(
      id: user.uid,
      email: user.email,
      name: user.displayName,
    ),
  };

  void _set(AuthAccount? account) {
    if (_account.isClosed) return;
    _account.add(account);
  }
}
