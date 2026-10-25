import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/l10n/l10n.dart';

/// An attachment as a small preview: the photo, or the PDF's name. With
/// [onRemove], it's waiting to be sent and can be taken off.
class AttachmentChip extends StatelessWidget {
  const AttachmentChip({required this.attachment, this.onRemove, super.key});

  final Attachment attachment;
  final VoidCallback? onRemove;

  static const double _thumbnail = 48;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final VoidCallback? onRemove = this.onRemove;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colors.backgroundMuted,
        borderRadius: BorderRadius.circular(AppSpacing.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.md),
            child: attachment.isImage
                ? Image.memory(
                    attachment.bytes,
                    width: _thumbnail,
                    height: _thumbnail,
                    fit: BoxFit.cover,
                    // Decoded at the size shown, not the camera's.
                    cacheWidth:
                        (_thumbnail * MediaQuery.devicePixelRatioOf(context))
                            .round(),
                    semanticLabel: context.l10n.attachedPhoto,
                  )
                : SizedBox.square(
                    dimension: _thumbnail,
                    child: ColoredBox(
                      color: colors.statusErrorBg,
                      child: Icon(
                        AppIcons.pictureAsPdf,
                        color: colors.statusError,
                      ),
                    ),
                  ),
          ),
          if (!attachment.isImage) ...[
            const Gap(AppSpacing.md),
            Flexible(
              child: Text(
                attachment.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelLarge,
              ),
            ),
          ],
          if (onRemove != null)
            IconButton(
              tooltip: context.l10n.attachRemove,
              onPressed: onRemove,
              visualDensity: VisualDensity.compact,
              icon: const Icon(AppIcons.close),
            )
          else
            const Gap(AppSpacing.sm),
        ],
      ),
    );
  }
}
