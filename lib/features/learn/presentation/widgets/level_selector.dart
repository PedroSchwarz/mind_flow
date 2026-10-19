import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/presentation/extensions/learning_level_label.dart';
import 'package:mindflow/l10n/l10n.dart';

/// The levels side by side, with what the [selected] one means below.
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
      crossAxisAlignment: .stretch,
      children: [
        SegmentedButton<LearningLevel>(
          // Full width, so the labels have room.
          expandedInsets: .zero,
          showSelectedIcon: false,
          segments: [
            for (final LearningLevel level in LearningLevel.values)
              ButtonSegment(
                value: level,
                icon: Icon(level.icon),
                label: Text(level.label(l10n)),
              ),
          ],
          selected: {selected},
          onSelectionChanged: (levels) => onChanged(levels.single),
        ),
        const Gap(AppSpacing.md),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          layoutBuilder: (currentChild, previousChildren) => Stack(
            alignment: .topLeft,
            children: [...previousChildren, ?currentChild],
          ),
          child: Text(
            selected.description(l10n),
            key: ValueKey(selected),
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
