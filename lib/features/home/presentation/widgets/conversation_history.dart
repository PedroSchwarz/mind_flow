import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_color.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_icon.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_label.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

/// Sliver with the most recent conversations, or [emptyMessage] when there
/// are none. Place it inside a [CustomScrollView].
class ConversationHistory extends StatelessWidget {
  const ConversationHistory({
    required this.onTap,
    required this.onDelete,
    required this.conversations,
    required this.emptyMessage,
    super.key,
  });

  final ValueChanged<Conversation> onTap;

  /// Called after the user swiped a row away and confirmed.
  final ValueChanged<Conversation> onDelete;
  final List<Conversation> conversations;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (conversations.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const .only(top: AppSpacing.xxxl),
            child: Text(
              emptyMessage,
              style: context.textTheme.bodyLarge,
              textAlign: .center,
            ),
          ),
        ),
      );
    }

    final AppLocalizations l10n = context.l10n;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SliverList.separated(
      itemCount: conversations.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final Conversation conversation = conversations[index];

        return Dismissible(
          key: ValueKey(conversation.id),
          direction: .endToStart,
          confirmDismiss: (_) => _confirmDelete(context),
          onDismissed: (_) => onDelete(conversation),
          background: ColoredBox(
            color: colorScheme.error,
            child: Align(
              alignment: .centerRight,
              child: Padding(
                padding: const .symmetric(horizontal: AppSpacing.xl),
                child: Icon(
                  Icons.delete_outline,
                  color: colorScheme.onError,
                  semanticLabel: l10n.conversationDeleteAction,
                ),
              ),
            ),
          ),
          child: ListTile(
            onTap: () => onTap(conversation),
            tileColor: context.colors.backgroundCard,
            isThreeLine: true,
            leading: CircleAvatar(
              backgroundColor: conversation.interest?.unselectedColor,
              child: Icon(
                conversation.interest?.icon ?? Icons.chat_bubble_outline,
              ),
            ),
            title: Text(
              conversation.question,
              maxLines: 1,
              overflow: .ellipsis,
              style: context.textTheme.titleSmall,
            ),
            subtitle: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  conversation.answer,
                  maxLines: 2,
                  overflow: .ellipsis,
                  style: context.textTheme.bodySmall,
                ),
                if (conversation.interest case final UserInterest interest?)
                  Chip(
                    label: Text(
                      interest.label(l10n),
                      style: context.textTheme.labelSmall,
                    ),
                    backgroundColor: interest.selectedColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: .circular(AppSpacing.xxxxl),
                    ),
                    visualDensity: .compact,
                  )
                else
                  Chip(
                    label: Text('General', style: context.textTheme.labelSmall),
                    backgroundColor: context.colors.borderDefault,
                    shape: RoundedRectangleBorder(
                      borderRadius: .circular(AppSpacing.xxxxl),
                    ),
                    visualDensity: .compact,
                  ),
              ],
            ),
          ),
        );
      },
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

/// Sliver placeholder shown while the history is read: [count] shimmering
/// rows the size of a conversation row.
class ConversationHistorySkeleton extends StatelessWidget {
  const ConversationHistorySkeleton({required this.count, super.key});

  final int count;

  static const double _rowHeight = 104;

  @override
  Widget build(BuildContext context) {
    final Widget row = SizedBox(
      height: _rowHeight,
      width: .infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          // Opaque mask: the shimmer only paints where this is.
          color: context.colors.backgroundCard,
          borderRadius: const .all(.circular(AppSpacing.md)),
        ),
      ),
    );

    return SliverToBoxAdapter(
      // One shimmer for every row, isolated so its per-frame repaint stays
      // out of the rest of the scroll view.
      child: RepaintBoundary(
        child: ExcludeSemantics(
          child: Shimmer.fromColors(
            baseColor: context.colors.borderSubtle,
            highlightColor: context.colors.borderDefault,
            child: Column(
              children: [
                for (int i = 0; i < count; i++) ...[
                  if (i > 0) const Gap(AppSpacing.md),
                  row,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
