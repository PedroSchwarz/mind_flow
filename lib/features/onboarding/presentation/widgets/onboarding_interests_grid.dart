import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_color.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_label.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OnboardingInterestsGrid extends StatelessWidget {
  const OnboardingInterestsGrid({
    required this.interests,
    required this.canSelectAll,
    required this.onSelected,
    required this.onSelectAll,
    required this.error,
    super.key,
  });

  final Set<UserInterest> interests;
  final bool canSelectAll;
  final ValueChanged<UserInterest> onSelected;
  final VoidCallback onSelectAll;
  final String? error;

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
                  interests.length,
                  UserInterest.values.length,
                ),
                style: context.textTheme.bodyMedium,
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

              return _InterestTile(
                label: interest.label(l10n),
                unselectedColor: interest.unselectedColor,
                selectedColor: interest.selectedColor,
                isSelected: interests.contains(interest),
                onTap: () => onSelected(interest),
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
}

class _InterestTile extends StatelessWidget {
  const _InterestTile({
    required this.label,
    required this.unselectedColor,
    required this.selectedColor,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final Color unselectedColor;
  final Color selectedColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = .circular(
      isSelected ? AppSpacing.xl : AppSpacing.md,
    );

    return Semantics(
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          border: .all(
            color: isSelected
                ? context.colors.borderStrong
                : context.colors.borderDefault,
          ),
          borderRadius: radius,
          color: isSelected ? selectedColor : unselectedColor,
        ),
        // Transparent Material above the tint so the ripple stays visible.
        child: Material(
          type: .transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Center(
              child: Text(
                label,
                style: context.textTheme.bodyLarge?.copyWith(
                  fontWeight: isSelected ? .w700 : null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
