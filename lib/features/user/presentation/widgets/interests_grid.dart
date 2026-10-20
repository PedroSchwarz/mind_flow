import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/presentation/bloc/topic_editor_cubit.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_editor_sheet.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Every topic as a tile to toggle, with how many are picked, a way to pick
/// them all, and a last tile to make a topic. The learner's own topics have
/// an edit button. Fills the height it's given.
class InterestsGrid extends StatelessWidget {
  const InterestsGrid({
    required this.interests,
    required this.onSelected,
    required this.onSelectAll,
    required this.onDeleted,
    required this.error,
    this.hint,
    super.key,
  });

  final Set<UserInterest> interests;
  final ValueChanged<UserInterest> onSelected;

  /// Called with every topic there is.
  final ValueChanged<List<UserInterest>> onSelectAll;

  /// Called once a topic the learner made is deleted, to drop it from the
  /// selection.
  final ValueChanged<UserInterest> onDeleted;
  final String? error;

  /// Shown in place of [error] when there's none: what the step still
  /// needs, before anyone gets it wrong.
  final String? hint;

  Future<void> _edit(BuildContext context, {CustomTopic? topic}) async {
    final TopicEditorState? result = await showTopicEditor(
      context,
      topic: topic,
    );
    switch (result) {
      // A new topic is one the learner wants: pick it.
      case TopicEditorState(outcome: .created, :final CustomTopic saved?):
        onSelected(saved.interest);
      case TopicEditorState(outcome: .deleted, :final CustomTopic editing?):
        onDeleted(editing.interest);
      case _:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final TopicCatalog catalog = TopicScope.of(context);
    final List<UserInterest> all = catalog.all;
    final bool canCreate = catalog.custom.length < TopicRepository.maxCustom;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.onboardingInterestsSelectedCount(
                  catalog.ordered(interests).length,
                  all.length,
                ),
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            const Gap(AppSpacing.lg),
            AppButton.text(
              onPressed: interests.containsAll(all)
                  ? null
                  : () => onSelectAll(all),
              icon: AppIcons.taskAlt,
              label: l10n.onboardingSelectAll,
            ),
          ],
        ),
        const Gap(AppSpacing.md),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.lg,
                  crossAxisSpacing: AppSpacing.lg,
                  childAspectRatio: 1.45,
                ),
                itemCount: all.length + (canCreate ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == all.length) {
                    return _AddTopicTile(
                      onTap: () => unawaited(_edit(context)),
                    );
                  }
                  final UserInterest interest = all[index];
                  final CustomTopic? custom = catalog.customOf(interest);

                  return InterestTile(
                    label: interest.label(context),
                    icon: interest.icon(context),
                    accent: interest.color(context),
                    isSelected: interests.contains(interest),
                    onTap: () => onSelected(interest),
                    onEdit: custom == null
                        ? null
                        : () => unawaited(_edit(context, topic: custom)),
                  );
                },
              ),
              if (!canCreate)
                SliverPadding(
                  padding: const EdgeInsets.only(top: AppSpacing.lg),
                  sliver: SliverToBoxAdapter(
                    child: Text(
                      l10n.topicLimitReached(TopicRepository.maxCustom),
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ),
                ),
            ],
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

/// A topic to toggle: its icon and name on a 16% tint of its accent, 50%
/// with a 2px border and a check badge once selected. With [onEdit], a
/// button next to the name changes it.
class InterestTile extends StatelessWidget {
  const InterestTile({
    required this.label,
    required this.icon,
    required this.accent,
    required this.isSelected,
    required this.onTap,
    this.onEdit,
    super.key,
  });

  final String label;
  final IconData icon;
  final Color accent;
  final bool isSelected;

  /// `null` for a tile that only shows a topic, like a preview.
  final VoidCallback? onTap;
  final VoidCallback? onEdit;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.xl),
  );

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    final VoidCallback? onEdit = this.onEdit;

    return Semantics(
      button: onTap != null,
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
            onLongPress: onEdit,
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
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyLarge?.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (onEdit != null)
                        // Hangs into the padding, so the label keeps its
                        // line while the button keeps a full touch target.
                        SizedBox.square(
                          dimension: 24,
                          child: OverflowBox(
                            maxWidth: 48,
                            maxHeight: 48,
                            child: IconButton(
                              onPressed: onEdit,
                              icon: const Icon(AppIcons.edit, size: 18),
                              color: colors.textSecondary,
                              tooltip: context.l10n.topicEdit(label),
                            ),
                          ),
                        ),
                    ],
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

/// The last tile: makes a topic. Outlined rather than tinted, so it doesn't
/// read as one more topic to pick.
class _AddTopicTile extends StatelessWidget {
  const _AddTopicTile({required this.onTap});

  final VoidCallback onTap;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.xl),
  );

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Semantics(
      button: true,
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(
          borderRadius: _radius,
          side: BorderSide(color: colors.borderDefault, width: 1.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(AppIcons.add, size: 28, color: colors.textBrand),
                const Spacer(),
                Text(
                  context.l10n.topicAdd,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.textBrand,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
