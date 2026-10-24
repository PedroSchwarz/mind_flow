import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/presentation/bloc/reminder_settings_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Whether to be reminded about due cards, and when.
class ReminderSettingsPage extends StatefulWidget {
  const ReminderSettingsPage({super.key});

  static const String routeName = 'reminders';

  @override
  State<ReminderSettingsPage> createState() => _ReminderSettingsPageState();
}

class _ReminderSettingsPageState extends State<ReminderSettingsPage> {
  late final ReminderSettingsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ReminderSettingsCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  Future<void> _pickTime(ReminderSettings settings) async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: settings.hour, minute: settings.minute),
    );
    if (time == null) return;
    await _cubit.setTime(hour: time.hour, minute: time.minute);
  }

  void _onStatusChanged(BuildContext context, ReminderSettingsState state) {
    final AppLocalizations l10n = context.l10n;
    final String? message = switch (state.status) {
      .permissionDenied => l10n.remindersPermissionDenied,
      .saveFailed => l10n.profileSaveError,
      .idle || .saving => null,
    };
    if (message == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<ReminderSettingsCubit, ReminderSettingsState>(
      bloc: _cubit,
      listenWhen: (previous, current) => previous.status != current.status,
      listener: _onStatusChanged,
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.remindersTitle)),
        body: ContentWidth(
          maxWidth: AppLayout.formWidth,
          builder: (context, insets) =>
              BlocBuilder<ReminderSettingsCubit, ReminderSettingsState>(
                bloc: _cubit,
                builder: (context, state) {
                  final ReminderSettings settings = state.settings;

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
                      SettingsGroup(
                        children: [
                          SettingsRow(
                            icon: AppIcons.notifications,
                            title: l10n.remindersEnabled,
                            subtitle: l10n.remindersEnabledSubtitle,
                            enabled: !state.isBusy,
                            onTap: () => unawaited(
                              _cubit.setEnabled(isEnabled: !settings.isEnabled),
                            ),
                            trailing: Switch(
                              value: settings.isEnabled,
                              onChanged: state.isBusy
                                  ? null
                                  : (isEnabled) => unawaited(
                                      _cubit.setEnabled(isEnabled: isEnabled),
                                    ),
                            ),
                          ),
                          SettingsRow(
                            enabled: settings.isEnabled && !state.isBusy,
                            icon: AppIcons.schedule,
                            title: l10n.remindersTime,
                            subtitle: formatReminderTime(context, settings),
                            showChevron: true,
                            onTap: () => unawaited(_pickTime(settings)),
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

/// The reminder time the way the device writes times: 7:00 PM or 19:00.
String formatReminderTime(BuildContext context, ReminderSettings settings) {
  return MaterialLocalizations.of(context).formatTimeOfDay(
    TimeOfDay(hour: settings.hour, minute: settings.minute),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
}
