import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:gap/gap.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/presentation/explain/bloc/explain_cubit.dart';
import 'package:mindflow/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:shimmer/shimmer.dart';

/// Explains [request]'s phrase in a bottom sheet. With [onAsk], the sheet
/// can hand a fuller question over to the thread.
Future<void> showExplainSheet(
  BuildContext context, {
  required ExplainRequest request,
  ValueChanged<String>? onAsk,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => _ExplainSheet(request: request, onAsk: onAsk),
  );
}

class _ExplainSheet extends StatefulWidget {
  const _ExplainSheet({required this.request, this.onAsk});

  final ExplainRequest request;
  final ValueChanged<String>? onAsk;

  @override
  State<_ExplainSheet> createState() => _ExplainSheetState();
}

class _ExplainSheetState extends State<_ExplainSheet> {
  late final ExplainCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ExplainCubit>();
    unawaited(_cubit.start(widget.request));
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _ask(String phrase) {
    final ValueChanged<String>? onAsk = widget.onAsk;
    if (onAsk == null) return;
    Navigator.of(context).pop();
    onAsk(context.l10n.diagramExplainNode(phrase));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocBuilder<ExplainCubit, ExplainState>(
      bloc: _cubit,
      builder: (context, state) {
        return SafeArea(
          child: ConstrainedBox(
            // Room for the answer to stay visible above it.
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.7,
            ),
            child: SingleChildScrollView(
              padding: const .fromLTRB(
                AppSpacing.xl,
                AppSpacing.none,
                AppSpacing.xl,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  _Quote(phrase: state.phrase),
                  const Gap(AppSpacing.xl),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOut,
                    alignment: .topCenter,
                    child: switch (state) {
                      ExplainState(failure: final QuestionFailure failure?) =>
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Row(
                              crossAxisAlignment: .start,
                              children: [
                                Icon(
                                  AppIcons.cloudOff,
                                  color: context.colors.statusError,
                                ),
                                const Gap(AppSpacing.md),
                                Expanded(
                                  child: Text(
                                    failure.message(l10n),
                                    style: context.textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(AppSpacing.md),
                            AppButton.tonal(
                              onPressed: () => unawaited(_cubit.retry()),
                              icon: AppIcons.refresh,
                              label: l10n.explainRetry,
                            ),
                          ],
                        ),
                      ExplainState(explanation: '') => const _Writing(),
                      _ => MarkdownBody(
                        data: state.explanation,
                        styleSheet: MarkdownStyleSheet.fromTheme(
                          Theme.of(context),
                        ).copyWith(p: context.textTheme.bodyLarge),
                      ),
                    },
                  ),
                  if (state.isDone) ...[
                    const Gap(AppSpacing.xl),
                    Wrap(
                      spacing: AppSpacing.md,
                      runSpacing: AppSpacing.md,
                      children: [
                        _SaveCardButton(
                          status: state.cardStatus,
                          onPressed: state.canSaveCard
                              ? () => unawaited(_cubit.saveCard())
                              : null,
                        ),
                        if (widget.onAsk != null)
                          AppButton.outlined(
                            onPressed: () => _ask(state.phrase),
                            icon: AppIcons.forum,
                            label: l10n.explainAskInThread,
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote({required this.phrase});

  final String phrase;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.interactiveSecondary,
        borderRadius: const .all(.circular(AppSpacing.lg)),
      ),
      child: Padding(
        padding: const .all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: .start,
          children: [
            Icon(
              AppIcons.autoAwesome,
              size: 20,
              color: colors.onInteractiveSecondary,
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Text(
                phrase,
                maxLines: 4,
                overflow: .ellipsis,
                style: context.textTheme.titleMedium?.copyWith(
                  color: colors.onInteractiveSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Writing extends StatelessWidget {
  const _Writing();

  @override
  Widget build(BuildContext context) {
    // The shimmer repaints every frame; keep that inside this line.
    return RepaintBoundary(
      child: Shimmer.fromColors(
        baseColor: context.colors.textTertiary,
        highlightColor: context.colors.textPrimary,
        child: Text(
          context.l10n.explainWriting,
          style: context.textTheme.bodyMedium,
        ),
      ),
    );
  }
}

class _SaveCardButton extends StatelessWidget {
  const _SaveCardButton({required this.status, required this.onPressed});

  final ExplainCardStatus status;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final (IconData icon, String label) = switch (status) {
      .saved => (AppIcons.check, l10n.explainCardSaved),
      .failed => (AppIcons.refresh, l10n.explainCardFailed),
      .none || .saving => (AppIcons.style, l10n.explainSaveCard),
    };

    return AppButton(
      onPressed: onPressed,
      isLoading: status == .saving,
      icon: icon,
      label: label,
    );
  }
}
