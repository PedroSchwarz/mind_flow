import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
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

    return BlocListener<AccountCubit, AccountState>(
      bloc: _cubit,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStatusChanged,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileAccount)),
        body: ContentWidth(
          maxWidth: AppLayout.formWidth,
          builder: (context, insets) => BlocBuilder<AccountCubit, AccountState>(
            bloc: _cubit,
            builder: (context, state) {
              final int? count = state.conversationCount;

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
                  // What's kept, and where: the context for what's below.
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const IconTile(icon: AppIcons.smartphone),
                        const Gap(AppSpacing.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.accountStorageTitle,
                                style: context.textTheme.titleSmall,
                              ),
                              const Gap(AppSpacing.xs),
                              Text(
                                l10n.accountStorageMessage,
                                style: context.textTheme.bodySmall?.copyWith(
                                  color: context.colors.textSecondary,
                                ),
                              ),
                              if (count != null) ...[
                                const Gap(AppSpacing.md),
                                Text(
                                  l10n.historyConversationCount(count),
                                  style: context.textTheme.labelLarge,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(AppSpacing.xxl),
                  // Both delete data: red, and each asks first.
                  SettingsGroup(
                    children: [
                      SettingsRow(
                        enabled: state.canClearHistory,
                        destructive: true,
                        icon: AppIcons.deleteSweep,
                        title: l10n.accountClearHistory,
                        subtitle: l10n.accountClearHistorySubtitle,
                        trailing: state.status == .clearingHistory
                            ? const _Progress()
                            : null,
                        onTap: () => unawaited(_clearHistory()),
                      ),
                      SettingsRow(
                        enabled: !state.isBusy,
                        destructive: true,
                        icon: AppIcons.logout,
                        title: l10n.accountLogout,
                        subtitle: l10n.accountLogoutSubtitle,
                        trailing: state.status == .loggingOut
                            ? const _Progress()
                            : null,
                        onTap: () => unawaited(_logout()),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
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
