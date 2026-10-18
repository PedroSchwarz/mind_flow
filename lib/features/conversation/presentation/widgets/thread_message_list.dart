import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

/// The thread, oldest message at the top.
///
/// The list is reversed: it starts at the bottom (the latest message) without
/// measuring or jumping, and new messages keep it there.
class ThreadMessageList extends StatelessWidget {
  const ThreadMessageList({required this.messages, this.pending, super.key});

  final List<ConversationMessage> messages;

  /// A message sent but not answered yet, shown with a "thinking" bubble.
  final String? pending;

  @override
  Widget build(BuildContext context) {
    // Index 0 is the bottom of the screen.
    final List<Widget Function()> items = [
      if (pending case final String pending?) ...[
        () => const _ThinkingBubble(),
        () => _Bubble(role: .user, text: pending),
      ],
      for (final ConversationMessage message in messages.reversed)
        () => _Bubble(
          key: ValueKey(message.id),
          role: message.role,
          text: message.text,
        ),
    ];

    return ListView.separated(
      reverse: true,
      padding: const .all(AppSpacing.xl),
      itemCount: items.length,
      separatorBuilder: (context, index) => const Gap(AppSpacing.md),
      itemBuilder: (context, index) => items[index](),
    );
  }
}

const BorderRadius _bubbleRadius = .all(.circular(AppSpacing.xl));

class _Bubble extends StatelessWidget {
  const _Bubble({required this.role, required this.text, super.key});

  final MessageRole role;
  final String text;

  @override
  Widget build(BuildContext context) {
    final isUser = role == MessageRole.user;

    return _BubbleFrame(
      alignment: isUser ? .centerRight : .centerLeft,
      color: isUser
          ? context.colors.interactiveSecondary
          : context.colors.backgroundCard,
      child: isUser
          ? SelectableText(
              text,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colors.onInteractiveSecondary,
              ),
            )
          : MarkdownBody(data: text, selectable: true),
    );
  }
}

class _ThinkingBubble extends StatelessWidget {
  const _ThinkingBubble();

  @override
  Widget build(BuildContext context) {
    return _BubbleFrame(
      alignment: .centerLeft,
      color: context.colors.backgroundCard,
      // The shimmer repaints every frame; keep that inside the bubble.
      child: RepaintBoundary(
        child: Shimmer.fromColors(
          baseColor: context.colors.textTertiary,
          highlightColor: context.colors.textPrimary,
          child: Text(context.l10n.answerLoadingTitle),
        ),
      ),
    );
  }
}

class _BubbleFrame extends StatelessWidget {
  const _BubbleFrame({
    required this.alignment,
    required this.color,
    required this.child,
  });

  final AlignmentGeometry alignment;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.85,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(color: color, borderRadius: _bubbleRadius),
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.lg,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
