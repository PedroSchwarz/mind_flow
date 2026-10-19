import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/widgets/confirm_dialog.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Swipe [child] to the start to delete the conversation [id], after the
/// user confirms in a dialog.
class ConversationDismissible extends StatelessWidget {
  const ConversationDismissible({
    required this.id,
    required this.onDelete,
    required this.child,
    super.key,
  });

  final String id;

  /// Called after the user swiped the row away and confirmed.
  final VoidCallback onDelete;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Dismissible(
      key: ValueKey(id),
      direction: .endToStart,
      confirmDismiss: (_) => _confirmDelete(context),
      onDismissed: (_) => onDelete(),
      background: ColoredBox(
        color: colorScheme.error,
        child: Align(
          alignment: .centerRight,
          child: Padding(
            padding: const .symmetric(horizontal: AppSpacing.xl),
            child: Icon(
              Icons.delete_outline,
              color: colorScheme.onError,
              semanticLabel: context.l10n.conversationDeleteAction,
            ),
          ),
        ),
      ),
      child: child,
    );
  }

  static Future<bool> _confirmDelete(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    return showConfirmDialog(
      context,
      title: l10n.conversationDeleteTitle,
      message: l10n.conversationDeleteMessage,
      action: l10n.conversationDeleteAction,
    );
  }
}
