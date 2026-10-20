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
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/features/user/presentation/widgets/interest_tag.dart';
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

          final List<Widget> rows = [
            _MenuTile(
              icon: AppIcons.person,
              title: l10n.profileUsername,
              subtitle: user.username,
              onTap: () => _open(EditUsernamePage.routeName),
            ),
            _MenuTile(
              icon: AppIcons.interests,
              title: l10n.profileInterests,
              // Enum order, like the chips on the home page.
              subtitle: UserInterest.values
                  .where(user.interests.contains)
                  .map((interest) => interest.label(l10n))
                  .join(', '),
              onTap: () => _open(EditInterestsPage.routeName),
            ),
            _MenuTile(
              icon: AppIcons.insights,
              title: l10n.profileProgress,
              subtitle: l10n.profileProgressSubtitle,
              onTap: () => _open(ProgressPage.routeName),
            ),
            // Only where notifications can be scheduled.
            if (locator<ReviewNotifications>().isSupported)
              _MenuTile(
                icon: AppIcons.notifications,
                title: l10n.profileReminders,
                subtitle: l10n.profileRemindersSubtitle,
                onTap: () => _open(ReminderSettingsPage.routeName),
              ),
            _MenuTile(
              icon: AppIcons.manageAccounts,
              title: l10n.profileAccount,
              subtitle: l10n.profileAccountSubtitle,
              onTap: () => _open(AccountPage.routeName),
            ),
          ];

          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.xl,
              AppSpacing.xxxl,
            ),
            children: [
              _ProfileHeader(user: user),
              const Gap(AppSpacing.xxl),
              // One grouped card: the rows read as a single settings list.
              AppCard(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Column(
                  children: [
                    for (final (int index, Widget row) in rows.indexed) ...[
                      if (index > 0)
                        const Divider(indent: 72, endIndent: AppSpacing.xl),
                      row,
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final AppLocalizations l10n = context.l10n;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        children: [
          SizedBox.square(
            dimension: 72,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.interactiveSecondary,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  // characters: the first grapheme, so an emoji or accented
                  // initial isn't cut in half.
                  user.username.characters.first.toUpperCase(),
                  style: context.textTheme.headlineMedium?.copyWith(
                    color: colors.onInteractiveSecondary,
                  ),
                ),
              ),
            ),
          ),
          const Gap(AppSpacing.lg),
          Text(
            user.username,
            style: context.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          if (user.interests.isNotEmpty) ...[
            const Gap(AppSpacing.lg),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                // Enum order, like the chips on the home page.
                for (final UserInterest interest in UserInterest.values)
                  if (user.interests.contains(interest))
                    InterestTag(
                      label: interest.label(l10n),
                      color: interest.unselectedColor,
                    ),
              ],
            ),
          ],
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
      leading: IconTile(icon: icon),
      title: Text(title, style: context.textTheme.titleSmall),
      subtitle: Text(
        subtitle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
      trailing: Icon(
        AppIcons.chevronRight,
        color: context.colors.textSecondary,
      ),
      shape: const RoundedRectangleBorder(),
      onTap: onTap,
    );
  }
}
