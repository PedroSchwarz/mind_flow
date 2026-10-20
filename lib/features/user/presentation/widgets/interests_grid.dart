import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_icon.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Every interest as a tile to toggle, with how many are picked and a way
/// to pick them all. Fills the height it's given.
class InterestsGrid extends StatelessWidget {
  const InterestsGrid({
    required this.interests,
    required this.canSelectAll,
    required this.onSelected,
    required this.onSelectAll,
    required this.error,
    this.hint,
    super.key,
  });

  final Set<UserInterest> interests;
  final bool canSelectAll;
  final ValueChanged<UserInterest> onSelected;
  final VoidCallback onSelectAll;
  final String? error;

  /// Shown in place of [error] when there's none: what the step still
  /// needs, before anyone gets it wrong.
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.onboardingInterestsSelectedCount(
                  interests.length,
                  UserInterest.values.length,
                ),
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            const Gap(AppSpacing.lg),
            AppButton.text(
              onPressed: canSelectAll ? onSelectAll : null,
              icon: AppIcons.taskAlt,
              label: l10n.onboardingSelectAll,
            ),
          ],
        ),
        const Gap(AppSpacing.md),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.lg,
              crossAxisSpacing: AppSpacing.lg,
              childAspectRatio: 1.45,
            ),
            itemCount: UserInterest.values.length,
            itemBuilder: (context, index) {
              final UserInterest interest = UserInterest.values[index];

              return _InterestTile(
                label: interest.label(l10n),
                icon: interest.icon,
                accent: interest.color,
                isSelected: interests.contains(interest),
                onTap: () => onSelected(interest),
              );
            },
          ),
        ),
        if (error ?? hint case final String message) ...[
          const Gap(AppSpacing.lg),
          Row(
            children: [
              Icon(
                AppIcons.info,
                size: 20,
                color: error != null
                    ? context.colors.statusError
                    : context.colors.textSecondary,
              ),
              const Gap(AppSpacing.md),
              Expanded(
                child: Text(
                  message,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: error != null
                        ? context.colors.statusError
                        : context.colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// An interest to toggle: its icon and name on a 16% tint of its accent,
/// 50% with a 2px border and a check badge once selected.
class _InterestTile extends StatelessWidget {
  const _InterestTile({
    required this.label,
    required this.icon,
    required this.accent,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color accent;
  final bool isSelected;
  final VoidCallback onTap;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.xl),
  );

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Semantics(
      button: true,
      selected: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          borderRadius: _radius,
          color: accent.withValues(alpha: isSelected ? 0.5 : 0.16),
          border: Border.all(
            color: isSelected ? colors.textPrimary : Colors.transparent,
            width: 2,
          ),
        ),
        // Transparent Material above the tint so the ripple stays visible.
        child: Material(
          type: MaterialType.transparency,
          borderRadius: _radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        icon,
                        size: 28,
                        fill: isSelected ? 1 : 0,
                        color: colors.textPrimary,
                      ),
                      const Spacer(),
                      AnimatedScale(
                        scale: isSelected ? 1 : 0,
                        duration: const Duration(milliseconds: 150),
                        curve: Curves.easeOut,
                        child: Icon(
                          AppIcons.checkCircle,
                          size: 22,
                          fill: 1,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
