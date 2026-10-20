import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/design_system/components/icon_tile.dart';

/// One of a few mutually exclusive choices, with what it means: an icon
/// tile, a title and a line of description. The selected one is tonal
/// with a 2px brand edge and a check, so it never relies on color alone.
class OptionCard extends StatelessWidget {
  const OptionCard({
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
    this.description,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? description;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final String? description = this.description;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isSelected
              ? colors.interactiveSecondary
              : colors.backgroundCard,
          borderRadius: const BorderRadius.all(Radius.circular(AppSpacing.lg)),
          border: Border.all(
            color: isSelected
                ? colors.interactivePrimary
                : colors.borderDefault,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: const BorderRadius.all(Radius.circular(AppSpacing.lg)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  IconTile(
                    icon: icon,
                    filled: isSelected,
                    background: isSelected
                        ? colors.backgroundCard
                        : colors.interactiveSecondary,
                  ),
                  const Gap(AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: context.textTheme.titleSmall?.copyWith(
                            color: isSelected
                                ? colors.onInteractiveSecondary
                                : colors.textPrimary,
                          ),
                        ),
                        if (description != null) ...[
                          const Gap(AppSpacing.xs),
                          Text(
                            description,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: isSelected
                                  ? colors.onInteractiveSecondary
                                  : colors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const Gap(AppSpacing.md),
                  AnimatedOpacity(
                    opacity: isSelected ? 1 : 0,
                    duration: const Duration(milliseconds: 150),
                    child: Icon(
                      AppIcons.checkCircle,
                      fill: 1,
                      color: colors.textBrand,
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
