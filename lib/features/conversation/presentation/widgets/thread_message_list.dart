import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explainable_markdown.dart';
import 'package:mindflow/features/conversation/presentation/widgets/attachment_chip.dart';
import 'package:mindflow/features/conversation/presentation/widgets/study_notes.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// The thread, oldest message at the top.
///
/// The list is reversed: it starts at the bottom (the latest message) without
/// measuring or jumping, and new messages keep it there.
class ThreadMessageList extends StatelessWidget {
  const ThreadMessageList({
    required this.messages,
    required this.onFollowUp,
    this.conversation,
    this.practiceLanguage,
    this.pending,
    this.pendingAttachment,
    this.attachments = const {},
    this.partialAnswer = '',
    this.isWritingNotes = false,
    this.insets = EdgeInsets.zero,
    super.key,
  });

  final List<ConversationMessage> messages;

  /// Added to the sides, to center the thread on wide windows.
  final EdgeInsets insets;

  /// The thread's conversation, for explaining a selection in an answer;
  /// `null` while a new lesson isn't saved yet.
  final Conversation? conversation;

  /// The voice for phrases marked to be spoken; also known while a new
  /// lesson isn't saved yet.
  final PracticeLanguage? practiceLanguage;

  /// A message sent but not answered yet, shown with a "thinking" bubble
  /// until [partialAnswer] starts.
  final String? pending;

  /// The attachment sent with [pending], shown above it; empty [pending]
  /// while its subject is being named.
  final Attachment? pendingAttachment;

  /// Attachments sent while the thread is open, by the id of their question.
  final Map<String, Attachment> attachments;

  /// The answer to [pending] written so far.
  final String partialAnswer;

  /// Study notes are being written for the latest answer.
  final bool isWritingNotes;

  /// Called with a suggested question tapped under the latest answer, or
  /// asked about a selection in any answer.
  final ValueChanged<String> onFollowUp;

  @override
  Widget build(BuildContext context) {
    final ConversationMessage? latest = messages.lastOrNull;

    // Index 0 is the bottom of the screen.
    final List<Widget Function()> items = [
      if (pending case final String pending?) ...[
        if (partialAnswer.isEmpty)
          () => const _ThinkingBubble()
        else
          () => _AnswerBubble(
            text: partialAnswer,
            conversation: conversation,
            practiceLanguage: practiceLanguage,
          ),
        if (pending.isNotEmpty) () => _QuestionBubble(text: pending),
        if (pendingAttachment case final Attachment attachment?)
          () => _AttachmentBubble(attachment: attachment),
      ],
      for (final ConversationMessage message in messages.reversed) ...[
        switch (message.role) {
          .user => () => _QuestionBubble(
            key: ValueKey(message.id),
            text: message.text,
          ),
          .model => () {
            final bool isLatest = message == latest && pending == null;
            return _AnswerBubble(
              key: ValueKey(message.id),
              text: message.text,
              conversation: conversation,
              practiceLanguage: practiceLanguage,
              onAsk: onFollowUp,
              insights: message.insights,
              isLatest: isLatest,
              isWritingNotes: isLatest && isWritingNotes,
              onFollowUp: isLatest ? onFollowUp : null,
            );
          },
        },
        // Above its question: the list runs bottom up.
        if (attachments[message.id] case final Attachment attachment?)
          () => _AttachmentBubble(
            key: ValueKey('${message.id}-attachment'),
            attachment: attachment,
          ),
      ],
    ];

    return ListView.separated(
      reverse: true,
      padding: const EdgeInsets.all(AppSpacing.xl) + insets,
      itemCount: items.length,
      separatorBuilder: (context, index) => const Gap(AppSpacing.md),
      itemBuilder: (context, index) => items[index](),
    );
  }
}

