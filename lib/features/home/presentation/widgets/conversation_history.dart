import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/presentation/widgets/conversation_dismissible.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_icon.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/features/user/presentation/widgets/interest_tag.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

const BorderRadius _rowRadius = BorderRadius.all(
  Radius.circular(AppSpacing.xl),
);

/// Sliver with the most recent conversations as cards, or [emptyMessage]
/// when there are none. Place it inside a [CustomScrollView].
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
        child: EmptyState(
          icon: AppIcons.chatBubble,
          title: emptyMessage,
          compact: true,
        ),
      );
    }

    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      sliver: SliverList.separated(
        itemCount: conversations.length,
        separatorBuilder: (context, index) =>
            const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          final Conversation conversation = conversations[index];
          final UserInterest? interest = conversation.interest;

          // Clipped, so the delete background keeps the card's corners.
          return ClipRRect(
            borderRadius: _rowRadius,
            child: ConversationDismissible(
              id: conversation.id,
              onDelete: () => onDelete(conversation),
              onUndo: () => onUndoDelete(conversation),
              child: ListTile(
                onTap: () => onTap(conversation),
                tileColor: colors.backgroundCard,
                shape: RoundedRectangleBorder(
                  borderRadius: _rowRadius,
                  side: BorderSide(color: colors.borderSubtle),
                ),
                isThreeLine: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                ),
                leading: IconTile(
                  icon: interest?.icon ?? AppIcons.chatBubble,
                  background: interest?.unselectedColor,
                  foreground: interest == null ? null : colors.textPrimary,
                ),
                title: Text(
                  conversation.question,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall,
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(AppSpacing.xs),
                    Text(
                      conversation.answer,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    const Gap(AppSpacing.md),
                    InterestTag(
                      label: interest?.label(l10n) ?? l10n.interestGeneral,
                      color: interest?.unselectedColor,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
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
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          // Opaque mask: the shimmer only paints where this is.
          color: context.colors.backgroundCard,
          borderRadius: _rowRadius,
        ),
      ),
    );

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      sliver: SliverToBoxAdapter(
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
      ),
    );
  }
}
