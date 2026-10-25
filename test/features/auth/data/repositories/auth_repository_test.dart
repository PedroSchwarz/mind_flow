import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseAuth extends Mock implements FirebaseAuth {}

class _MockGoogleSignIn extends Mock implements GoogleSignIn {}

// Its constructor is private: a mock is the only way to have one.
// ignore: avoid_implementing_value_types
class _MockGoogleAccount extends Mock implements GoogleSignInAccount {}

class _MockUserCredential extends Mock implements UserCredential {}

class _MockUser extends Mock implements User {}

class _MockUserInfo extends Mock implements UserInfo {}

void main() {
  const john = AuthAccount(id: 'uid-1', email: 'john@gmail.com', name: 'John');

  late _MockFirebaseAuth auth;
  late _MockGoogleSignIn google;
  late StreamController<User?> authStates;
  late _MockUser user;

  setUpAll(() {
    registerFallbackValue(GoogleAuthProvider.credential(idToken: 'fallback'));
    registerFallbackValue(AppleAuthProvider());
  });

  setUp(() {
    auth = _MockFirebaseAuth();
    google = _MockGoogleSignIn();
    authStates = StreamController<User?>.broadcast();
    when(auth.authStateChanges).thenAnswer((_) => authStates.stream);
    when(auth.signOut).thenAnswer((_) async {});
    when(
      () => google.initialize(clientId: any(named: 'clientId')),
    ).thenAnswer((_) async {});
    when(google.signOut).thenAnswer((_) async {});

    user = _MockUser();
    when(() => user.uid).thenReturn('uid-1');
    when(() => user.email).thenReturn('john@gmail.com');
    when(() => user.displayName).thenReturn('John');
    final credential = _MockUserCredential();
    when(() => credential.user).thenReturn(user);
    when(
      () => auth.signInWithCredential(any()),
    ).thenAnswer((_) async => credential);
    when(
      () => auth.signInWithProvider(any()),
    ).thenAnswer((_) async => credential);

    final account = _MockGoogleAccount();
    when(
      () => account.authentication,
    ).thenReturn(const GoogleSignInAuthentication(idToken: 'google-id-token'));
    when(google.authenticate).thenAnswer((_) async => account);
  });

  tearDown(() => authStates.close());

  AuthRepository build({TargetPlatform platform = TargetPlatform.iOS}) =>
      AuthRepository(
        auth: auth,
        googleSignIn: google,
        googleClientId: 'ios-client',
        platform: platform,
      );

  group('methods', () {
    test('Apple and Google on Apple platforms', () {
      expect(build().methods, [SignInMethod.apple, SignInMethod.google]);
      expect(build(platform: TargetPlatform.macOS).methods, [
        SignInMethod.apple,
        SignInMethod.google,
      ]);
    });

    test('only Google on Android', () {
      expect(build(platform: TargetPlatform.android).methods, [
        SignInMethod.google,
      ]);
    });

    test('none elsewhere, or without Firebase', () {
      expect(build(platform: TargetPlatform.windows).methods, isEmpty);
      expect(AuthRepository.unavailable().methods, isEmpty);
    });
  });

  test('without Firebase, signing in is unavailable', () {
    expect(
      AuthRepository.unavailable().signIn(SignInMethod.google),
      throwsA(
        isA<SignInException>().having(
          (e) => e.failure,
          'failure',
          SignInFailure.unavailable,
        ),
      ),
    );
  });

  test('Apple is not offered on Android', () {
    expect(
      build(platform: TargetPlatform.android).signIn(SignInMethod.apple),
      throwsA(isA<SignInException>()),
    );
  });

  group('Google', () {
    test('signs in to Firebase with the Google ID token', () async {
      final AuthRepository repository = build();

      expect(await repository.signIn(SignInMethod.google), john);
      expect(repository.currentAccount, john);
      final credential =
          verify(() => auth.signInWithCredential(captureAny())).captured.single
              as AuthCredential;
      expect(credential.providerId, 'google.com');
      expect((credential as OAuthCredential).idToken, 'google-id-token');
    });

    test('initializes Google sign-in once, with the client id', () async {
      final AuthRepository repository = build();

      await repository.signIn(SignInMethod.google);
      await repository.signIn(SignInMethod.google);

      verify(() => google.initialize(clientId: 'ios-client')).called(1);
    });

    test('backing out returns null', () async {
      when(google.authenticate).thenThrow(
        const GoogleSignInException(code: GoogleSignInExceptionCode.canceled),
      );

      expect(await build().signIn(SignInMethod.google), isNull);
      verifyNever(() => auth.signInWithCredential(any()));
    });

    test('a missing configuration is unavailable', () {
      when(google.authenticate).thenThrow(
        const GoogleSignInException(
          code: GoogleSignInExceptionCode.clientConfigurationError,
        ),
      );

      expect(
        build().signIn(SignInMethod.google),
        throwsA(
          isA<SignInException>().having(
            (e) => e.failure,
            'failure',
            SignInFailure.unavailable,
          ),
        ),
      );
    });
  });

  group('Apple', () {
    test(
      'signs in with the Apple provider, asking for email and name',
      () async {
        expect(await build().signIn(SignInMethod.apple), john);

        final provider =
            verify(() => auth.signInWithProvider(captureAny())).captured.single
                as AppleAuthProvider;
        expect(provider.scopes, containsAll(['email', 'name']));
      },
    );

    test('closing the sheet returns null', () async {
      when(
        () => auth.signInWithProvider(any()),
      ).thenThrow(FirebaseAuthException(code: 'canceled'));

      expect(await build().signIn(SignInMethod.apple), isNull);
    });

    test('no connection is a network failure', () {
      when(
        () => auth.signInWithProvider(any()),
      ).thenThrow(FirebaseAuthException(code: 'network-request-failed'));

      expect(
        build().signIn(SignInMethod.apple),
        throwsA(
          isA<SignInException>().having(
            (e) => e.failure,
            'failure',
            SignInFailure.network,
          ),
        ),
      );
    });
  });

  test('follows the Firebase user', () async {
    final AuthRepository repository = build();
    final Future<List<AuthAccount?>> accounts = repository.account
        .take(3)
        .toList();

    authStates
      ..add(user)
      ..add(null);

    expect(await accounts, [null, john, null]);
  });

  group('signOut', () {
    test('signs out of Firebase', () async {
      await build().signOut();

      verify(auth.signOut).called(1);
      // Google was never used: nothing to sign out of.
      verifyNever(google.signOut);
    });

    test('also signs out of Google after a Google sign-in', () async {
      final AuthRepository repository = build();
      await repository.signIn(SignInMethod.google);

      await repository.signOut();

      verify(google.signOut).called(1);
      expect(repository.currentAccount, isNull);
    });
  });

  group('deleteAccount', () {
    late List<String> calls;

    /// Signed in with [providerId], confirming as the same account.
    void signedInWith(String providerId, {String? appleCode}) {
      final info = _MockUserInfo();
      when(() => info.providerId).thenReturn(providerId);
      when(() => user.providerData).thenReturn([info]);
      when(() => auth.currentUser).thenReturn(user);
      final credential = _MockUserCredential();
      when(() => credential.additionalUserInfo).thenReturn(
        AdditionalUserInfo(isNewUser: false, authorizationCode: appleCode),
      );
      when(() => user.reauthenticateWithCredential(any())).thenAnswer((
        _,
      ) async {
        calls.add('confirm');
        return credential;
      });
      when(() => user.reauthenticateWithProvider(any())).thenAnswer((_) async {
        calls.add('confirm');
        return credential;
      });
      when(user.delete).thenAnswer((_) async => calls.add('delete'));
      when(
        () => auth.revokeTokenWithAuthorizationCode(any()),
      ).thenAnswer((_) async => calls.add('revoke'));
    }

    Future<void> deleteData() async => calls.add('data');

    setUp(() => calls = []);

    test('with Google, confirms, deletes the data, then the account', () async {
      signedInWith('google.com');
      final AuthRepository repository = build();
      await repository.signIn(SignInMethod.google);

      expect(await repository.deleteAccount(deleteData: deleteData), isTrue);

      expect(calls, ['confirm', 'data', 'delete']);
      expect(repository.currentAccount, isNull);
      // The next sign-in asks which Google account again.
      verify(google.signOut).called(1);
    });

    test("with Apple, also revokes Apple's token", () async {
      signedInWith('apple.com', appleCode: 'apple-code');

      expect(await build().deleteAccount(deleteData: deleteData), isTrue);

      expect(calls, ['confirm', 'data', 'revoke', 'delete']);
      verify(
        () => auth.revokeTokenWithAuthorizationCode('apple-code'),
      ).called(1);
    });

    test('backing out of confirming keeps everything', () async {
      signedInWith('google.com');
      when(google.authenticate).thenThrow(
        const GoogleSignInException(code: GoogleSignInExceptionCode.canceled),
      );

      expect(await build().deleteAccount(deleteData: deleteData), isFalse);
      expect(calls, isEmpty);
    });

    test('the account stays when deleting the data fails', () async {
      signedInWith('google.com');

      await expectLater(
        build().deleteAccount(
          deleteData: () async => throw Exception('offline'),
        ),
        throwsException,
      );
      verifyNever(user.delete);
    });

    test('confirming with another account says so', () async {
      signedInWith('apple.com');
      when(
        () => user.reauthenticateWithProvider(any()),
      ).thenThrow(FirebaseAuthException(code: 'user-mismatch'));

      await expectLater(
        build().deleteAccount(deleteData: deleteData),
        throwsA(
          isA<SignInException>().having(
            (e) => e.failure,
            'failure',
            SignInFailure.wrongAccount,
          ),
        ),
      );
      expect(calls, isEmpty);
    });
  });
}
