import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_color.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_label.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

/// The most recent conversations, or [emptyMessage] when there are none.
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
      return Text(emptyMessage, style: context.textTheme.bodyLarge);
    }

    final AppLocalizations l10n = context.l10n;

    // At most a handful of rows inside the page's scroll view.
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: .zero,
      itemCount: conversations.length,
      itemBuilder: (context, index) {
        final Conversation conversation = conversations[index];

        return ListTile(
          contentPadding: .zero,
          leading: CircleAvatar(
            backgroundColor: conversation.interest?.color.withValues(
              alpha: 0.16,
            ),
            child: const Icon(Icons.chat_bubble_outline),
          ),
          title: Text(conversation.question, maxLines: 1, overflow: .ellipsis),
          subtitle: Text(conversation.answer, maxLines: 2, overflow: .ellipsis),
          trailing: conversation.interest == null
              ? null
              : Text(
                  conversation.interest!.label(l10n),
                  style: context.textTheme.labelSmall,
                ),
        );
      },
    );
  }
}
