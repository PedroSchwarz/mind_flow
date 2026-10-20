import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/widgets/confirm_dialog.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/topics/presentation/bloc/topic_editor_cubit.dart';
import 'package:mindflow/features/topics/presentation/extensions/topic_style.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/presentation/widgets/interests_grid.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Makes a topic, or changes [topic], in a bottom sheet. Returns the
/// editor's final state once it saved or deleted; `null` when dismissed.
Future<TopicEditorState?> showTopicEditor(
  BuildContext context, {
  CustomTopic? topic,
}) {
  return showModalBottomSheet<TopicEditorState>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) =>
        TopicEditorSheet(cubit: locator<TopicEditorCubit>(param1: topic)),
  );
}

/// A name field, an icon grid and color swatches, over a live preview of
/// the tile they make.
class TopicEditorSheet extends StatefulWidget {
  const TopicEditorSheet({required this.cubit, super.key});

  /// Closed with the sheet.
  final TopicEditorCubit cubit;

  @override
  State<TopicEditorSheet> createState() => _TopicEditorSheetState();
}

class _TopicEditorSheetState extends State<TopicEditorSheet> {
  late final TextEditingController _name = TextEditingController(
    text: widget.cubit.state.name,
  );

  TopicEditorCubit get _cubit => widget.cubit;

  @override
  void dispose() {
    _name.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  void _save() {
    final TopicCatalog catalog = TopicScope.of(context);
    unawaited(
      _cubit.save(
        takenNames: {
          for (final interest in catalog.all) interest.label(context),
        },
        languageCode: Localizations.localeOf(context).languageCode,
      ),
    );
  }

  Future<void> _delete() async {
    final AppLocalizations l10n = context.l10n;
    final bool confirmed = await showConfirmDialog(
      context,
      title: l10n.topicDeleteTitle,
      message: l10n.topicDeleteMessage,
      action: l10n.topicDelete,
    );
    if (confirmed) await _cubit.delete();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocConsumer<TopicEditorCubit, TopicEditorState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          previous.outcome == null && current.outcome != null,
      listener: (context, state) => Navigator.of(context).pop(state),
      builder: (context, state) {
        final Color accent = state.color.value;

        return Padding(
          // Above the keyboard, so the field and the button stay visible.
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.none,
                    AppSpacing.xl,
                    AppSpacing.lg,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      PageHeading(
                        title: state.isNew
                            ? l10n.topicNewTitle
                            : l10n.topicEditTitle,
                        message: l10n.topicEditorMessage,
                      ),
                      const Gap(AppSpacing.xl),
                      Center(
                        child: SizedBox(
                          width: 160,
                          height: 108,
                          child: ExcludeSemantics(
                            child: InterestTile(
                              label: state.name.trim().isEmpty
                                  ? l10n.topicNameLabel
                                  : state.name.trim(),
                              icon: state.icon.data,
                              accent: accent,
                              isSelected: true,
                              onTap: null,
                            ),
                          ),
                        ),
                      ),
                      const Gap(AppSpacing.xl),
                      AppTextField(
                        controller: _name,
                        label: l10n.topicNameLabel,
                        hint: l10n.topicNameHint,
                        errorText: switch (state.error) {
                          .nameTaken => l10n.topicNameTaken,
                          .saveFailed => l10n.topicSaveError,
                          null => null,
                        },
                        maxLength: TopicRepository.maxNameLength,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.done,
                        autofocus: state.isNew,
                        onChanged: _cubit.nameChanged,
                        onSubmitted: (_) => _save(),
                      ),
                      const Gap(AppSpacing.lg),
                      _FieldLabel(l10n.topicColorLabel),
                      const Gap(AppSpacing.sm),
                      Wrap(
                        spacing: AppSpacing.md,
                        runSpacing: AppSpacing.md,
                        children: [
                          for (final TopicColor color in TopicColor.values)
                            _ColorSwatch(
                              color: color.value,
                              label: color.label(l10n),
                              isSelected: color == state.color,
                              onTap: () => _cubit.colorSelected(color),
                            ),
                        ],
                      ),
                      const Gap(AppSpacing.lg),
                      _FieldLabel(l10n.topicIconLabel),
                      const Gap(AppSpacing.sm),
                      GridView.count(
                        shrinkWrap: true,
                        // Not the safe area's: the buttons below take it.
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 6,
                        mainAxisSpacing: AppSpacing.sm,
                        crossAxisSpacing: AppSpacing.sm,
                        children: [
                          for (final TopicIcon icon in TopicIcon.values)
                            _IconChoice(
                              icon: icon.data,
                              accent: accent,
                              isSelected: icon == state.icon,
                              onTap: () => _cubit.iconSelected(icon),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Pinned under the fields, so saving never needs a scroll.
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.md,
                    AppSpacing.xl,
                    AppSpacing.lg,
                  ),
                  child: Row(
                    children: [
                      if (!state.isNew) ...[
                        AppButton.text(
                          label: l10n.topicDelete,
                          icon: AppIcons.delete,
                          onPressed: state.isSaving
                              ? null
                              : () => unawaited(_delete()),
                        ),
                        const Gap(AppSpacing.md),
                      ],
                      Expanded(
                        child: AppButton(
                          label: state.isNew
                              ? l10n.topicCreate
                              : l10n.topicSave,
                          icon: state.isNew ? AppIcons.add : AppIcons.check,
                          expand: true,
                          isLoading: state.isSaving,
                          onPressed: state.canSave ? _save : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textTheme.labelLarge?.copyWith(
        color: context.colors.textSecondary,
      ),
    );
  }
}

/// One icon to pick: tinted with the chosen color once selected.
class _IconChoice extends StatelessWidget {
  const _IconChoice({
    required this.icon,
    required this.accent,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final Color accent;
  final bool isSelected;
  final VoidCallback onTap;

  static const BorderRadius _radius = BorderRadius.all(
    Radius.circular(AppSpacing.md),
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
          color: isSelected
              ? accent.withValues(alpha: 0.5)
              : colors.backgroundMuted,
          border: Border.all(
            color: isSelected ? colors.textPrimary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: _radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Center(
              child: Icon(
                icon,
                size: 22,
                fill: isSelected ? 1 : 0,
                color: colors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One color to pick: a filled circle, ringed with a check once selected.
class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.color,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final Color color;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          width: 44,
          height: 44,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? colors.textPrimary : Colors.transparent,
              width: 2,
            ),
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: isSelected
                ? const Icon(
                    AppIcons.check,
                    size: 20,
                    color: AppColors.neutral950,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

extension on TopicColor {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .blue => l10n.topicColorBlue,
      .green => l10n.topicColorGreen,
      .orange => l10n.topicColorOrange,
      .red => l10n.topicColorRed,
      .pink => l10n.topicColorPink,
      .purple => l10n.topicColorPurple,
      .amber => l10n.topicColorAmber,
      .teal => l10n.topicColorTeal,
    };
  }
}
