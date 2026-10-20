import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/presentation/extensions/learning_level_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The levels as a short list, each saying what it means, so the choice is
/// made knowing what it changes. The [selected] one is tonal with a check.
class LevelSelector extends StatelessWidget {
  const LevelSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final LearningLevel selected;
  final ValueChanged<LearningLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final LearningLevel level in LearningLevel.values) ...[
          if (level != LearningLevel.values.first) const Gap(AppSpacing.md),
          _LevelOption(
            level: level,
            isSelected: level == selected,
            onTap: () => onChanged(level),
          ),
        ],
      ],
    );
  }
}

class _LevelOption extends StatelessWidget {
  const _LevelOption({
    required this.level,
    required this.isSelected,
    required this.onTap,
  });

  final LearningLevel level;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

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
                    icon: level.icon,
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
                          level.label(l10n),
                          style: context.textTheme.titleSmall?.copyWith(
                            color: isSelected
                                ? colors.onInteractiveSecondary
                                : colors.textPrimary,
                          ),
                        ),
                        const Gap(AppSpacing.xs),
                        Text(
                          level.description(l10n),
                          style: context.textTheme.bodySmall?.copyWith(
                            color: isSelected
                                ? colors.onInteractiveSecondary
                                : colors.textSecondary,
                          ),
                        ),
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
