import 'package:ai_app/app/design_system/app_color_scheme.dart';
import 'package:ai_app/app/design_system/app_colors.dart';
import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnboardingInterestsGrid extends StatelessWidget {
  const OnboardingInterestsGrid({
    required this.interests,
    required this.onSelected,
    required this.onSelectAll,
    required this.error,
    super.key,
  });

  final Set<UserInterest> interests;
  final ValueChanged<UserInterest> onSelected;
  final VoidCallback onSelectAll;
  final String? error;

  int get selectedInterestCount => interests.length;
  int get interestTotalCount => UserInterest.values.length;
  bool get canSelectAll => selectedInterestCount < interestTotalCount;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          crossAxisAlignment: .end,
          children: [
            Expanded(
              child: Text(
                l10n.onboardingInterestsSelectedCount(
                  selectedInterestCount,
                  interestTotalCount,
                ),
                style: context.textTheme.bodyMedium,
                textAlign: .start,
              ),
            ),
            const Gap(AppSpacing.lg),
            OutlinedButton(
              onPressed: canSelectAll ? onSelectAll : null,
              child: Text(l10n.onboardingSelectAll),
            ),
          ],
        ),
        const Gap(AppSpacing.lg),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.lg,
              crossAxisSpacing: AppSpacing.lg,
              childAspectRatio: 1.5,
            ),
            itemCount: UserInterest.values.length,
            itemBuilder: (context, index) {
              final UserInterest interest = .values[index];
              final bool isSelected = interests.contains(interest);

              return Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    onSelected(interest);
                  },
                  borderRadius: isSelected
                      ? .circular(AppSpacing.xl)
                      : .circular(AppSpacing.md),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    decoration: BoxDecoration(
                      border: .all(
                        color: isSelected
                            ? context.colors.borderStrong
                            : context.colors.borderDefault,
                      ),
                      borderRadius: isSelected
                          ? .circular(AppSpacing.xl)
                          : .circular(AppSpacing.md),
                      color: _buildInterestColor(
                        interest: interest,
                      ).withValues(alpha: isSelected ? 0.5 : 0.16),
                    ),
                    child: Center(
                      child: Text(
                        _buildInterestLabel(interest: interest, l10n: l10n),
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: isSelected ? .w700 : null,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (error case final String interestError?) ...[
          const Gap(AppSpacing.xl),
          Text(
            interestError,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.statusError,
            ),
          ),
        ],
      ],
    );
  }

  String _buildInterestLabel({
    required UserInterest interest,
    required AppLocalizations l10n,
  }) {
    return switch (interest) {
      .technology => l10n.interestTechnology,
      .health => l10n.interestHealth,
      .fitness => l10n.interestFitness,
      .movies => l10n.interestMovies,
      .music => l10n.interestMusic,
      .gaming => l10n.interestGaming,
      .food => l10n.interestFood,
    };
  }

  /// Accent hue for each interest; tiles use it as a translucent tint so the
  /// label keeps its contrast in both light and dark mode.
  Color _buildInterestColor({required UserInterest interest}) {
    return switch (interest) {
      .technology => AppColors.blue400,
      .health => AppColors.green400,
      .fitness => AppColors.orange400,
      .movies => AppColors.red400,
      .music => AppColors.pink400,
      .gaming => AppColors.purple400,
      .food => AppColors.amber400,
    };
  }
}
