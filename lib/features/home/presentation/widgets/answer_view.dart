import 'package:ai_app/app/design_system/app_color_scheme.dart';
import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

/// The answer section: a skeleton while loading, the Markdown answer, or the
/// failure message. Nothing before the first question.
class AnswerView extends StatelessWidget {
  const AnswerView({
    required this.status,
    this.answer,
    this.failure,
    super.key,
  });

  final HomeStatus status;
  final String? answer;
  final QuestionFailure? failure;

  static const BorderRadius _cardRadius = .all(.circular(AppSpacing.xxl));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return switch (status) {
      .initial => const SizedBox.shrink(),
      .loading => _Section(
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
      .success => _Section(
        title: l10n.answerTitle,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.backgroundCard,
            borderRadius: _cardRadius,
          ),
          child: Padding(
            padding: const .all(AppSpacing.xl),
            child: MarkdownBody(data: answer ?? '', selectable: true),
          ),
        ),
      ),
      .failure => Padding(
        padding: const .only(top: AppSpacing.xxxl),
        child: Text(
          _failureMessage(l10n, failure ?? .unknown),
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
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        const Gap(AppSpacing.xxxl),
        Text(title, style: context.textTheme.titleMedium),
        const Gap(AppSpacing.md),
        child,
      ],
    );
  }
}
