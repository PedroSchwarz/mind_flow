import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/speech/speak_links.dart';
import 'package:mindflow/features/conversation/presentation/extensions/learning_level_label.dart';
import 'package:mindflow/features/conversation/presentation/widgets/conversation_dismissible.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Sliver with the conversations grouped by day. Each day's header stays
/// pinned while its conversations scroll, then leaves with them. Place it
/// inside a [CustomScrollView].
class HistoryConversationList extends StatelessWidget {
  const HistoryConversationList({
    required this.days,
    required this.today,
    required this.onTap,
    required this.onDelete,
    required this.onUndoDelete,
    super.key,
  });

  final List<HistoryDay> days;

  /// Local midnight of the current day: names the "Today" and "Yesterday"
  /// headers.
  final DateTime today;
  final ValueChanged<Conversation> onTap;

  /// Called after the user swiped a row away.
  final ValueChanged<ConversationSummary> onDelete;

  /// Called when the user takes a deletion back.
  final ValueChanged<ConversationSummary> onUndoDelete;

  /// Narrower than this, a card's preview gets cramped.
  static const double minTileWidth = 340;

  Widget _tile(ConversationSummary summary) {
    // Clipped, so the delete background keeps the corners.
    return ClipRRect(
      key: ValueKey(summary.conversation.id),
      borderRadius: HistoryConversationTile.radius,
      child: ConversationDismissible(
        id: summary.conversation.id,
        onDelete: () => onDelete(summary),
        onUndo: () => onUndoDelete(summary),
        child: HistoryConversationTile(
          summary: summary,
          onTap: () => onTap(summary.conversation),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        for (final HistoryDay(:day, :conversations) in days)
          SliverMainAxisGroup(
            key: ValueKey(day),
            slivers: [
              PinnedHeaderSliver(
                child: _DayHeader(label: _dayLabel(context, day)),
              ),
              SliverPadding(
                padding: const .symmetric(horizontal: AppSpacing.xl),
                // As many columns as fit at a comfortable width: one on a
                // phone, up to three on a wide window.
                sliver: SliverLayoutBuilder(
                  builder: (context, constraints) {
                    final int columns =
                        (constraints.crossAxisExtent / minTileWidth)
                            .floor()
                            .clamp(1, 3);
                    final int rows = (conversations.length / columns).ceil();
                    return SliverList.separated(
                      itemCount: rows,
                      separatorBuilder: (context, index) =>
                          const Gap(AppSpacing.md),
                      itemBuilder: (context, row) {
                        final List<ConversationSummary> inRow = conversations
                            .skip(row * columns)
                            .take(columns)
                            .toList();
                        if (columns == 1) return _tile(inRow.single);
                        // A row's cards share its tallest one's height.
                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: .stretch,
                            children: [
                              for (int i = 0; i < columns; i++) ...[
                                if (i > 0) const Gap(AppSpacing.md),
                                Expanded(
                                  child: i < inRow.length
                                      ? _tile(inRow[i])
                                      : const SizedBox.shrink(),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
      ],
    );
  }

  String _dayLabel(BuildContext context, DateTime day) {
    final AppLocalizations l10n = context.l10n;
    final locale = Localizations.localeOf(context).toString();
    // Calendar days, not 24-hour spans, so DST changes don't shift them.
    final yesterday = DateTime(today.year, today.month, today.day - 1);

    if (day == today) return l10n.historyToday;
    if (day == yesterday) return l10n.historyYesterday;
    // The year only when it's not the current one.
    return day.year == today.year
        ? DateFormat.MMMMEEEEd(locale).format(day)
        : DateFormat.yMMMMEEEEd(locale).format(day);
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      // Opaque, so the rows don't show through while they scroll under.
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const .fromLTRB(
          AppSpacing.xl,
          AppSpacing.xl,
          AppSpacing.xl,
          AppSpacing.md,
        ),
        child: Semantics(
          header: true,
          child: Text(
            label,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

/// One conversation: its interest (and level, for a lesson), when it was last
/// active, the opening question and answer, and how many follow-ups it had.
class HistoryConversationTile extends StatelessWidget {
  const HistoryConversationTile({
    required this.summary,
    required this.onTap,
    super.key,
  });

  final ConversationSummary summary;
  final VoidCallback onTap;

  static const BorderRadius radius = .all(.circular(AppSpacing.xl));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final Conversation conversation = summary.conversation;
    final UserInterest? interest = conversation.interest;
    final LearningLevel? level = conversation.level;
    final Color secondary = context.colors.textSecondary;
    final String time = DateFormat.jm(
      Localizations.localeOf(context).toString(),
    ).format(summary.lastActivityAt.toLocal());

    return Material(
      color: context.colors.backgroundCard,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: context.colors.borderSubtle),
      ),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const .all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: .start,
            children: [
              IconTile(
                icon: interest?.icon(context) ?? AppIcons.chatBubble,
                background: interest?.unselectedColor(context),
                foreground: interest == null
                    ? null
                    : context.colors.textPrimary,
              ),
              const Gap(AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            [
                              interest?.label(context) ?? l10n.interestGeneral,
                              if (level != null)
                                l10n.lessonLevel(level.label(l10n)),
                            ].join(' · '),
                            style: context.textTheme.labelMedium?.copyWith(
                              color: secondary,
                            ),
                          ),
                        ),
                        const Gap(AppSpacing.md),
                        Text(
                          time,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: secondary,
                          ),
                        ),
                      ],
                    ),
                    const Gap(AppSpacing.sm),
                    Text(
                      conversation.question,
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: context.textTheme.titleSmall,
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      withoutSpeakLinks(conversation.answer),
                      maxLines: 3,
                      overflow: .ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: secondary,
                      ),
                    ),
                    if (summary.followUpCount > 0) ...[
                      const Gap(AppSpacing.md),
                      Row(
                        children: [
                          Icon(
                            AppIcons.forum,
                            size: AppSpacing.xl,
                            color: secondary,
                          ),
                          const Gap(AppSpacing.sm),
                          Text(
                            l10n.answerFollowUpCount(summary.followUpCount),
                            style: context.textTheme.labelSmall?.copyWith(
                              color: secondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
