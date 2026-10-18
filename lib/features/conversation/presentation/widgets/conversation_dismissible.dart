import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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

  static Future<bool> _confirmDelete(BuildContext context) async {
    final AppLocalizations l10n = context.l10n;
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.conversationDeleteTitle),
        content: Text(l10n.conversationDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => context.pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => context.pop(true),
            child: Text(l10n.conversationDeleteAction),
          ),
        ],
      ),
    );
    // Dismissing the dialog by tapping outside counts as cancel.
    return confirmed ?? false;
  }
}
