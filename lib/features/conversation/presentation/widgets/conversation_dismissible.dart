import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Swipe [child] to the start to delete the conversation [id]. No dialog
/// first: a snackbar offers to undo it instead, for as long as the
/// repository waits before deleting.
class ConversationDismissible extends StatelessWidget {
  const ConversationDismissible({
    required this.id,
    required this.onDelete,
    required this.onUndo,
    required this.child,
    this.isLesson = false,
    super.key,
  });

  final String id;

  /// Called once the user swiped the row away.
  final VoidCallback onDelete;

  /// Called when the user takes the deletion back.
  final VoidCallback onUndo;

  /// Whether the row is a lesson, which the snackbar names.
  final bool isLesson;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Dismissible(
      key: ValueKey(id),
      direction: .endToStart,
      onDismissed: (_) => _delete(context),
      background: ColoredBox(
        color: colorScheme.error,
        child: Align(
          alignment: .centerRight,
          child: Padding(
            padding: const .symmetric(horizontal: AppSpacing.xl),
            child: Icon(
              AppIcons.delete,
              color: colorScheme.onError,
              semanticLabel: context.l10n.conversationDeleteAction,
            ),
          ),
        ),
      ),
      child: child,
    );
  }

  void _delete(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    unawaited(HapticFeedback.mediumImpact());
    onDelete();
    ScaffoldMessenger.of(context)
      // A second deletion replaces the first's snackbar; that one is still
      // deleted when its own time is up.
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isLesson ? l10n.lessonDeleted : l10n.conversationDeleted,
          ),
          action: SnackBarAction(label: l10n.undo, onPressed: onUndo),
          // An action would keep it open, past the time to undo.
          persist: false,
          duration: ConversationRepository.undoWindow,
        ),
      );
  }
}
