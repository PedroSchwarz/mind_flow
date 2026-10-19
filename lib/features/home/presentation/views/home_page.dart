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
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/history/presentation/views/history_page.dart';
import 'package:mindflow/features/home/domain/enums/part_of_day.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/home/presentation/widgets/answer_view.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/profile/presentation/views/profile_page.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/progress/views/progress_page.dart';
import 'package:mindflow/features/study/presentation/progress/widgets/streak_chip.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_label.dart';
import 'package:mindflow/l10n/l10n.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = 'home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _cubit;

  /// The streak and today's goal, for the chip.
  late final ProgressCubit _progressCubit;

  /// Owned here so the field can be cleared when the cubit resets the
  /// question.
  final TextEditingController _questionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cubit = locator<HomeCubit>()..load();
    _progressCubit = locator<ProgressCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    unawaited(_progressCubit.close());
    _questionController.dispose();
    super.dispose();
  }

  void _submit() => unawaited(_cubit.submit());

  void _openThread(Conversation conversation) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.routeName,
        pathParameters: {'id': conversation.id},
      ),
    );
  }

  /// Asks [question] in [conversation]'s thread.
  void _askFollowUp(Conversation conversation, String question) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.routeName,
        pathParameters: {'id': conversation.id},
        queryParameters: {ConversationThreadPage.askParameter: question},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<HomeCubit, HomeState>(
      bloc: _cubit,
      // The question is reset once it's answered: empty the field too.
      // Typing never triggers this, since the field already holds the text.
      listenWhen: (previous, current) =>
          previous.question != current.question &&
          current.question != _questionController.text,
      listener: (context, state) => _questionController.text = state.question,
      child: Scaffold(
        appBar: AppBar(
          leading: BlocSelector<HomeCubit, HomeState, String?>(
            bloc: _cubit,
            selector: (state) => state.user?.username,
            builder: (context, username) {
              if (username == null || username.isEmpty) {
                return const SizedBox.shrink();
              }
              return IconButton(
                tooltip: l10n.profileOpen,
                onPressed: () =>
                    unawaited(context.pushNamed<void>(ProfilePage.routeName)),
                icon: CircleAvatar(
                  radius: AppSpacing.xl,
                  // characters: the first grapheme, so an emoji or accented
                  // initial isn't cut in half.
                  child: Text(username.characters.first.toUpperCase()),
                ),
              );
            },
          ),
          title: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              BlocSelector<HomeCubit, HomeState, String?>(
                bloc: _cubit,
                selector: (state) => state.user?.username,
                builder: (context, username) {
                  if (username == null) return const SizedBox.shrink();
                  return Text(
                    l10n.homeGreeting(
                      PartOfDay.of(DateTime.now()).name,
                      username,
                    ),
                  );
                },
              ),
              Text(
                l10n.homeTitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          actions: [
            BlocBuilder<ProgressCubit, ProgressState>(
              bloc: _progressCubit,
              builder: (context, state) => StreakChip(
                state: state,
                onTap: () =>
                    unawaited(context.pushNamed<void>(ProgressPage.routeName)),
              ),
            ),
            const Gap(AppSpacing.lg),
          ],
        ),
        body: CustomScrollView(
          slivers: [
            const SliverGap(AppSpacing.md),
            SliverToBoxAdapter(
              child: BlocBuilder<HomeCubit, HomeState>(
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
              sliver: SliverList.list(
                children: [
                  BlocSelector<HomeCubit, HomeState, bool>(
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
                  const Gap(AppSpacing.md),
                  TextField(
                    controller: _questionController,
                    onTapOutside: (_) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    onChanged: _cubit.questionChanged,
                    decoration: .new(
                      hint: Text(l10n.messageHint),
                      label: Text(l10n.messageLabel),
                    ),
                    minLines: 1,
                    maxLines: 10,
                    textCapitalization: .sentences,
                  ),
                ],
              ),
            ),
            // Its own sliver, so the answer's title can stay pinned above it.
            BlocSelector<HomeCubit, HomeState, AnswerState>(
              bloc: _cubit,
              selector: (state) => state.answer,
              builder: (context, answer) => AnswerView(
                answer: answer,
                onDismissAnswer: _cubit.onDismissAnswer,
                onDismissConversation: _cubit.onDismissConversation,
                onContinueConversation: _openThread,
                onAskFollowUp: _askFollowUp,
              ),
            ),
            const SliverGap(AppSpacing.xxxl),
            const SliverToBoxAdapter(child: Divider()),
            // Stays under the app bar while the conversations scroll; opaque so
            // the rows don't show through it.
            PinnedHeaderSliver(
              child: ColoredBox(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Padding(
                  padding: const .fromLTRB(
                    AppSpacing.xl,
                    AppSpacing.md,
                    AppSpacing.md,
                    AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.homeRecentConversations,
                          style: context.textTheme.titleLarge,
                        ),
                      ),
                      const Gap(AppSpacing.xl),
                      BlocSelector<HomeCubit, HomeState, String>(
                        bloc: _cubit,
                        selector: (state) => state.conversationCount,
                        builder: (context, count) {
                          return Text(
                            count,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.textSecondary,
                            ),
                          );
                        },
                      ),
                      const Gap(AppSpacing.md),
                      TextButton(
                        onPressed: () => context.goNamed(HistoryPage.routeName),
                        child: Text(l10n.historySeeAll),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Keeps the last rows above the home indicator.
            SliverSafeArea(
              top: false,
              sliver: SliverPadding(
                // Bottom space so the last row can scroll clear of the FAB.
                padding: const .fromLTRB(
                  AppSpacing.none,
                  AppSpacing.none,
                  AppSpacing.none,
                  AppSpacing.xxxxl * 2,
                ),
                sliver: BlocBuilder<HomeCubit, HomeState>(
                  bloc: _cubit,
                  buildWhen: (previous, current) =>
                      previous.history != current.history ||
                      previous.selectedInterest != current.selectedInterest,
                  builder: (context, state) {
                    final List<Conversation>? history = state.history;
                    if (history == null) {
                      return const ConversationHistorySkeleton(
                        count: ConversationRepository.recentLimit,
                      );
                    }

                    final UserInterest? interest = state.selectedInterest;
                    return ConversationHistory(
                      onTap: _cubit.conversationChanged,
                      onDelete: (conversation) =>
                          unawaited(_cubit.deleteConversation(conversation)),
                      conversations: history,
                      emptyMessage: interest == null
                          ? l10n.homeNoConversations
                          : l10n.homeStartConversation(interest.label(l10n)),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        // Floating: docked would sit on the navigation bar's edge.
        floatingActionButtonLocation: .centerFloat,
        floatingActionButton: BlocSelector<HomeCubit, HomeState, bool>(
          bloc: _cubit,
          selector: (state) => state.canSubmit,
          builder: (context, canSubmit) {
            return FloatingActionButton.extended(
              // No hero: every tab's page is in the same route (the shell's
              // indexed stack), so the default tag would be shared.
              heroTag: null,
              onPressed: canSubmit ? _submit : null,
              label: Text(l10n.startConversation),
              icon: const Icon(Icons.chat_bubble_outline),
              backgroundColor: canSubmit
                  ? context.colors.interactivePrimary
                  : context.colors.interactiveDisabled,
              foregroundColor: canSubmit
                  ? context.colors.onInteractivePrimary
                  : context.colors.onInteractiveDisabled,
            );
          },
        ),
      ),
    );
  }
}
