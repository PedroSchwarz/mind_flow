import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/widgets/confirm_dialog.dart';
import 'package:mindflow/features/onboarding/presentation/views/onboarding_page.dart';
import 'package:mindflow/features/profile/presentation/bloc/account_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The data kept on this device: how much there is, clearing the history and
/// logging out.
class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  static const String routeName = 'account';

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  late final AccountCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<AccountCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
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
      message: l10n.accountLogoutMessage,
      action: l10n.accountLogout,
    );
    if (confirmed) await _cubit.logout();
  }

  void _onStatusChanged(BuildContext context, AccountState state) {
    final AppLocalizations l10n = context.l10n;
    final String? message = switch (state.status) {
      .historyCleared => l10n.accountHistoryCleared,
      .clearHistoryFailed => l10n.accountClearHistoryError,
      .logoutFailed => l10n.accountLogoutError,
      .idle || .clearingHistory || .loggingOut || .loggedOut => null,
    };
    if (message != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
    // Replaces everything, tabs included: their pages close with the user's
    // data.
    if (state.status == .loggedOut) context.goNamed(OnboardingPage.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final Color error = context.colors.statusError;

    return BlocListener<AccountCubit, AccountState>(
      bloc: _cubit,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStatusChanged,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileAccount)),
        body: BlocBuilder<AccountCubit, AccountState>(
          bloc: _cubit,
          builder: (context, state) {
            final int? count = state.conversationCount;

            return ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.smartphone_outlined),
                  title: Text(l10n.accountStorageTitle),
                  subtitle: Text(
                    [
                      l10n.accountStorageMessage,
                      if (count != null) l10n.historyConversationCount(count),
                    ].join('\n'),
                  ),
                ),
                const Divider(),
                ListTile(
                  enabled: state.canClearHistory,
                  leading: const Icon(Icons.delete_sweep_outlined),
                  title: Text(l10n.accountClearHistory),
                  subtitle: Text(l10n.accountClearHistorySubtitle),
                  trailing: state.status == .clearingHistory
                      ? const _Progress()
                      : null,
                  onTap: () => unawaited(_clearHistory()),
                ),
                const Divider(),
                ListTile(
                  enabled: !state.isBusy,
                  iconColor: error,
                  textColor: error,
                  leading: const Icon(Icons.logout),
                  title: Text(l10n.accountLogout),
                  subtitle: Text(l10n.accountLogoutSubtitle),
                  trailing: state.status == .loggingOut
                      ? const _Progress()
                      : null,
                  onTap: () => unawaited(_logout()),
                ),
                const Divider(),
              ],
            );
          },
        ),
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
