import 'package:ai_app/app/design_system/app_color_scheme.dart';
import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

/// The answer section: a skeleton while loading, a new or past answer, or
/// the failure message. Nothing before the first question.
class AnswerView extends StatelessWidget {
  const AnswerView({
    required this.answer,
    required this.onDismissAnswer,
    required this.onDismissConversation,
    required this.onContinueConversation,
    super.key,
  });

  final AnswerState answer;
  final VoidCallback onDismissAnswer;
  final VoidCallback onDismissConversation;
  final ValueChanged<Conversation> onContinueConversation;

  static const BorderRadius _cardRadius = .all(.circular(AppSpacing.xxl));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return switch (answer) {
      AnswerInitial() => const SizedBox.shrink(),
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
      AnswerSuccess(:final String answer, :final Conversation? conversation) =>
        _Section(
          title: l10n.answerTitle,
          trailing: IconButton.outlined(
            onPressed: onDismissAnswer,
            icon: const Icon(Icons.close),
          ),
          child: _AnswerCard(
            answer: answer,
            // Hidden until the answer is saved: there's nothing to continue.
            onContinue: conversation == null
                ? null
                : () => onContinueConversation(conversation),
          ),
        ),
      AnswerHistory(:final Conversation conversation) => _Section(
        title: conversation.question,
        trailing: IconButton.outlined(
          onPressed: onDismissConversation,
          icon: const Icon(Icons.close),
        ),
        child: _AnswerCard(
          answer: conversation.answer,
          onContinue: () => onContinueConversation(conversation),
        ),
      ),
      AnswerFailure(:final QuestionFailure failure) => Padding(
        padding: const .only(top: AppSpacing.xxxl),
        child: Text(failure.message(l10n), style: context.textTheme.bodyLarge),
      ),
    };
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.trailing});

  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        const Gap(AppSpacing.xxxl),
        Row(
          crossAxisAlignment: .start,
          children: [
            Expanded(child: Text(title, style: context.textTheme.titleMedium)),
            if (trailing != null) ...[const Gap(AppSpacing.xl), trailing!],
          ],
        ),
        const Gap(AppSpacing.md),
        child,
      ],
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({required this.answer, this.onContinue});

  final String answer;
  final VoidCallback? onContinue;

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
            MarkdownBody(data: answer, selectable: true),
            if (onContinue case final VoidCallback onContinue?) ...[
              const Gap(AppSpacing.xl),
              Align(
                alignment: .center,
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
