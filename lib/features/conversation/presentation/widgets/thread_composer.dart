import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Text field and send button pinned under the thread, on a card-colored
/// bar so it reads as separate from the messages.
class ThreadComposer extends StatelessWidget {
  const ThreadComposer({
    required this.controller,
    required this.canSend,
    required this.onChanged,
    required this.onSend,
    this.insets = EdgeInsets.zero,
    super.key,
  });

  /// Added to the sides, to line the field up with a centered thread.
  final EdgeInsets insets;

  final TextEditingController controller;
  final bool canSend;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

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
                AppSpacing.xl,
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
              ) +
              insets,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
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
        ),
      ),
    );
  }
}
