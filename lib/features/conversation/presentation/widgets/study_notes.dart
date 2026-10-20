import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:mindflow/features/conversation/presentation/widgets/lesson_diagram_view.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// The diagram and key takeaways of an answer and, with [onFollowUp], the
/// questions to ask next. Tapping a diagram step asks about it too.
class StudyNotes extends StatelessWidget {
  const StudyNotes({
    required this.insights,
    this.onFollowUp,
    this.initiallyExpanded = true,
    super.key,
  });

  final AnswerInsights insights;

  /// Called with the tapped question. The questions are hidden without it.
  final ValueChanged<String>? onFollowUp;

  /// Whether the diagram and takeaways start open; collapsed, only their
  /// headers show.
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        if (insights.diagram case final LessonDiagram diagram?) ...[
          _Diagram(
            diagram: diagram,
            initiallyExpanded: initiallyExpanded,
            onNodeTap: switch (onFollowUp) {
              final ValueChanged<String> onFollowUp? => (node) => onFollowUp(
                l10n.diagramExplainNode(node.label),
              ),
              null => null,
            },
          ),
          if (insights.takeaways.isNotEmpty) const Gap(AppSpacing.md),
        ],
        if (insights.takeaways.isNotEmpty)
          _Takeaways(
            takeaways: insights.takeaways,
            initiallyExpanded: initiallyExpanded,
          ),
        if (onFollowUp case final ValueChanged<String> onFollowUp?
            when insights.followUps.isNotEmpty) ...[
          const Gap(AppSpacing.xl),
          Text(
            l10n.insightsKeepExploring,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const Gap(AppSpacing.md),
          for (final String question in insights.followUps) ...[
            _FollowUpButton(
              question: question,
              onPressed: () => onFollowUp(question),
            ),
            if (question != insights.followUps.last) const Gap(AppSpacing.md),
          ],
        ],
      ],
    );
  }
}

/// Shown where the study notes will appear while they're being written.
class StudyNotesPlaceholder extends StatelessWidget {
  const StudyNotesPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = context.colors.textSecondary;

    return Row(
      children: [
        Icon(AppIcons.autoAwesome, size: AppSpacing.xl, color: color),
        const Gap(AppSpacing.md),
        // The shimmer repaints every frame; keep that inside this line.
        RepaintBoundary(
          child: Shimmer.fromColors(
            baseColor: color,
            highlightColor: context.colors.textPrimary,
            child: Text(
              context.l10n.insightsWriting,
              style: context.textTheme.labelMedium,
            ),
          ),
        ),
      ],
    );
  }
}

class _Takeaways extends StatelessWidget {
  const _Takeaways({required this.takeaways, required this.initiallyExpanded});

  final List<String> takeaways;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final Color accent = context.colors.textBrand;

    return _NotesSection(
      icon: AppIcons.lightbulb,
      title: context.l10n.insightsTakeaways,
      initiallyExpanded: initiallyExpanded,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          for (final String takeaway in takeaways)
            Padding(
              padding: const .only(top: AppSpacing.md),
              child: Row(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    // Centers the icon on the first line.
                    padding: const .only(top: AppSpacing.xs),
                    child: Icon(
                      AppIcons.checkCircle,
                      size: AppSpacing.xl,
                      fill: 1,
                      color: accent,
                    ),
                  ),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(takeaway, style: context.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// The answer's diagram. Tapping a step asks about it; the full-screen view
/// can be zoomed.
class _Diagram extends StatelessWidget {
  const _Diagram({
    required this.diagram,
    required this.initiallyExpanded,
    this.onNodeTap,
  });

  final LessonDiagram diagram;
  final bool initiallyExpanded;
  final ValueChanged<DiagramNode>? onNodeTap;

  Future<void> _openFullScreen(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            leading: const CloseButton(),
            title: Text(diagram.title),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) => InteractiveViewer(
              // Unconstrained: a tall diagram keeps its height and pans.
              constrained: false,
              maxScale: 4,
              child: SizedBox(
                width: constraints.maxWidth,
                child: Padding(
                  padding: const .all(AppSpacing.xl),
                  child: LessonDiagramView(
                    diagram: diagram,
                    onNodeTap: onNodeTap == null
                        ? null
                        : (node) {
                            Navigator.of(context).pop();
                            onNodeTap!(node);
                          },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return _NotesSection(
      icon: AppIcons.accountTree,
      title: diagram.title.isEmpty ? l10n.diagramTitle : diagram.title,
      initiallyExpanded: initiallyExpanded,
      trailing: IconButton(
        tooltip: l10n.diagramExpand,
        visualDensity: .compact,
        icon: const Icon(AppIcons.openInFull, size: AppSpacing.xl),
        onPressed: () => unawaited(_openFullScreen(context)),
      ),
      child: Padding(
        padding: const .only(top: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            LessonDiagramView(diagram: diagram, onNodeTap: onNodeTap),
            if (onNodeTap != null) ...[
              const Gap(AppSpacing.lg),
              Text(
                l10n.diagramTapHint,
                textAlign: .center,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A card of the study notes that opens and closes from its header.
class _NotesSection extends StatefulWidget {
  const _NotesSection({
    required this.icon,
    required this.title,
    required this.initiallyExpanded,
    required this.child,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final bool initiallyExpanded;
  final Widget child;

  /// Shown in the header, before the open/close arrow.
  final Widget? trailing;

  @override
  State<_NotesSection> createState() => _NotesSectionState();
}

class _NotesSectionState extends State<_NotesSection> {
  late bool _expanded = widget.initiallyExpanded;

  static const BorderRadius _radius = .all(.circular(AppSpacing.lg));
  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    // On the page color inside the answer's card, with a subtle edge.
    return Material(
      color: context.colors.backgroundPage,
      shape: RoundedRectangleBorder(
        borderRadius: _radius,
        side: BorderSide(color: context.colors.borderSubtle),
      ),
      clipBehavior: .antiAlias,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const .all(AppSpacing.lg),
              child: Row(
                children: [
                  IconTile(icon: widget.icon, size: 32),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: context.textTheme.titleSmall,
                    ),
                  ),
                  ?widget.trailing,
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: _duration,
                    child: Icon(
                      AppIcons.expandMore,
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: _duration,
            curve: Curves.easeOut,
            alignment: .topCenter,
            child: _expanded
                ? Padding(
                    padding: const .fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.none,
                      AppSpacing.lg,
                      AppSpacing.lg,
                    ),
                    child: widget.child,
                  )
                : const SizedBox(width: .infinity),
          ),
        ],
      ),
    );
  }
}

class _FollowUpButton extends StatelessWidget {
  const _FollowUpButton({required this.question, required this.onPressed});

  final String question;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;
    const BorderRadius radius = .all(.circular(AppSpacing.lg));

    // A suggested question, tonal like a selected chip: tapping asks it.
    return Material(
      color: colors.interactiveSecondary,
      borderRadius: radius,
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const .symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    question,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: colors.onInteractiveSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Gap(AppSpacing.md),
                Icon(
                  AppIcons.northEast,
                  size: AppSpacing.xl,
                  color: colors.onInteractiveSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
