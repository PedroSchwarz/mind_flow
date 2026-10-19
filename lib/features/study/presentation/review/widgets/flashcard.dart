import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// A card's question, and its answer once [isRevealed].
class Flashcard extends StatelessWidget {
  const Flashcard({required this.card, required this.isRevealed, super.key});

  final ReviewCard card;
  final bool isRevealed;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.backgroundCard,
        borderRadius: const .all(.circular(AppSpacing.xxl)),
        border: .all(color: context.colors.borderSubtle),
      ),
      child: Padding(
        padding: const .all(AppSpacing.xxl),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (card.interest case final interest?)
              Align(
                alignment: .centerLeft,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: interest.unselectedColor,
                    borderRadius: const .all(.circular(AppSpacing.md)),
                  ),
                  child: Padding(
                    padding: const .symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    child: Text(
                      interest.label(l10n),
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                ),
              ),
            const Gap(AppSpacing.xl),
            Text(card.front, style: context.textTheme.headlineSmall),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              alignment: .topCenter,
              child: isRevealed
                  ? Padding(
                      padding: const .only(top: AppSpacing.xl),
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          const Divider(),
                          const Gap(AppSpacing.xl),
                          MarkdownBody(data: card.back, selectable: true),
                        ],
                      ),
                    )
                  : Padding(
                      padding: const .only(top: AppSpacing.xl),
                      child: Text(
                        l10n.reviewRecallPrompt,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colors.textTertiary,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
