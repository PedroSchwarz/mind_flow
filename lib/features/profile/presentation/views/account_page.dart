import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/widgets/confirm_dialog.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/auth/presentation/widgets/sign_in_buttons.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/presentation/bloc/backup_cubit.dart';
import 'package:mindflow/features/backup/presentation/widgets/backup_section.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/profile/presentation/bloc/account_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The account signed in with (or a way to sign in), backing up to it, the
/// data kept on this device, clearing the history and logging out.
class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  static const String routeName = 'account';

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  late final AccountCubit _cubit;
  late final BackupCubit _backupCubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<AccountCubit>()..load();
    _backupCubit = locator<BackupCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    unawaited(_backupCubit.close());
    super.dispose();
  }

  Future<void> _restore() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.backupRestoreTitle,
      message: l10n.backupRestoreMessage,
      action: l10n.backupRestoreAction,
    );
    if (confirmed) await _backupCubit.restore();
  }

  Future<void> _clearHistory() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.accountClearHistoryTitle,
      message: l10n.accountClearHistoryMessage,
      action: l10n.accountClearHistoryAction,
    );
    if (confirmed) await _cubit.clearHistory();
  }

  Future<void> _logout() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.accountLogoutTitle,
      message: _logoutMessage(_backupCubit.state),
      action: l10n.accountLogout,
    );
    if (confirmed) await _cubit.logout();
  }

  Future<void> _deleteAccount() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.accountDeleteTitle,
      message: l10n.accountDeleteMessage,
      action: l10n.accountDeleteAction,
    );
    if (confirmed) await _cubit.deleteAccount();
  }

  /// What's lost depends on the backup: with one, only what changed since.
  /// Without an account, or while it's being looked up, everything is.
  String _logoutMessage(BackupState backup) {
    final AppLocalizations l10n = context.l10n;
    if (!backup.isAvailable) return l10n.accountLogoutMessage;
    return switch ((backup.check, backup.lastBackup)) {
      (_, final BackupInfo info) => l10n.accountLogoutMessageBackedUp(
        DateFormat.yMMMd(
          Localizations.localeOf(context).toString(),
        ).add_jm().format(info.updatedAt.toLocal()),
      ),
      (.done, null) => l10n.accountLogoutMessageNoBackup,
      _ => l10n.accountLogoutMessage,
    };
  }

  void _onStatusChanged(BuildContext context, AccountState state) {
    final AppLocalizations l10n = context.l10n;
    final String? message = switch (state.status) {
      .historyCleared => l10n.accountHistoryCleared,
      .clearHistoryFailed => l10n.accountClearHistoryError,
      .logoutFailed => l10n.accountLogoutError,
      .deleteAccountFailed => switch (state.deleteFailure) {
        .network => l10n.accountDeleteErrorNetwork,
        .wrongAccount => l10n.accountDeleteWrongAccount,
        .unknown || null => l10n.accountDeleteError,
      },
      .accountDeleted => l10n.accountDeleted,
      .signInFailed => switch (state.signInFailure) {
        .network => l10n.signInFailedNetwork,
        .unavailable => l10n.signInUnavailable,
        .wrongAccount || .unknown || null => l10n.signInFailed,
      },
      .idle ||
      .clearingHistory ||
      .loggingOut ||
      .loggedOut ||
      .signingIn ||
      .deletingAccount => null,
    };
    if (message != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
    // Replaces everything, tabs included: their pages close with the user's
    // data.
    if (state.status case .loggedOut || .accountDeleted) {
      context.goNamed(OnboardingPage.routeName);
    }
  }

  void _onBackupStatusChanged(BuildContext context, BackupState state) {
    final AppLocalizations l10n = context.l10n;
    final String? message = switch (state.status) {
      .backedUp => l10n.backupDone,
      .restored => l10n.backupRestored,
      .backupFailed || .restoreFailed => switch (state.failure) {
        .network => l10n.backupFailedNetwork,
        .noBackup => l10n.backupNoBackup,
        .newerVersion => l10n.backupNewerVersion,
        .unreadable => l10n.backupUnreadable,
        .unavailable => l10n.backupUnavailable,
        .unknown || null =>
          state.status == .backupFailed
              ? l10n.backupFailed
              : l10n.backupRestoreFailed,
      },
      .idle || .backingUp || .restoring => null,
    };
    if (message == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return MultiBlocListener(
      listeners: [
        BlocListener<AccountCubit, AccountState>(
          bloc: _cubit,
          listenWhen: (previous, current) => previous.status != current.status,
          listener: _onStatusChanged,
        ),
        BlocListener<BackupCubit, BackupState>(
          bloc: _backupCubit,
          listenWhen: (previous, current) => previous.status != current.status,
          listener: _onBackupStatusChanged,
        ),
      ],
      // Leaving would close the cubits mid-transfer or mid-deletion: wait.
      child: BlocSelector<BackupCubit, BackupState, bool>(
        bloc: _backupCubit,
        selector: (state) => state.isBusy,
        builder: (context, isTransferring) =>
            BlocSelector<AccountCubit, AccountState, bool>(
              bloc: _cubit,
              selector: (state) => state.status == .deletingAccount,
              builder: (context, isDeleting) => PopScope(
                canPop: !isTransferring && !isDeleting,
                onPopInvokedWithResult: (didPop, _) {
                  if (didPop) return;
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text(context.l10n.backupWaitToLeave)),
                    );
                },
                child: Scaffold(
                  appBar: AppBar(title: Text(l10n.profileAccount)),
                  body: ContentWidth(
                    maxWidth: AppLayout.formWidth,
                    builder: (context, insets) => BlocBuilder<AccountCubit, AccountState>(
                      bloc: _cubit,
                      builder: (context, state) =>
                          BlocBuilder<BackupCubit, BackupState>(
                            bloc: _backupCubit,
                            builder: (context, backup) {
                              final int? count = state.conversationCount;
                              // Neither changes the data while the other does.
                              final bool isBusy = state.isBusy || backup.isBusy;

                              return ListView(
                                padding:
                                    const EdgeInsets.fromLTRB(
                                      AppSpacing.xl,
                                      AppSpacing.md,
                                      AppSpacing.xl,
                                      AppSpacing.xxxl,
                                    ) +
                                    insets,
                                children: [
                                  if (state.account
                                      case final AuthAccount account) ...[
                                    _SignedIn(account: account),
                                    if (backup.isAvailable) ...[
                                      const Gap(AppSpacing.xxl),
                                      BackupSection(
                                        state: backup,
                                        enabled: !state.isBusy,
                                        onBackUp: () =>
                                            unawaited(_backupCubit.backUp()),
                                        onRestore: () => unawaited(_restore()),
                                        onAutoBackupChanged: (isOn) =>
                                            unawaited(
                                              _backupCubit.setAutoBackup(
                                                isOn: isOn,
                                              ),
                                            ),
                                      ),
                                    ],
                                  ] else if (state.signInMethods.isNotEmpty)
                                    _SignIn(
                                      state: state,
                                      onSignIn: (method) =>
                                          unawaited(_cubit.signIn(method)),
                                    ),
                                  if (state.account != null ||
                                      state.signInMethods.isNotEmpty)
                                    const Gap(AppSpacing.xxl),
                                  // What's kept, and where: the context for what's below.
                                  AppCard(
                                    padding: const EdgeInsets.all(
                                      AppSpacing.xl,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const IconTile(
                                          icon: AppIcons.smartphone,
                                        ),
                                        const Gap(AppSpacing.lg),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                l10n.accountStorageTitle,
                                                style: context
                                                    .textTheme
                                                    .titleSmall,
                                              ),
                                              const Gap(AppSpacing.xs),
                                              Text(
                                                l10n.accountStorageMessage,
                                                style: context
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: context
                                                          .colors
                                                          .textSecondary,
                                                    ),
                                              ),
                                              if (count != null) ...[
                                                const Gap(AppSpacing.md),
                                                Text(
                                                  l10n.historyConversationCount(
                                                    count,
                                                  ),
                                                  style: context
                                                      .textTheme
                                                      .labelLarge,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Gap(AppSpacing.xxl),
                                  // Each deletes data: red, and each asks first.
                                  SettingsGroup(
                                    children: [
                                      SettingsRow(
                                        enabled:
                                            state.canClearHistory &&
                                            !backup.isBusy,
                                        destructive: true,
                                        icon: AppIcons.deleteSweep,
                                        title: l10n.accountClearHistory,
                                        subtitle:
                                            l10n.accountClearHistorySubtitle,
                                        trailing:
                                            state.status == .clearingHistory
                                            ? const _Progress()
                                            : null,
                                        onTap: () => unawaited(_clearHistory()),
                                      ),
                                      SettingsRow(
                                        enabled: !isBusy,
                                        destructive: true,
                                        icon: AppIcons.logout,
                                        title: l10n.accountLogout,
                                        subtitle: backup.lastBackup == null
                                            ? l10n.accountLogoutSubtitle
                                            : l10n.accountLogoutSubtitleBackedUp,
                                        trailing: state.status == .loggingOut
                                            ? const _Progress()
                                            : null,
                                        onTap: () => unawaited(_logout()),
                                      ),
                                      if (state.account != null)
                                        SettingsRow(
                                          enabled: !isBusy,
                                          destructive: true,
                                          icon: AppIcons.personRemove,
                                          title: l10n.accountDelete,
                                          subtitle: l10n.accountDeleteSubtitle,
                                          trailing:
                                              state.status == .deletingAccount
                                              ? const _Progress()
                                              : null,
                                          onTap: () =>
                                              unawaited(_deleteAccount()),
                                        ),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}

/// Signed out: why to sign in, and the buttons.
class _SignIn extends StatelessWidget {
  const _SignIn({required this.state, required this.onSignIn});

  final AccountState state;
  final ValueChanged<SignInMethod> onSignIn;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const IconTile(icon: AppIcons.cloudSync),
              const Gap(AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.accountSignInTitle,
                      style: context.textTheme.titleSmall,
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      l10n.accountSignInMessage,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(AppSpacing.xl),
          SignInButtons(
            methods: state.signInMethods,
            signingInWith: state.signingInWith,
            // Not while clearing or logging out.
            isEnabled: !state.isBusy || state.status == .signingIn,
            onSignIn: onSignIn,
          ),
        ],
      ),
    );
  }
}

/// Who's signed in: their name, or their email when there's none.
class _SignedIn extends StatelessWidget {
  const _SignedIn({required this.account});

  final AuthAccount account;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final String? name = account.name;
    final String? email = account.email;

    return AppCard(
      child: Row(
        children: [
          const IconTile(icon: AppIcons.accountCircle, filled: true),
          const Gap(AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.accountSignedIn,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const Gap(AppSpacing.xs),
                Text(
                  name ?? email ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall,
                ),
                if (name != null && email != null)
                  Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  const _Progress();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: AppSpacing.xxl,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}
