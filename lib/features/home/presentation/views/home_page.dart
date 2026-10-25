import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/conversation/presentation/widgets/attachment_chip.dart';
import 'package:mindflow/features/conversation/presentation/widgets/attachment_picker.dart';
import 'package:mindflow/features/history/presentation/views/history_page.dart';
import 'package:mindflow/features/home/domain/enums/part_of_day.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/home/presentation/widgets/answer_view.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/home/presentation/widgets/starter_questions.dart';
import 'package:mindflow/features/learn/presentation/views/learn_page.dart';
import 'package:mindflow/features/profile/presentation/views/profile_page.dart';
import 'package:mindflow/features/study/presentation/progress/bloc/progress_cubit.dart';
import 'package:mindflow/features/study/presentation/progress/views/progress_page.dart';
import 'package:mindflow/features/study/presentation/progress/widgets/streak_chip.dart';
import 'package:mindflow/features/study/presentation/quiz/views/quiz_page.dart';
import 'package:mindflow/features/study/presentation/review/views/review_page.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Ask anything, get an answer with study notes, then keep going: continue
/// the thread, take a quiz, review cards or start a lesson.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = 'home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _cubit;

  /// The streak and today's goal, for the chip, and the cards due.
  late final ProgressCubit _progressCubit;

  /// Owned here so the field can be cleared when the cubit resets the
  /// question.
  final TextEditingController _questionController = TextEditingController();

  /// Whether the answer sheet is showing.
  bool _isSheetOpen = false;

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

  void _submit() {
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(_cubit.submit());
  }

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

  /// A new question, a past conversation, or a failure while the sheet is
  /// closed shows up in the sheet. Not an answer still being written after
  /// its sheet was closed: that one is saved to the history quietly.
  bool _opensSheet(AnswerState previous, AnswerState current) {
    if (_isSheetOpen) return false;
    return switch (current) {
      AnswerLoading(partial: '') => previous is! AnswerLoading,
      AnswerHistory() => previous is! AnswerHistory,
      AnswerFailure() => true,
      _ => false,
    };
  }

  /// Shows the answer in a sheet that follows it as it's written. Closing
  /// the sheet clears the answer, as its close button does.
  Future<void> _showAnswerSheet() async {
    _isSheetOpen = true;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: AppLayout.readingWidth),
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.9,
        minChildSize: 0.5,
        snap: true,
        snapSizes: const [0.9],
        builder: (context, scrollController) =>
            BlocConsumer<HomeCubit, HomeState>(
              bloc: _cubit,
              // Cleared while showing, by its close button or by deleting
              // the conversation in it: the sheet goes too. Its own route,
              // even if a page was opened over it since.
              listenWhen: (previous, current) =>
                  previous.answer is! AnswerInitial &&
                  current.answer is AnswerInitial,
              listener: (context, state) {
                final ModalRoute<Object?>? sheet = ModalRoute.of(context);
                if (sheet == null || !sheet.isActive) return;
                // Animated when it's on top; at once when it's covered.
                if (sheet.isCurrent) {
                  Navigator.of(context).pop();
                } else {
                  Navigator.of(context).removeRoute(sheet);
                }
              },
              buildWhen: (previous, current) =>
                  previous.answer != current.answer,
              builder: (context, state) => CustomScrollView(
                controller: scrollController,
                slivers: [
                  AnswerView(
                    answer: state.answer,
                    inSheet: true,
                    onDismissAnswer: _cubit.onDismissAnswer,
                    onDismissConversation: _cubit.onDismissConversation,
                    onContinueConversation: _openThread,
                    onAskFollowUp: _askFollowUp,
                    onQuiz: _quiz,
                    onRetry: _submit,
                  ),
                  SliverGap(
                    AppSpacing.xxl + MediaQuery.viewPaddingOf(context).bottom,
                  ),
                ],
              ),
            ),
      ),
    );
    _isSheetOpen = false;
    if (!mounted) return;
    switch (_cubit.state.answer) {
      case AnswerHistory():
        _cubit.onDismissConversation();
      // Still being written: it's saved to the history once it's done.
      case AnswerInitial() || AnswerLoading():
        break;
      case AnswerSuccess() || AnswerFailure():
        _cubit.onDismissAnswer();
    }
  }

  void _quiz(Conversation conversation) {
    unawaited(
      context.pushNamed<void>(
        QuizPage.routeName,
        pathParameters: {'id': conversation.id},
      ),
    );
  }

  /// The interests to ask about, and the question.
  List<Widget> _askSlivers(AppLocalizations l10n) => [
    // The interest is the new question's, and filters the history.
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
          // Catalog order, so the chips don't shuffle between launches.
          return InterestFilterBar(
            interests: TopicScope.of(context).ordered(state.userInterests),
            selected: state.selectedInterest,
            onSelected: _cubit.toggleInterest,
            noneLabel: l10n.filterAll,
            onClear: _cubit.clearInterest,
          );
        },
      ),
    ),
    const SliverGap(AppSpacing.lg),
    SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      sliver: SliverToBoxAdapter(
        child: _AskComposer(
          cubit: _cubit,
          controller: _questionController,
          onSubmit: _submit,
        ),
      ),
    ),
  ];

  /// Before the first question: somewhere to start.
  Widget _starters({required double top}) =>
      BlocSelector<HomeCubit, HomeState, Set<UserInterest>?>(
        bloc: _cubit,
        selector: (state) => state.isFirstRun && state.answer is AnswerInitial
            ? state.userInterests
            : null,
        builder: (context, interests) => switch (interests) {
          final Set<UserInterest> interests => SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.xl,
              top,
              AppSpacing.xl,
              AppSpacing.none,
            ),
            sliver: SliverToBoxAdapter(
              child: StarterQuestions(
                interests: interests,
                onAsk: (question, interest) {
                  FocusManager.instance.primaryFocus?.unfocus();
                  unawaited(_cubit.ask(question, interest: interest));
                },
              ),
            ),
          ),
          null => const SliverToBoxAdapter(),
        },
      );

  /// Due cards and lessons.
  List<Widget> _keepLearningSlivers(AppLocalizations l10n) => [
    SliverToBoxAdapter(child: SectionHeader(title: l10n.homeKeepLearning)),
    const SliverGap(AppSpacing.sm),
    SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      sliver: SliverToBoxAdapter(
        child:
            BlocSelector<
              ProgressCubit,
              ProgressState,
              ({int due, bool hasCards})
            >(
              bloc: _progressCubit,
              selector: (state) => (
                due: state.progress?.dueCardCount ?? 0,
                hasCards: (state.progress?.cardCount ?? 0) > 0,
              ),
              builder: (context, cards) => _QuickActions(
                dueCount: cards.due,
                hasCards: cards.hasCards,
                onReview: () => context.goNamed(ReviewPage.routeName),
                onLearn: () => context.goNamed(LearnPage.routeName),
              ),
            ),
      ),
    ),
  ];

  /// Hidden until there's a conversation: an empty list adds nothing the
  /// starter questions don't say better.
  Widget _recent({required double top}) =>
      BlocSelector<HomeCubit, HomeState, bool>(
        bloc: _cubit,
        selector: (state) => state.isFirstRun,
        builder: (context, isFirstRun) => isFirstRun
            ? const SliverToBoxAdapter()
            : _RecentConversations(cubit: _cubit, top: top),
      );

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return MultiBlocListener(
      listeners: [
        BlocListener<HomeCubit, HomeState>(
          bloc: _cubit,
          // The question is reset once it's answered: empty the field too.
          // Typing never triggers this, since the field already holds the
          // text.
          listenWhen: (previous, current) =>
              previous.question != current.question &&
              current.question != _questionController.text,
          listener: (context, state) =>
              _questionController.text = state.question,
        ),
        BlocListener<HomeCubit, HomeState>(
          bloc: _cubit,
          listenWhen: (previous, current) =>
              _opensSheet(previous.answer, current.answer),
          listener: (context, state) => unawaited(_showAnswerSheet()),
        ),
      ],
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWide = constraints.maxWidth >= AppLayout.twoColumns;
          // The title and actions line up with the content's edges.
          final double inset = AppLayout.inset(
            constraints.maxWidth,
            isWide ? AppLayout.wideWidth : AppLayout.contentWidth,
          );
          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 64,
              titleSpacing: AppSpacing.xl + inset,
              actionsPadding: EdgeInsets.only(right: inset),
              title: Row(
                children: [
                  BlocSelector<HomeCubit, HomeState, String?>(
                    bloc: _cubit,
                    selector: (state) => state.user?.username,
                    builder: (context, username) {
                      if (username == null || username.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.lg),
                        child: _Avatar(
                          username: username,
                          tooltip: l10n.profileOpen,
                          onTap: () => unawaited(
                            context.pushNamed<void>(ProfilePage.routeName),
                          ),
                        ),
                      );
                    },
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BlocSelector<HomeCubit, HomeState, String?>(
                          bloc: _cubit,
                          selector: (state) => state.user?.username,
                          builder: (context, username) {
                            if (username == null) {
                              return const SizedBox.shrink();
                            }
                            return Text(
                              l10n.homeGreeting(
                                PartOfDay.of(DateTime.now()).name,
                                username,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            );
                          },
                        ),
                        Text(
                          l10n.homeTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                BlocBuilder<ProgressCubit, ProgressState>(
                  bloc: _progressCubit,
                  builder: (context, state) => StreakChip(
                    state: state,
                    onTap: () => unawaited(
                      context.pushNamed<void>(ProgressPage.routeName),
                    ),
                  ),
                ),
                const Gap(AppSpacing.xl),
              ],
            ),
            body: CustomScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                const SliverGap(AppSpacing.md),
                // Wide: asking on the left, what's been asked on the right.
                if (isWide)
                  SliverContentWidth(
                    maxWidth: AppLayout.wideWidth,
                    slivers: [
                      SliverCrossAxisGroup(
                        slivers: [
                          SliverCrossAxisExpanded(
                            flex: 5,
                            sliver: SliverMainAxisGroup(
                              slivers: [
                                ..._askSlivers(l10n),
                                const SliverGap(AppSpacing.xxxl),
                                ..._keepLearningSlivers(l10n),
                              ],
                            ),
                          ),
                          SliverCrossAxisExpanded(
                            flex: 4,
                            sliver: SliverMainAxisGroup(
                              slivers: [
                                _starters(top: AppSpacing.none),
                                _recent(top: AppSpacing.none),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                else
                  SliverContentWidth(
                    slivers: [
                      ..._askSlivers(l10n),
                      _starters(top: AppSpacing.xxl),
                      const SliverGap(AppSpacing.xxxl),
                      ..._keepLearningSlivers(l10n),
                      _recent(top: AppSpacing.xxxl),
                    ],
                  ),
                const SliverGap(AppSpacing.xxxxl),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// The question field and the button that asks it.
class _AskComposer extends StatelessWidget {
  const _AskComposer({
    required this.cubit,
    required this.controller,
    required this.onSubmit,
  });

  final HomeCubit cubit;
  final TextEditingController controller;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          controller: controller,
          label: l10n.homeAskLabel,
          hint: l10n.messageHint,
          onChanged: cubit.questionChanged,
          minLines: 2,
          maxLines: 8,
          textCapitalization: TextCapitalization.sentences,
          suffix: AttachButton(onPicked: cubit.attachmentChanged),
        ),
        BlocSelector<HomeCubit, HomeState, Attachment?>(
          bloc: cubit,
          selector: (state) => state.attachment,
          builder: (context, attachment) => switch (attachment) {
            final Attachment attachment => Padding(
              padding: const EdgeInsets.only(top: AppSpacing.md),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: AttachmentChip(
                  attachment: attachment,
                  onRemove: () => cubit.attachmentChanged(null),
                ),
              ),
            ),
            null => const SizedBox.shrink(),
          },
        ),
        const Gap(AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.homeAskHelper,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            const Gap(AppSpacing.lg),
            BlocSelector<HomeCubit, HomeState, (bool, bool)>(
              bloc: cubit,
              selector: (state) =>
                  (state.canSubmit, state.answer is AnswerLoading),
              builder: (context, submit) {
                final (bool canSubmit, bool isLoading) = submit;
                return AppButton(
                  label: l10n.homeAsk,
                  icon: AppIcons.send,
                  isLoading: isLoading,
                  onPressed: canSubmit || isLoading ? onSubmit : null,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

/// Shortcuts to the other ways of learning: due cards first, then lessons.
class _QuickActions extends StatelessWidget {
  const _QuickActions({
    required this.dueCount,
    required this.hasCards,
    required this.onReview,
    required this.onLearn,
  });

  final int dueCount;

  /// Review only shows once a quiz has added cards: before that, it would
  /// only say there's nothing to do.
  final bool hasCards;
  final VoidCallback onReview;
  final VoidCallback onLearn;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (hasCards) ...[
            Expanded(
              child: _QuickAction(
                icon: AppIcons.style,
                title: l10n.navReview,
                subtitle: l10n.reviewDueCount(dueCount),
                isHighlighted: dueCount > 0,
                onTap: onReview,
              ),
            ),
            const Gap(AppSpacing.lg),
          ],
          Expanded(
            child: _QuickAction(
              icon: AppIcons.school,
              title: l10n.homeQuickLearn,
              subtitle: l10n.learnSubtitle,
              onTap: onLearn,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isHighlighted = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// Something is waiting here: the subtitle takes the brand color.
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconTile(icon: icon, filled: isHighlighted),
              const Spacer(),
              Icon(
                AppIcons.arrowForward,
                size: 20,
                color: colors.textSecondary,
              ),
            ],
          ),
          const Gap(AppSpacing.lg),
          Text(title, style: context.textTheme.titleSmall),
          const Gap(AppSpacing.xs),
          Text(
            subtitle,
            style: context.textTheme.bodySmall?.copyWith(
              color: isHighlighted ? colors.textBrand : colors.textSecondary,
              fontWeight: isHighlighted ? FontWeight.w600 : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// The learner's initial: opens the profile.
class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.username,
    required this.tooltip,
    required this.onTap,
  });

  final String username;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColorScheme colors = context.colors;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        excludeSemantics: true,
        child: Material(
          color: colors.interactiveSecondary,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox.square(
              dimension: 44,
              child: Center(
                child: Text(
                  // characters: the first grapheme, so an emoji or accented
                  // initial isn't cut in half.
                  username.characters.first.toUpperCase(),
                  style: context.textTheme.titleMedium?.copyWith(
                    color: colors.onInteractiveSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The latest conversations under a header that stays pinned while they
/// scroll, with a way to see them all.
class _RecentConversations extends StatelessWidget {
  const _RecentConversations({required this.cubit, required this.top});

  final HomeCubit cubit;

  /// Space above the header.
  final double top;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return SliverMainAxisGroup(
      slivers: [
        SliverGap(top),
        // Opaque, so the rows don't show through it.
        PinnedHeaderSliver(
          child: ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: BlocSelector<HomeCubit, HomeState, String>(
                bloc: cubit,
                selector: (state) => state.conversationCount,
                builder: (context, count) => SectionHeader(
                  title: l10n.homeRecentConversations,
                  count: count,
                  actionLabel: l10n.historySeeAll,
                  onAction: () => context.goNamed(HistoryPage.routeName),
                  padding: const EdgeInsets.only(
                    left: AppSpacing.xl,
                    right: AppSpacing.md,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SliverGap(AppSpacing.sm),
        BlocBuilder<HomeCubit, HomeState>(
          bloc: cubit,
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
              onTap: cubit.conversationChanged,
              onDelete: cubit.deleteConversation,
              onUndoDelete: cubit.undoDelete,
              conversations: history,
              emptyMessage: interest == null
                  ? l10n.homeNoConversations
                  : l10n.homeStartConversation(interest.label(context)),
            );
          },
        ),
      ],
    );
  }
}
