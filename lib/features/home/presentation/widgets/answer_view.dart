import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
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
/// it inside a [CustomScrollView], on a page or in a sheet ([inSheet]).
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
    this.onQuiz,
    this.onRetry,
    this.inSheet = false,
    super.key,
  });

  final AnswerState answer;
  final VoidCallback onDismissAnswer;
  final VoidCallback onDismissConversation;
  final ValueChanged<Conversation> onContinueConversation;

  /// Called with a suggested question tapped under the answer, to ask it in
  /// [Conversation]'s thread.
  final void Function(Conversation conversation, String question) onAskFollowUp;

  /// Starts a quiz on a saved answer; no quiz button without it.
  final ValueChanged<Conversation>? onQuiz;

  /// Asks the failed question again; no retry button without it.
  final VoidCallback? onRetry;

  /// Shown in a bottom sheet: no gap above it, under the drag handle, and
  /// the pinned title takes the sheet's color.
  final bool inSheet;

  static const BorderRadius _cardRadius = .all(.circular(AppSpacing.xl));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return switch (answer) {
      AnswerInitial() => const SliverToBoxAdapter(),
      AnswerLoading(:final String partial) when partial.isNotEmpty => _Section(
        inSheet: inSheet,
        title: l10n.answerTitle,
        child: _AnswerCard(answer: partial, plain: inSheet),
      ),
      AnswerLoading() => _Section(
        inSheet: inSheet,
        title: l10n.answerLoadingTitle,
        child: _AnswerSkeleton(plain: inSheet),
      ),
      AnswerSuccess(
        :final String answer,
        :final Conversation? conversation,
        :final AnswerInsights? insights,
        :final bool isWritingNotes,
      ) =>
        _Section(
          inSheet: inSheet,
          title: l10n.answerTitle,
          onClose: onDismissAnswer,
          child: _AnswerCard(
            plain: inSheet,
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
            onQuiz: switch ((conversation, onQuiz)) {
              (
                final Conversation saved?,
                final ValueChanged<Conversation> quiz?,
              ) =>
                () => quiz(saved),
              _ => null,
            },
          ),
        ),
      // The latest exchange: that's where "continue" picks up.
      AnswerHistory(:final ConversationThread thread) => _Section(
        inSheet: inSheet,
        title: thread.latestQuestion,
        onClose: onDismissConversation,
        child: _AnswerCard(
          plain: inSheet,
          answer: thread.latestAnswer,
          conversation: thread.conversation,
          followUpCount: thread.followUpCount,
          insights: thread.latestInsights,
          onContinue: () => onContinueConversation(thread.conversation),
          onFollowUp: (question) =>
              onAskFollowUp(thread.conversation, question),
          onQuiz: switch (onQuiz) {
            final ValueChanged<Conversation> quiz? => () => quiz(
              thread.conversation,
            ),
            null => null,
          },
        ),
      ),
      AnswerFailure(:final QuestionFailure failure) => SliverPadding(
        padding: .fromLTRB(
          AppSpacing.xl,
          inSheet ? AppSpacing.none : AppSpacing.xxl,
          AppSpacing.xl,
          AppSpacing.none,
        ),
        sliver: SliverToBoxAdapter(
          child: _FailureCard(message: failure.message(l10n), onRetry: onRetry),
        ),
      ),
    };
  }
}

/// Title row above [child]. With [onClose], or in a sheet, the row is
/// pinned: it stays on top while [child] scrolls beneath it, and leaves with
/// it. A sheet has no close button: it's dragged away instead.
class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.child,
    required this.inSheet,
    this.onClose,
  });

  final String title;
  final Widget child;
  final bool inSheet;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final Widget header = _SectionHeader(
      title: title,
      onClose: inSheet ? null : onClose,
      color: inSheet
          ? Theme.of(context).bottomSheetTheme.modalBackgroundColor
          : null,
    );

    return SliverMainAxisGroup(
      slivers: [
        // With the header's own vertical padding, the same xxxl gap as before.
        if (!inSheet) const SliverGap(AppSpacing.xxxl - AppSpacing.md),
        if (onClose != null || inSheet)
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
  const _SectionHeader({required this.title, this.onClose, this.color});

  final String title;
  final VoidCallback? onClose;

  /// What it's on; the page's background when `null`.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      // Opaque, so the card doesn't show through while it scrolls under.
      color: color ?? Theme.of(context).scaffoldBackgroundColor,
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
                icon: const Icon(AppIcons.close),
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
    this.onQuiz,
    this.plain = false,
  });

  final String answer;

  /// Without the card around it, as in a sheet.
  final bool plain;

  /// `null` until the answer is saved.
  final Conversation? conversation;

  /// Shown above the answer when it's not the conversation's first one.
  final int followUpCount;
  final AnswerInsights? insights;

  /// Study notes are being written: a placeholder stands in for them.
  final bool isWritingNotes;
  final VoidCallback? onContinue;
  final ValueChanged<String>? onFollowUp;
  final VoidCallback? onQuiz;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: .stretch,
      children: [
        if (followUpCount > 0) ...[
          Row(
            children: [
              Icon(
                AppIcons.forum,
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
          // What to do with the answer: go deeper, or check it stuck.
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              AppButton.tonal(
                onPressed: onContinue,
                icon: AppIcons.forum,
                label: context.l10n.continueConversation,
              ),
              if (onQuiz case final VoidCallback onQuiz?)
                AppButton.outlined(
                  onPressed: onQuiz,
                  icon: AppIcons.quiz,
                  label: context.l10n.quizAction,
                ),
            ],
          ),
        ],
      ],
    );
    // A sheet is already a surface of its own: the answer fills it.
    if (plain) return content;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: AnswerView._cardRadius,
        border: .all(color: context.colors.borderSubtle),
      ),
      child: Padding(padding: const .all(AppSpacing.xl), child: content),
    );
  }
}

