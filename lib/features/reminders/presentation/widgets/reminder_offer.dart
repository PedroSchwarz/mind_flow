import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/reminders/presentation/bloc/reminder_settings_cubit.dart';
import 'package:mindflow/features/reminders/presentation/views/reminder_settings_page.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Offers review reminders right after a quiz has added cards: the moment
/// they make sense. Shown once, only where notifications work and while
/// reminders are off; nothing at all otherwise.
///
/// "Remind me" asks for the notification permission and turns them on.
class ReminderOffer extends StatefulWidget {
  const ReminderOffer({super.key});

  @override
  State<ReminderOffer> createState() => _ReminderOfferState();
}

enum _Stage { hidden, offered, enabled, dismissed }

class _ReminderOfferState extends State<ReminderOffer> {
  ReminderSettingsCubit? _cubit;
  _Stage _stage = _Stage.hidden;

  @override
  void initState() {
    super.initState();
    unawaited(_decide());
  }

  @override
  void dispose() {
    unawaited(_cubit?.close());
    super.dispose();
  }

  Future<void> _decide() async {
    // Not set up (e.g. in a test of the quiz alone): stay out of the way.
    if (!locator.isRegistered<ReminderRepository>() ||
        !locator.isRegistered<ReviewNotifications>()) {
      return;
    }
    if (!locator<ReviewNotifications>().isSupported) return;

    final ReminderRepository repository = locator<ReminderRepository>();
    if (!await repository.shouldOffer() || !mounted) return;
    // Counted as offered once seen: closing the quiz is an answer too.
    unawaited(repository.markOffered());
    setState(() {
      _cubit = locator<ReminderSettingsCubit>()..load();
      _stage = _Stage.offered;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = switch ((_stage, _cubit)) {
      (_Stage.offered, final ReminderSettingsCubit cubit) =>
        BlocConsumer<ReminderSettingsCubit, ReminderSettingsState>(
          bloc: cubit,
          listenWhen: (previous, current) =>
              previous.settings.isEnabled != current.settings.isEnabled,
          listener: (context, state) {
            if (state.settings.isEnabled) {
              setState(() => _stage = _Stage.enabled);
            }
          },
          builder: (context, state) => _Offer(
            isBusy: state.isBusy,
            isDenied: state.status == .permissionDenied,
            onAccept: () => unawaited(cubit.setEnabled(isEnabled: true)),
            onDismiss: () => setState(() => _stage = _Stage.dismissed),
          ),
        ),
      (_Stage.enabled, final ReminderSettingsCubit enabled) => _Enabled(
        time: formatReminderTime(context, enabled.state.settings),
      ),
      _ => const SizedBox(width: double.infinity),
    };

    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      alignment: Alignment.topCenter,
      child: child,
    );
  }
}

class _Offer extends StatelessWidget {
  const _Offer({
    required this.isBusy,
    required this.isDenied,
    required this.onAccept,
    required this.onDismiss,
  });

  final bool isBusy;

  /// The system said no: there's nothing more to do here than say where to
  /// turn them on.
  final bool isDenied;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconTile(icon: AppIcons.notifications, size: 36),
                const Gap(AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.reminderOfferTitle,
                        style: context.textTheme.titleSmall,
                      ),
                      const Gap(AppSpacing.xs),
                      Text(
                        isDenied
                            ? l10n.remindersPermissionDenied
                            : l10n.reminderOfferMessage,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.lg),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                AppButton.text(
                  onPressed: isBusy ? null : onDismiss,
                  label: isDenied
                      ? l10n.reminderOfferOk
                      : l10n.reminderOfferDismiss,
                ),
                if (!isDenied)
                  AppButton.tonal(
                    onPressed: onAccept,
                    isLoading: isBusy,
                    icon: AppIcons.notifications,
                    label: l10n.reminderOfferAccept,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Enabled extends StatelessWidget {
  const _Enabled({required this.time});

  final String time;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.statusSuccessBg,
          borderRadius: const BorderRadius.all(
            Radius.circular(AppSpacing.lg),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              Icon(
                AppIcons.checkCircle,
                fill: 1,
                color: colors.statusSuccess,
              ),
              const Gap(AppSpacing.md),
              Expanded(
                child: Text(
                  context.l10n.reminderOfferEnabled(time),
                  style: context.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
