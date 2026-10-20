import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/features/user/presentation/widgets/interest_tag.dart';
import 'package:mindflow/l10n/l10n.dart';

/// A card's question, and its answer once [isRevealed]. Tapping it calls
/// [onReveal].
class Flashcard extends StatelessWidget {
  const Flashcard({
    required this.card,
    required this.isRevealed,
    this.onReveal,
    super.key,
  });

  final ReviewCard card;
  final bool isRevealed;

  /// `null` once the answer shows.
  final VoidCallback? onReveal;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.xxl),
  );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

    return Material(
      color: colors.backgroundCard,
      shape: RoundedRectangleBorder(
        borderRadius: _radius,
        side: BorderSide(color: colors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onReveal,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xxl,
            vertical: AppSpacing.xxxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (card.interest case final interest?) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: InterestTag(
                    label: interest.label(l10n),
                    color: interest.unselectedColor,
                  ),
                ),
                const Gap(AppSpacing.xl),
              ],
              Text(card.front, style: context.textTheme.headlineSmall),
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                alignment: Alignment.topCenter,
                child: isRevealed
                    ? Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.xxl),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Divider(),
                            const Gap(AppSpacing.xxl),
                            MarkdownBody(data: card.back, selectable: true),
                          ],
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.xxl),
                        child: Row(
                          children: [
                            Icon(
                              AppIcons.lightbulb,
                              size: 20,
                              color: colors.textSecondary,
                            ),
                            const Gap(AppSpacing.md),
                            Expanded(
                              child: Text(
                                l10n.reviewRecallPrompt,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: colors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
