import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Asks whether to take a photo or pick one; `null` when dismissed.
Future<ImageSource?> showPhotoSourceSheet(BuildContext context) {
  return showModalBottomSheet<ImageSource>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) {
      final AppLocalizations l10n = context.l10n;
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: .min,
            crossAxisAlignment: .stretch,
            children: [
              Padding(
                padding: const .fromLTRB(
                  AppSpacing.xl,
                  AppSpacing.none,
                  AppSpacing.xl,
                  AppSpacing.md,
                ),
                child: PageHeading(
                  title: l10n.learnFromPhoto,
                  message: l10n.learnFromPhotoMessage,
                ),
              ),
              ListTile(
                leading: const Icon(AppIcons.photoCamera),
                title: Text(l10n.learnPhotoCamera),
                onTap: () => Navigator.of(context).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(AppIcons.photoLibrary),
                title: Text(l10n.learnPhotoLibrary),
                onTap: () => Navigator.of(context).pop(ImageSource.gallery),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      );
    },
  );
}
