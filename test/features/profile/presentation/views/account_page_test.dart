import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/presentation/bloc/backup_cubit.dart';
import 'package:mindflow/features/profile/presentation/bloc/account_cubit.dart';
import 'package:mindflow/features/profile/presentation/views/account_page.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockAccountCubit extends MockCubit<AccountState>
    implements AccountCubit {}

class _MockBackupCubit extends MockCubit<BackupState> implements BackupCubit {}

void main() {
  const signedIn = AccountState(
    conversationCount: 3,
    account: AuthAccount(id: 'uid-1', name: 'John'),
  );
  final idle = BackupState(
    isAvailable: true,
    check: .done,
    lastBackup: BackupInfo(updatedAt: DateTime(2026, 10, 24, 9, 30)),
  );

  late _MockAccountCubit account;
  late _MockBackupCubit backup;
  late StreamController<BackupState> backupStates;

  setUp(() {
    account = _MockAccountCubit();
    backup = _MockBackupCubit();
    backupStates = StreamController<BackupState>();
    when(() => account.load()).thenAnswer((_) {});
    when(() => backup.load()).thenAnswer((_) {});
    whenListen(
      account,
      const Stream<AccountState>.empty(),
      initialState: signedIn,
    );
    locator
      ..registerFactory<AccountCubit>(() => account)
      ..registerFactory<BackupCubit>(() => backup);
  });

  tearDown(() async {
    await backupStates.close();
    await locator.reset();
  });

  /// The page pushed over another, so there's somewhere to go back to.
  Future<void> pump(WidgetTester tester, BackupState initial) async {
    whenListen(backup, backupStates.stream, initialState: initial);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const AccountPage()),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    // Not pumpAndSettle: a bar of unknown progress never stops moving.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('shows the upload step and its percent', (tester) async {
    await pump(
      tester,
      idle.copyWith(status: .backingUp, step: .uploading, progress: 0.42),
    );

    expect(find.text('Uploading your backup'), findsOneWidget);
    expect(find.text('42%'), findsOneWidget);
    final LinearProgressIndicator bar = tester.widget(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, 0.42);
  });

  testWidgets('a step of unknown size has a moving bar', (tester) async {
    await pump(tester, idle.copyWith(status: .restoring, step: .restoring));

    expect(find.text('Restoring your data…'), findsOneWidget);
    final LinearProgressIndicator bar = tester.widget(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, isNull);
  });

  testWidgets('stays open during a transfer, then can be left', (tester) async {
    await pump(
      tester,
      idle.copyWith(status: .restoring, step: .downloading, progress: 0.1),
    );

    await tester.tap(find.byType(BackButton));
    await tester.pump();

    expect(find.byType(AccountPage), findsOneWidget);
    expect(
      find.text("Wait until it's done to leave this page."),
      findsOneWidget,
    );

    backupStates.add(idle.copyWith(status: .restored));
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(AccountPage), findsNothing);
  });

  testWidgets('no progress when nothing runs', (tester) async {
    await pump(tester, idle);

    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.text('Back up now'), findsOneWidget);
  });

  group('log out says what a backup keeps', () {
    // Tall enough to show the Log out row below the backup ones.
    void makeTall(WidgetTester tester) {
      addTearDown(tester.view.reset);
      tester.view
        ..physicalSize = const Size(800, 1600)
        ..devicePixelRatio = 1;
    }

    Future<String> dialogMessage(WidgetTester tester) async {
      await tester.tap(find.text('Log out'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final AlertDialog dialog = tester.widget(find.byType(AlertDialog));
      return (dialog.content! as Text).data!;
    }

    testWidgets('with a backup, it stays in the account', (tester) async {
      makeTall(tester);
      await pump(tester, idle);

      expect(
        find.text(
          'Clear this device and sign out. Your backup stays in your account.',
        ),
        findsOneWidget,
      );
      expect(
        await dialogMessage(tester),
        allOf(
          contains('Your backup from Oct 24, 2026'),
          contains('restore it when you sign in again'),
        ),
      );
    });

    testWidgets('without one, it is gone for good', (tester) async {
      makeTall(tester);
      await pump(tester, idle.copyWith(lastBackup: null));

      expect(
        await dialogMessage(tester),
        contains("You haven't backed up yet, so it will be gone for good."),
      );
    });

    testWidgets('signed out, everything goes', (tester) async {
      makeTall(tester);
      await pump(tester, const BackupState(check: .done));

      expect(
        await dialogMessage(tester),
        'Your profile and every conversation will be removed from this '
        "device, and you'll start over.",
      );
    });
  });

  testWidgets('deleting the account asks first', (tester) async {
    addTearDown(tester.view.reset);
    tester.view
      ..physicalSize = const Size(800, 1600)
      ..devicePixelRatio = 1;
    await pump(tester, idle);

    await tester.tap(find.text('Delete account'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    // Nothing is deleted before the dialog is confirmed.
    expect(find.text('Delete your account?'), findsOneWidget);
    verifyNever(() => account.deleteAccount());
  });
}
