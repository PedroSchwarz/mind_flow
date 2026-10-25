import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/presentation/widgets/attachment_chip.dart';
import 'package:mindflow/features/conversation/presentation/widgets/attachment_picker.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Text field and send button pinned under the thread, on a card-colored
/// bar so it reads as separate from the messages. A paperclip attaches a
/// photo or PDF, shown above the field until it's sent.
class ThreadComposer extends StatelessWidget {
  const ThreadComposer({
    required this.controller,
    required this.canSend,
    required this.onChanged,
    required this.onSend,
    required this.onAttachmentChanged,
    this.attachment,
    this.canAttach = true,
    this.insets = EdgeInsets.zero,
    super.key,
  });

  /// Added to the sides, to line the field up with a centered thread.
  final EdgeInsets insets;

  final TextEditingController controller;
  final bool canSend;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  /// The attachment waiting to be sent.
  final Attachment? attachment;

  /// Called with a picked attachment, or `null` when it's taken off.
  final ValueChanged<Attachment?> onAttachmentChanged;

  /// False while a message is being answered.
  final bool canAttach;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.backgroundCard,
        border: Border(top: BorderSide(color: colors.borderSubtle)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding:
              const EdgeInsets.fromLTRB(
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
              ) +
              insets,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (attachment case final Attachment attachment?)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.none,
                    AppSpacing.none,
                    AppSpacing.md,
                  ),
                  child: AttachmentChip(
                    attachment: attachment,
                    onRemove: () => onAttachmentChanged(null),
                  ),
                ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // As tall as a one-line field, so they line up.
                  SizedBox(
                    height: 52,
                    child: AttachButton(
                      enabled: canAttach,
                      onPicked: onAttachmentChanged,
                    ),
                  ),
                  const Gap(AppSpacing.xs),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      decoration: InputDecoration(
                        hintText: l10n.threadMessageHint,
                        fillColor: colors.backgroundPage,
                      ),
                      minLines: 1,
                      maxLines: 5,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                  ),
                  const Gap(AppSpacing.md),
                  // As tall as a one-line field, so they line up.
                  SizedBox.square(
                    dimension: 52,
                    child: IconButton.filled(
                      tooltip: l10n.threadSend,
                      onPressed: canSend ? onSend : null,
                      style: IconButton.styleFrom(
                        backgroundColor: colors.interactivePrimary,
                        foregroundColor: colors.onInteractivePrimary,
                        disabledBackgroundColor: colors.interactiveDisabled,
                        disabledForegroundColor: colors.onInteractiveDisabled,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSpacing.lg),
                          ),
                        ),
                      ),
                      icon: const Icon(AppIcons.send, fill: 1),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
