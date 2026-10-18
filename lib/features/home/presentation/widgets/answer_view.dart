import 'package:ai_app/app/design_system/app_color_scheme.dart';
import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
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
    super.key,
  });

  final AnswerState answer;
  final VoidCallback onDismissAnswer;
  final VoidCallback onDismissConversation;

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
      AnswerSuccess(:final String answer) => _Section(
        title: l10n.answerTitle,
        trailing: IconButton.outlined(
          onPressed: onDismissAnswer,
          icon: const Icon(Icons.close),
        ),
        child: _AnswerCard(answer: answer),
      ),
      AnswerHistory(:final Conversation conversation) => _Section(
        title: conversation.question,
        trailing: IconButton.outlined(
          onPressed: onDismissConversation,
          icon: const Icon(Icons.close),
        ),
        child: _AnswerCard(answer: conversation.answer),
      ),
      AnswerFailure(:final QuestionFailure failure) => Padding(
        padding: const .only(top: AppSpacing.xxxl),
        child: Text(
          _failureMessage(l10n, failure),
          style: context.textTheme.bodyLarge,
        ),
      ),
    };
  }

  static String _failureMessage(
    AppLocalizations l10n,
    QuestionFailure failure,
  ) {
    return switch (failure) {
      .network => l10n.errorNetwork,
      .invalidApiKey => l10n.errorInvalidApiKey,
      .quotaExceeded => l10n.errorQuotaExceeded,
      .unavailable => l10n.errorUnavailable,
      .blocked => l10n.errorBlocked,
      .emptyAnswer => l10n.errorEmptyAnswer,
      .unknown => l10n.errorUnknown,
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
  const _AnswerCard({required this.answer});

  final String answer;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: AnswerView._cardRadius,
      ),
      child: Padding(
        padding: const .all(AppSpacing.xl),
        child: MarkdownBody(data: answer, selectable: true),
      ),
    );
  }
}
