import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/app_color_scheme.dart';
import 'package:mindflow/app/design_system/app_spacing.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/history/presentation/widgets/history_conversation_list.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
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

    return Scaffold(
      appBar: AppBar(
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
          SliverToBoxAdapter(
            child: BlocBuilder<HistoryCubit, HistoryState>(
              bloc: _cubit,
              buildWhen: (previous, current) =>
                  previous.user?.interests != current.user?.interests ||
                  previous.selectedInterest != current.selectedInterest,
              builder: (context, state) {
                if (state.userInterests.isEmpty) {
                  return const SizedBox.shrink();
                }
                // Enum order, so the chips don't shuffle between launches.
                return InterestFilterBar(
                  interests: UserInterest.values
                      .where(state.userInterests.contains)
                      .toList(),
                  selected: state.selectedInterest,
                  onSelected: _cubit.toggleInterest,
                );
              },
            ),
          ),
          SliverPadding(
            padding: const .symmetric(horizontal: AppSpacing.xl),
            sliver: SliverToBoxAdapter(
              child: BlocSelector<HistoryCubit, HistoryState, bool>(
                bloc: _cubit,
                selector: (state) => state.selectedInterest != null,
                builder: (context, hasFilters) {
                  return Align(
                    alignment: .centerLeft,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: hasFilters
                          ? ActionChip(
                              onPressed: _cubit.clearInterest,
                              avatar: const Icon(Icons.close),
                              label: Text(l10n.homeClearFilters),
                            )
                          : const SizedBox.shrink(),
                    ),
                  );
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const .only(bottom: AppSpacing.xxxxl),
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
                    sliver: ConversationHistorySkeleton(count: _skeletonCount),
                  );
                }

                if (conversations.isEmpty) {
                  final UserInterest? interest = state.selectedInterest;
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: const .all(AppSpacing.xxxl),
                        child: Column(
                          mainAxisSize: .min,
                          children: [
                            Icon(
                              Icons.history,
                              size: AppSpacing.xxxxl * 2,
                              color: context.colors.textSecondary,
                            ),
                            const Gap(AppSpacing.xl),
                            Text(
                              interest == null
                                  ? l10n.historyNoConversations
                                  : l10n.homeStartConversation(
                                      interest.label(l10n),
                                    ),
                              style: context.textTheme.bodyLarge,
                              textAlign: .center,
                            ),
                          ],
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
    );
  }
}
