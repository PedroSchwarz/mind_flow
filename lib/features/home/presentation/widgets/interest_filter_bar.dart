import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

/// Horizontal row of interest chips; at most one is [selected].
///
/// With [noneLabel], a first neutral chip stands for "no interest" (e.g.
/// "All"): it's selected while [selected] is `null`, and tapping it calls
/// [onClear].
class InterestFilterBar extends StatelessWidget {
  const InterestFilterBar({
    required this.interests,
    required this.selected,
    required this.onSelected,
    this.noneLabel,
    this.onClear,
    super.key,
  });

  final List<UserInterest> interests;
  final UserInterest? selected;
  final ValueChanged<UserInterest> onSelected;
  final String? noneLabel;
  final VoidCallback? onClear;

  /// The widest phones are 440 wide.
  static const double _wrapMinWidth = 460;

  @override
  Widget build(BuildContext context) {
    final String? noneLabel = this.noneLabel;

    final List<Widget> chips = [
      if (noneLabel != null)
        AccentChip(
          label: noneLabel,
          isSelected: selected == null,
          onTap: onClear ?? () {},
        ),
      for (final UserInterest interest in interests)
        AccentChip(
          label: interest.label(context),
          icon: interest.icon(context),
          accent: interest.color(context),
          isSelected: selected == interest,
          onTap: () => onSelected(interest),
        ),
    ];

    const padding = EdgeInsets.symmetric(
      horizontal: AppSpacing.xl,
      vertical: AppSpacing.sm,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // Wider than a phone: every chip in view, wrapping onto a second
        // line if needed.
        if (constraints.maxWidth > _wrapMinWidth) {
          return Padding(
            padding: padding,
            child: Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: chips,
            ),
          );
        }
        // Narrow: one row that scrolls. 48px tall: the chips are 40, with
        // room for a full touch target.
        return SizedBox(
          height: 48,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: chips.length,
            padding: padding,
            separatorBuilder: (_, _) => const Gap(AppSpacing.md),
            itemBuilder: (context, index) => chips[index],
          ),
        );
      },
    );
  }
}
