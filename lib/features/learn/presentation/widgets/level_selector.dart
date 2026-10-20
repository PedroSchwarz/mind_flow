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
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final LearningLevel level in LearningLevel.values) ...[
          if (level != LearningLevel.values.first) const Gap(AppSpacing.md),
          OptionCard(
            icon: level.icon,
            title: level.label(l10n),
            description: level.description(l10n),
            isSelected: level == selected,
            onTap: () => onChanged(level),
          ),
        ],
      ],
    );
  }
}
