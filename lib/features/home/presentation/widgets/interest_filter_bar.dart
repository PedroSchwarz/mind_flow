import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_color.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Horizontal row of interest chips; at most one is [selected].
class InterestFilterBar extends StatelessWidget {
  const InterestFilterBar({
    required this.interests,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<UserInterest> interests;
  final UserInterest? selected;
  final ValueChanged<UserInterest> onSelected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: interests.length,
        padding: const .symmetric(horizontal: AppSpacing.xl),
        separatorBuilder: (_, _) => const Gap(AppSpacing.lg),
        itemBuilder: (context, index) {
          final UserInterest interest = interests[index];

          return FilterChip(
            label: Text(interest.label(l10n)),
            selected: selected == interest,
            onSelected: (_) => onSelected(interest),
            backgroundColor: interest.unselectedColor,
            selectedColor: interest.selectedColor,
          );
        },
      ),
    );
  }
}
