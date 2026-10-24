import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/backup/domain/enums/backup_step.dart';
import 'package:mindflow/l10n/l10n.dart';

/// What a running backup or restore is doing, with a bar and the percent
/// done while a transfer knows its size.
class BackupProgress extends StatelessWidget {
  const BackupProgress({required this.step, required this.progress, super.key});

  final BackupStep step;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final double? progress = this.progress;
    final String label = switch (step) {
      .preparing => l10n.backupStepPreparing,
      .uploading => l10n.backupStepUploading,
      .downloading => l10n.backupStepDownloading,
      .restoring => l10n.backupStepRestoring,
    };
    final String? percent = progress == null
        ? null
        : NumberFormat.percentPattern(
            Localizations.localeOf(context).toString(),
          ).format(progress);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: context.textTheme.labelLarge)),
            if (percent != null)
              Text(
                percent,
                style: context.textTheme.labelLarge?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
          ],
        ),
        const Gap(AppSpacing.md),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.sm),
          // Without a size, it moves on its own: the step is still going.
          child: LinearProgressIndicator(
            value: progress,
            minHeight: AppSpacing.sm,
            semanticsLabel: label,
            semanticsValue: percent,
          ),
        ),
        const Gap(AppSpacing.md),
        Text(
          l10n.backupKeepOpen,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
