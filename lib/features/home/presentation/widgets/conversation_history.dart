import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/presentation/widgets/conversation_dismissible.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_icon.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// Sliver with the most recent conversations, or [emptyMessage] when there
/// are none. Place it inside a [CustomScrollView].
class ConversationHistory extends StatelessWidget {
  const ConversationHistory({
    required this.onTap,
    required this.onDelete,
    required this.onUndoDelete,
    required this.conversations,
    required this.emptyMessage,
    super.key,
  });

  final ValueChanged<Conversation> onTap;

  /// Called after the user swiped a row away.
  final ValueChanged<Conversation> onDelete;

  /// Called when the user takes a deletion back.
  final ValueChanged<Conversation> onUndoDelete;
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

    return SliverList.separated(
      itemCount: conversations.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final Conversation conversation = conversations[index];

        return ConversationDismissible(
          id: conversation.id,
          onDelete: () => onDelete(conversation),
          onUndo: () => onUndoDelete(conversation),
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
                    label: Text(
                      l10n.interestGeneral,
                      style: context.textTheme.labelSmall,
                    ),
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
