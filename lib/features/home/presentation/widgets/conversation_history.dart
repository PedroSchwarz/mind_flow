import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_color.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_label.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

/// Sliver with the most recent conversations, or [emptyMessage] when there
/// are none. Place it inside a [CustomScrollView].
class ConversationHistory extends StatelessWidget {
  const ConversationHistory({
    required this.conversations,
    required this.emptyMessage,
    super.key,
  });

  final List<Conversation> conversations;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (conversations.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Padding(
            padding: const .only(top: AppSpacing.xxxl),
            child: Text(emptyMessage, style: context.textTheme.bodyLarge),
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

        return ListTile(
          isThreeLine: true,
          contentPadding: .zero,
          leading: CircleAvatar(
            backgroundColor: conversation.interest?.unselectedColor,
            child: const Icon(Icons.chat_bubble_outline),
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
                ),
            ],
          ),
        );
      },
    );
  }
}