/// Shimmering lines in the shape of an answer as it's usually written: an
/// opening paragraph, a heading, a short paragraph, a list and a closing
/// line. On the answer card unless [plain].
class _AnswerSkeleton extends StatelessWidget {
  const _AnswerSkeleton({required this.plain});

  final bool plain;

  /// Widths of each block's lines, as a share of the full width.
  static const List<double> _opening = [1, 0.95, 0.6];
  static const List<double> _paragraph = [1, 0.75];
  static const List<double> _list = [0.8, 0.7, 0.55];

  @override
  Widget build(BuildContext context) {
    final Widget lines = Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final double width in _opening) _Line(width: width),
        const Gap(AppSpacing.lg),
        const _Line(width: 0.45, height: 18),
        const Gap(AppSpacing.xs),
        for (final double width in _paragraph) _Line(width: width),
        const Gap(AppSpacing.sm),
        for (final double width in _list)
          Row(
            children: [
              const SizedBox(width: AppSpacing.sm),
              const _Line(width: 1, height: 8, dot: true),
              const Gap(AppSpacing.md),
              Expanded(child: _Line(width: width)),
            ],
          ),
        const Gap(AppSpacing.lg),
        const _Line(width: 0.85),
      ],
    );

    // The shimmer repaints every frame; the boundary keeps that from
    // repainting the rest of the scroll view.
    final Widget shimmer = RepaintBoundary(
      child: ExcludeSemantics(
        child: Shimmer.fromColors(
          baseColor: context.colors.borderSubtle,
          highlightColor: context.colors.borderDefault,
          child: lines,
        ),
      ),
    );
    if (plain) return shimmer;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: AnswerView._cardRadius,
        border: .all(color: context.colors.borderSubtle),
      ),
      child: Padding(padding: const .all(AppSpacing.xl), child: shimmer),
    );
  }
}

/// One line of text to come, [width] of what's left of the row. With [dot],
/// a list bullet instead.
class _Line extends StatelessWidget {
  const _Line({required this.width, this.height = 12, this.dot = false});

  final double width;
  final double height;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    // Opaque mask: the shimmer only paints where this is.
    final Widget bar = DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: .circular(height / 2),
      ),
    );
    if (dot) return SizedBox.square(dimension: height, child: bar);

    // Each line takes a body line's height: the bar and the space around it.
    return SizedBox(
      height: height + AppSpacing.md,
      child: Align(
        alignment: .centerLeft,
        child: FractionallySizedBox(
          widthFactor: width,
          child: SizedBox(height: height, child: bar),
        ),
      ),
    );
  }
}

/// Why the answer couldn't be written, with a way to ask again.
class _FailureCard extends StatelessWidget {
  const _FailureCard({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.statusErrorBg,
        borderRadius: AnswerView._cardRadius,
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Row(
              crossAxisAlignment: .start,
              children: [
                Icon(AppIcons.cloudOff, color: colors.statusError),
                const Gap(AppSpacing.lg),
                Expanded(
                  child: Text(message, style: context.textTheme.bodyMedium),
                ),
              ],
            ),
            if (onRetry case final VoidCallback onRetry?) ...[
              const Gap(AppSpacing.lg),
              Align(
                alignment: .centerRight,
                child: AppButton.text(
                  onPressed: onRetry,
                  icon: AppIcons.refresh,
                  label: context.l10n.lessonRetry,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
