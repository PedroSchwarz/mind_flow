import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/backup/data/models/backup_info.dart';
import 'package:mindflow/features/backup/presentation/bloc/backup_cubit.dart';
import 'package:mindflow/features/backup/presentation/widgets/backup_progress.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Backing up to the account and restoring from it, with when the last
/// backup was made and, while one runs, how far it is.
class BackupSection extends StatelessWidget {
  const BackupSection({
    required this.state,
    required this.onBackUp,
    required this.onRestore,
    required this.onAutoBackupChanged,
    this.enabled = true,
    super.key,
  });

  final BackupState state;
  final VoidCallback onBackUp;
  final VoidCallback onRestore;
  final ValueChanged<bool> onAutoBackupChanged;

  /// False while something else on the page changes the data.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return SettingsGroup(
      title: l10n.backupTitle,
      children: [
        SettingsRow(
          enabled: enabled && state.canBackUp,
          icon: AppIcons.cloudUpload,
          title: l10n.backupNow,
          subtitle: _lastBackup(context),
          onTap: onBackUp,
        ),
        SettingsRow(
          enabled: enabled && state.canRestore,
          icon: AppIcons.cloudDownload,
          title: l10n.backupRestore,
          subtitle: l10n.backupRestoreSubtitle,
          onTap: onRestore,
        ),
        SettingsRow(
          icon: AppIcons.cloudSync,
          title: l10n.backupAuto,
          subtitle: l10n.backupAutoSubtitle,
          trailing: Switch(
            value: state.isAutoBackupOn,
            onChanged: onAutoBackupChanged,
          ),
          onTap: () => onAutoBackupChanged(!state.isAutoBackupOn),
        ),
        if (state.isBusy)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.xl,
              AppSpacing.lg,
            ),
            child: BackupProgress(
              // Before the first report, where each one starts.
              step:
                  state.step ??
                  (state.status == .backingUp ? .preparing : .downloading),
              progress: state.progress,
            ),
          ),
      ],
    );
  }

  String _lastBackup(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return switch (state.check) {
      .checking => l10n.backupChecking,
      .failed => l10n.backupCheckFailed,
      .done => switch (state.lastBackup) {
        null => l10n.backupNever,
        final BackupInfo backup => l10n.backupLast(
          DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).add_jm().format(backup.updatedAt.toLocal()),
        ),
      },
    };
  }
}
