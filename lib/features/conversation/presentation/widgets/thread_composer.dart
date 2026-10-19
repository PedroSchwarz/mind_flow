import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Text field and send button pinned under the thread.
class ThreadComposer extends StatelessWidget {
  const ThreadComposer({
    required this.controller,
    required this.canSend,
    required this.onChanged,
    required this.onSend,
    super.key,
  });

  final TextEditingController controller;
  final bool canSend;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.md,
        ),
        child: Row(
          crossAxisAlignment: .end,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                decoration: .new(hint: Text(l10n.threadMessageHint)),
                minLines: 1,
                maxLines: 5,
                textCapitalization: .sentences,
              ),
            ),
            const Gap(AppSpacing.md),
            IconButton.filled(
              tooltip: l10n.threadSend,
              onPressed: canSend ? onSend : null,
              icon: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
