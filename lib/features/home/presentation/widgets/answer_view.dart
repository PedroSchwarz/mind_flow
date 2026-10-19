import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explainable_markdown.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/features/conversation/presentation/widgets/study_notes.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// Sliver with the answer section: a skeleton until the answer starts, the
/// answer as it's written, a new or past answer with its study notes, or the
/// failure message. Nothing before the first question. Place
/// it inside a [CustomScrollView].
///
/// The title and close button of an answer stay pinned while its card is on
/// screen, then scroll away with it.
class AnswerView extends StatelessWidget {
  const AnswerView({
    required this.answer,
    required this.onDismissAnswer,
    required this.onDismissConversation,
    required this.onContinueConversation,
    required this.onAskFollowUp,
    super.key,
  });

  final AnswerState answer;
  final VoidCallback onDismissAnswer;
  final VoidCallback onDismissConversation;
  final ValueChanged<Conversation> onContinueConversation;

  /// Called with a suggested question tapped under the answer, to ask it in
  /// [Conversation]'s thread.
  final void Function(Conversation conversation, String question) onAskFollowUp;

  static const BorderRadius _cardRadius = .all(.circular(AppSpacing.xxl));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return switch (answer) {
      AnswerInitial() => const SliverToBoxAdapter(),
      AnswerLoading(:final String partial) when partial.isNotEmpty => _Section(
        title: l10n.answerTitle,
        child: _AnswerCard(answer: partial),
      ),
      AnswerLoading() => _Section(
        title: l10n.answerLoadingTitle,
        // The shimmer repaints every frame; the boundary keeps that from
        // repainting the rest of the scroll view.
        child: RepaintBoundary(
          child: ExcludeSemantics(
            child: Shimmer.fromColors(
              baseColor: context.colors.borderSubtle,
              highlightColor: context.colors.borderDefault,
              child: SizedBox(
                height: 300,
                width: .infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    // Opaque mask: the shimmer only paints where this is.
                    color: context.colors.backgroundCard,
                    borderRadius: _cardRadius,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      AnswerSuccess(
        :final String answer,
        :final Conversation? conversation,
        :final AnswerInsights? insights,
        :final bool isWritingNotes,
      ) =>
        _Section(
          title: l10n.answerTitle,
          onClose: onDismissAnswer,
          child: _AnswerCard(
            answer: answer,
            conversation: conversation,
            insights: insights,
            isWritingNotes: isWritingNotes,
            // Hidden until the answer is saved: there's nothing to continue.
            onContinue: conversation == null
                ? null
                : () => onContinueConversation(conversation),
            onFollowUp: conversation == null
                ? null
                : (question) => onAskFollowUp(conversation, question),
          ),
        ),
      // The latest exchange: that's where "continue" picks up.
      AnswerHistory(:final ConversationThread thread) => _Section(
        title: thread.latestQuestion,
        onClose: onDismissConversation,
        child: _AnswerCard(
          answer: thread.latestAnswer,
          conversation: thread.conversation,
          followUpCount: thread.followUpCount,
          insights: thread.latestInsights,
          onContinue: () => onContinueConversation(thread.conversation),
          onFollowUp: (question) =>
              onAskFollowUp(thread.conversation, question),
        ),
      ),
      AnswerFailure(:final QuestionFailure failure) => SliverPadding(
        padding: const .fromLTRB(
          AppSpacing.xl,
          AppSpacing.xxxl,
          AppSpacing.xl,
          AppSpacing.none,
        ),
        sliver: SliverToBoxAdapter(
          child: Text(
            failure.message(l10n),
            style: context.textTheme.bodyLarge,
          ),
        ),
      ),
    };
  }
}

/// Title row above [child]. With [onClose] the row is pinned: it stays under
/// the app bar while [child] scrolls beneath it, and leaves with it.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.onClose});

  final String title;
  final Widget child;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final Widget header = _SectionHeader(title: title, onClose: onClose);

    return SliverMainAxisGroup(
      slivers: [
        // With the header's own vertical padding, the same xxxl gap as before.
        const SliverGap(AppSpacing.xxxl - AppSpacing.md),
        if (onClose != null)
          PinnedHeaderSliver(child: header)
        else
          SliverToBoxAdapter(child: header),
        SliverPadding(
          padding: const .symmetric(horizontal: AppSpacing.xl),
          sliver: SliverToBoxAdapter(child: child),
        ),
      ],
    );
  }
}

/// Compact on purpose: it's pinned over the answer, so the title is capped at
/// two lines.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onClose});

  final String title;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      // Opaque, so the card doesn't show through while it scrolls under.
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.md,
        ),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 3,
                overflow: .ellipsis,
                style: context.textTheme.titleMedium,
              ),
            ),
            if (onClose case final VoidCallback onClose?) ...[
              const Gap(AppSpacing.xl),
              IconButton.outlined(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: onClose,
                icon: const Icon(Icons.close),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({
    required this.answer,
    this.conversation,
    this.followUpCount = 0,
    this.insights,
    this.isWritingNotes = false,
    this.onContinue,
    this.onFollowUp,
  });

  final String answer;

  /// `null` until the answer is saved.
  final Conversation? conversation;

  /// Shown above the answer when it's not the conversation's first one.
  final int followUpCount;
  final AnswerInsights? insights;

  /// Study notes are being written: a placeholder stands in for them.
  final bool isWritingNotes;
  final VoidCallback? onContinue;
  final ValueChanged<String>? onFollowUp;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: AnswerView._cardRadius,
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (followUpCount > 0) ...[
              Row(
                children: [
                  Icon(
                    Icons.forum_outlined,
                    size: AppSpacing.xl,
                    color: context.colors.textSecondary,
                  ),
                  const Gap(AppSpacing.sm),
                  Text(
                    context.l10n.answerFollowUpCount(followUpCount),
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSpacing.md),
            ],
            ExplainableMarkdown(
              data: answer,
              conversation: conversation,
              onAsk: onFollowUp,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              alignment: .topCenter,
              child: switch ((insights, isWritingNotes)) {
                (final AnswerInsights insights?, _) => Padding(
                  padding: const .only(top: AppSpacing.xl),
                  child: StudyNotes(insights: insights, onFollowUp: onFollowUp),
                ),
                (null, true) => const Padding(
                  padding: .only(top: AppSpacing.xl),
                  child: StudyNotesPlaceholder(),
                ),
                (null, false) => const SizedBox(width: .infinity),
              },
            ),
            if (onContinue case final VoidCallback onContinue?) ...[
              const Gap(AppSpacing.xl),
              Align(
                child: FilledButton.tonalIcon(
                  onPressed: onContinue,
                  icon: const Icon(Icons.forum_outlined),
                  label: Text(context.l10n.continueConversation),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