/// Rounded, with the corner nearest the speaker tucked in.
const BorderRadius _questionRadius = .only(
  topLeft: .circular(AppSpacing.xl),
  topRight: .circular(AppSpacing.xl),
  bottomLeft: .circular(AppSpacing.xl),
  bottomRight: .circular(AppSpacing.sm),
);
const BorderRadius _answerRadius = .only(
  topLeft: .circular(AppSpacing.sm),
  topRight: .circular(AppSpacing.xl),
  bottomLeft: .circular(AppSpacing.xl),
  bottomRight: .circular(AppSpacing.xl),
);

class _QuestionBubble extends StatelessWidget {
  const _QuestionBubble({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return _BubbleFrame(
      alignment: .centerRight,
      color: context.colors.interactiveSecondary,
      radius: _questionRadius,
      child: SelectableText(
        text,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colors.onInteractiveSecondary,
        ),
      ),
    );
  }
}

/// An attachment sent with a question, on the learner's side: the photo,
/// or the PDF's name.
class _AttachmentBubble extends StatelessWidget {
  const _AttachmentBubble({required this.attachment, super.key});

  final Attachment attachment;

  static const double _width = 220;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .centerRight,
      child: attachment.isImage
          ? ClipRRect(
              borderRadius: _questionRadius,
              child: Image.memory(
                attachment.bytes,
                width: _width,
                fit: BoxFit.cover,
                // Decoded at the size shown, not the camera's.
                cacheWidth: (_width * MediaQuery.devicePixelRatioOf(context))
                    .round(),
                semanticLabel: context.l10n.attachedPhoto,
              ),
            )
          : ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _width + 60),
              child: AttachmentChip(attachment: attachment),
            ),
    );
  }
}

/// An answer with its study notes. Only the latest one opens its takeaways
/// and offers questions to ask next; older ones keep theirs collapsed.
class _AnswerBubble extends StatelessWidget {
  const _AnswerBubble({
    required this.text,
    this.conversation,
    this.practiceLanguage,
    this.onAsk,
    this.insights,
    this.isLatest = false,
    this.isWritingNotes = false,
    this.onFollowUp,
    super.key,
  });

  final String text;
  final Conversation? conversation;
  final PracticeLanguage? practiceLanguage;
  final ValueChanged<String>? onAsk;
  final AnswerInsights? insights;
  final bool isLatest;
  final bool isWritingNotes;
  final ValueChanged<String>? onFollowUp;

  @override
  Widget build(BuildContext context) {
    final AnswerInsights? insights = this.insights;

    return _BubbleFrame(
      alignment: .centerLeft,
      color: context.colors.backgroundCard,
      radius: _answerRadius,
      border: context.colors.borderSubtle,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          ExplainableMarkdown(
            data: text,
            conversation: conversation,
            practiceLanguage: practiceLanguage,
            onAsk: onAsk,
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            alignment: .topCenter,
            child: switch ((insights, isWritingNotes)) {
              (final AnswerInsights insights?, _) => Padding(
                padding: const .only(top: AppSpacing.xl),
                child: StudyNotes(
                  insights: insights,
                  initiallyExpanded: isLatest,
                  onFollowUp: onFollowUp,
                ),
              ),
              (null, true) => const Padding(
                padding: .only(top: AppSpacing.xl),
                child: StudyNotesPlaceholder(),
              ),
              (null, false) => const SizedBox(width: .infinity),
            },
          ),
        ],
      ),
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
      radius: _answerRadius,
      border: context.colors.borderSubtle,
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
    required this.radius,
    required this.child,
    this.border,
  });

  final AlignmentGeometry alignment;
  final Color color;
  final BorderRadius radius;
  final Widget child;

  /// An outline, for bubbles on the card color.
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: LayoutBuilder(
        builder: (context, constraints) => ConstrainedBox(
          constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.85),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: radius,
              border: switch (border) {
                final Color border => Border.all(color: border),
                null => null,
              },
            ),
            child: Padding(
              padding: const .symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.lg,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
