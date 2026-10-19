import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:mindflow/features/profile/presentation/views/account_page.dart';
import 'package:mindflow/features/profile/presentation/views/edit_interests_page.dart';
import 'package:mindflow/features/profile/presentation/views/edit_username_page.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/presentation/views/reminder_settings_page.dart';
import 'package:mindflow/features/study/presentation/progress/views/progress_page.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The profile menu: each row opens the page that changes it.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  static const String routeName = 'profile';

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final ProfileCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ProfileCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _open(String routeName) {
    unawaited(context.pushNamed<void>(routeName));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: BlocBuilder<ProfileCubit, User?>(
        bloc: _cubit,
        builder: (context, user) {
          // Logged out: the page is on its way out.
          if (user == null) return const SizedBox.shrink();

          return ListView(
            children: [
              _ProfileHeader(username: user.username),
              const Divider(),
              _MenuTile(
                icon: Icons.person_outline,
                title: l10n.profileUsername,
                subtitle: user.username,
                onTap: () => _open(EditUsernamePage.routeName),
              ),
              const Divider(),
              _MenuTile(
                icon: Icons.interests_outlined,
                title: l10n.profileInterests,
                // Enum order, like the chips on the home page.
                subtitle: UserInterest.values
                    .where(user.interests.contains)
                    .map((interest) => interest.label(l10n))
                    .join(', '),
                onTap: () => _open(EditInterestsPage.routeName),
              ),
              const Divider(),
              _MenuTile(
                icon: Icons.insights_outlined,
                title: l10n.profileProgress,
                subtitle: l10n.profileProgressSubtitle,
                onTap: () => _open(ProgressPage.routeName),
              ),
              const Divider(),
              // Only where notifications can be scheduled.
              if (locator<ReviewNotifications>().isSupported) ...[
                _MenuTile(
                  icon: Icons.notifications_outlined,
                  title: l10n.profileReminders,
                  subtitle: l10n.profileRemindersSubtitle,
                  onTap: () => _open(ReminderSettingsPage.routeName),
                ),
                const Divider(),
              ],
              _MenuTile(
                icon: Icons.manage_accounts_outlined,
                title: l10n.profileAccount,
                subtitle: l10n.profileAccountSubtitle,
                onTap: () => _open(AccountPage.routeName),
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .all(AppSpacing.xxxl),
      child: Column(
        children: [
          CircleAvatar(
            radius: AppSpacing.xxxxl + AppSpacing.md,
            // characters: the first grapheme, so an emoji or accented
            // initial isn't cut in half.
            child: Text(
              username.characters.first.toUpperCase(),
              style: context.textTheme.headlineMedium,
            ),
          ),
          const Gap(AppSpacing.lg),
          Text(
            username,
            style: context.textTheme.titleLarge,
            textAlign: .center,
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle, maxLines: 1, overflow: .ellipsis),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
