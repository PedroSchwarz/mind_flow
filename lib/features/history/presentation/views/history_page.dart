import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/history/presentation/widgets/history_conversation_list.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  static const String routeName = 'history';

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late final HistoryCubit _cubit;

  /// Rows in the skeleton: about a screenful.
  static const int _skeletonCount = 6;

  @override
  void initState() {
    super.initState();
    _cubit = locator<HistoryCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _openThread(Conversation conversation) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.routeName,
        pathParameters: {'id': conversation.id},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return ContentWidth(
      maxWidth: AppLayout.wideWidth,
      builder: (context, insets) => Scaffold(
        appBar: AppBar(
          toolbarHeight: 64,
          // Lines up with the content's edge.
          titleSpacing: AppSpacing.xl + insets.left,
          title: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Text(l10n.historyTitle),
              BlocSelector<HistoryCubit, HistoryState, int?>(
                bloc: _cubit,
                selector: (state) => state.conversations?.length,
                builder: (context, count) {
                  if (count == null) return const SizedBox.shrink();
                  return Text(
                    l10n.historyConversationCount(count),
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        body: CustomScrollView(
          slivers: [
            const SliverGap(AppSpacing.md),
            SliverPadding(
              padding: insets,
              sliver: SliverToBoxAdapter(
                child: BlocBuilder<HistoryCubit, HistoryState>(
                  bloc: _cubit,
                  buildWhen: (previous, current) =>
                      previous.user?.interests != current.user?.interests ||
                      previous.selectedInterest != current.selectedInterest,
                  builder: (context, state) {
                    if (state.userInterests.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    // Catalog order, so the chips don't shuffle between launches.
                    return InterestFilterBar(
                      interests: TopicScope.of(
                        context,
                      ).ordered(state.userInterests),
                      selected: state.selectedInterest,
                      onSelected: _cubit.toggleInterest,
                      noneLabel: l10n.filterAll,
                      onClear: _cubit.clearInterest,
                    );
                  },
                ),
              ),
            ),
            SliverPadding(
              padding: insets.copyWith(bottom: AppSpacing.xxxxl),
              sliver: BlocBuilder<HistoryCubit, HistoryState>(
                bloc: _cubit,
                buildWhen: (previous, current) =>
                    previous.conversations != current.conversations ||
                    previous.selectedInterest != current.selectedInterest,
                builder: (context, state) {
                  final List<ConversationSummary>? conversations =
                      state.conversations;
                  if (conversations == null) {
                    return const SliverPadding(
                      padding: .only(top: AppSpacing.xl),
                      sliver: ConversationHistorySkeleton(
                        count: _skeletonCount,
                      ),
                    );
                  }

                  if (conversations.isEmpty) {
                    final UserInterest? interest = state.selectedInterest;
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: EmptyState(
                          icon: AppIcons.history,
                          title: interest == null
                              ? l10n.historyNoConversations
                              : l10n.homeStartConversation(
                                  interest.label(context),
                                ),
                          action: AppButton.tonal(
                            onPressed: () =>
                                context.goNamed(HomePage.routeName),
                            icon: AppIcons.chatBubble,
                            label: l10n.startConversation,
                          ),
                        ),
                      ),
                    );
                  }

                  final now = DateTime.now();
                  return HistoryConversationList(
                    days: state.days,
                    today: DateTime(now.year, now.month, now.day),
                    onTap: _openThread,
                    onDelete: _cubit.delete,
                    onUndoDelete: _cubit.undoDelete,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
