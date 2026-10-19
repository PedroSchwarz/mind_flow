import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/conversation/presentation/widgets/conversation_dismissible.dart';
import 'package:mindflow/features/history/presentation/widgets/history_conversation_list.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:mindflow/features/learn/presentation/widgets/level_selector.dart';
import 'package:mindflow/features/learn/presentation/widgets/level_suggestion.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/presentation/views/path_page.dart';
import 'package:mindflow/features/paths/presentation/widgets/path_card.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Guided lessons: a topic, an interest and a level start one in the thread
/// page, or plan a learning path of several. Quick questions stay on Home.
class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  static const String routeName = 'learn';

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  late final LearnCubit _cubit;

  /// Owned here so the field can be cleared when a lesson starts.
  final TextEditingController _topicController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cubit = locator<LearnCubit>()..load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    _topicController.dispose();
    super.dispose();
  }

  void _start() {
    if (!_cubit.state.canStart) return;
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.lessonRouteName,
        extra: _cubit.state.lesson,
      ),
    );
    _cubit.lessonStarted();
  }

  void _planPath() {
    if (!_cubit.state.canStart) return;
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(
      context.pushNamed<void>(
        PathPage.createRouteName,
        extra: _cubit.state.path,
      ),
    );
    _cubit.lessonStarted();
  }

  void _openPath(LearningPath path) {
    unawaited(
      context.pushNamed<void>(
        PathPage.routeName,
        pathParameters: {'id': path.id},
      ),
    );
  }

  void _openLesson(Conversation lesson) {
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.routeName,
        pathParameters: {'id': lesson.id},
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<LearnCubit, LearnState>(
      bloc: _cubit,
      // The topic is reset once its lesson starts: empty the field too.
      // Typing never triggers this, since the field already holds the text.
      listenWhen: (previous, current) =>
          previous.topic != current.topic &&
          current.topic != _topicController.text,
      listener: (context, state) => _topicController.text = state.topic,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Text(l10n.learnTitle),
              Text(
                l10n.learnSubtitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        body: CustomScrollView(
          slivers: [
            BlocBuilder<LearnCubit, LearnState>(
              bloc: _cubit,
              buildWhen: (previous, current) =>
                  previous.user?.interests != current.user?.interests ||
                  previous.interest != current.interest,
              builder: (context, state) {
                if (state.userInterests.isEmpty) {
                  return const SliverToBoxAdapter();
                }
                return SliverList.list(
                  children: [
                    const Gap(AppSpacing.md),
                    _SectionTitle(l10n.learnInterestTitle),
                    const Gap(AppSpacing.md),
                    // Enum order, so the chips don't shuffle between launches.
                    InterestFilterBar(
                      interests: UserInterest.values
                          .where(state.userInterests.contains)
                          .toList(),
                      selected: state.interest,
                      onSelected: _cubit.toggleInterest,
                    ),
                  ],
                );
              },
            ),
            SliverPadding(
              padding: const .symmetric(horizontal: AppSpacing.xl),
              sliver: SliverList.list(
                children: [
                  const Gap(AppSpacing.xxxl),
                  _SectionTitle(l10n.learnLevelTitle, padded: false),
                  const Gap(AppSpacing.md),
                  BlocSelector<LearnCubit, LearnState, LearningLevel>(
                    bloc: _cubit,
                    selector: (state) => state.level,
                    builder: (context, level) => LevelSelector(
                      selected: level,
                      onChanged: _cubit.levelChanged,
                    ),
                  ),
                  BlocSelector<
                    LearnCubit,
                    LearnState,
                    (LevelRecommendation?, LearningLevel)
                  >(
                    bloc: _cubit,
                    selector: (state) => (state.recommendation, state.level),
                    builder: (context, selection) => AnimatedSize(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      alignment: .topCenter,
                      child: switch (selection) {
                        (
                          final LevelRecommendation recommendation?,
                          final level,
                        ) =>
                          Padding(
                            padding: const .only(top: AppSpacing.lg),
                            child: LevelSuggestion(
                              recommendation: recommendation,
                              selected: level,
                              onUse: _cubit.useRecommendedLevel,
                            ),
                          ),
                        (null, _) => const SizedBox(width: .infinity),
                      },
                    ),
                  ),
                  const Gap(AppSpacing.xxxl),
                  TextField(
                    controller: _topicController,
                    onTapOutside: (_) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    onChanged: _cubit.topicChanged,
                    onSubmitted: (_) => _start(),
                    decoration: .new(
                      hint: Text(l10n.learnTopicHint),
                      label: Text(l10n.learnTopicLabel),
                    ),
                    minLines: 1,
                    maxLines: 4,
                    textCapitalization: .sentences,
                    textInputAction: .go,
                  ),
                  const Gap(AppSpacing.md),
                  // The topic as several lessons in order instead of one.
                  Align(
                    alignment: .centerLeft,
                    child: BlocSelector<LearnCubit, LearnState, bool>(
                      bloc: _cubit,
                      selector: (state) => state.canStart,
                      builder: (context, canStart) => TextButton.icon(
                        onPressed: canStart ? _planPath : null,
                        icon: const Icon(Icons.route_outlined),
                        label: Text(l10n.learnPlanPath),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            BlocSelector<LearnCubit, LearnState, List<LearningPath>?>(
              bloc: _cubit,
              selector: (state) => state.paths,
              builder: (context, paths) {
                if (paths == null || paths.isEmpty) {
                  return const SliverToBoxAdapter();
                }
                return SliverList.list(
                  children: [
                    const Gap(AppSpacing.xxl),
                    _SectionTitle(l10n.learnPathsTitle),
                    const Gap(AppSpacing.md),
                    SizedBox(
                      height: 148,
                      child: ListView.separated(
                        scrollDirection: .horizontal,
                        padding: const .symmetric(horizontal: AppSpacing.xl),
                        itemCount: paths.length,
                        separatorBuilder: (context, index) =>
                            const Gap(AppSpacing.md),
                        itemBuilder: (context, index) => PathCard(
                          path: paths[index],
                          onTap: () => _openPath(paths[index]),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const SliverGap(AppSpacing.xxxl),
            const SliverToBoxAdapter(child: Divider()),
            // Stays under the app bar while the lessons scroll; opaque so the
            // rows don't show through it.
            PinnedHeaderSliver(
              child: ColoredBox(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Padding(
                  padding: const .all(AppSpacing.xl),
                  child: Text(
                    l10n.learnLessonsTitle,
                    style: context.textTheme.titleLarge,
                  ),
                ),
              ),
            ),
            // Keeps the last rows above the home indicator.
            SliverSafeArea(
              top: false,
              sliver: SliverPadding(
                // Bottom space so the last row can scroll clear of the FAB.
                padding: const .only(bottom: AppSpacing.xxxxl * 2),
                sliver:
                    BlocSelector<
                      LearnCubit,
                      LearnState,
                      List<ConversationSummary>?
                    >(
                      bloc: _cubit,
                      selector: (state) => state.lessons,
                      builder: (context, lessons) {
                        if (lessons == null) {
                          return const ConversationHistorySkeleton(count: 3);
                        }
                        if (lessons.isEmpty) {
                          return SliverPadding(
                            padding: const .symmetric(
                              horizontal: AppSpacing.xl,
                            ),
                            sliver: SliverToBoxAdapter(
                              child: Text(
                                l10n.learnNoLessons,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colors.textSecondary,
                                ),
                              ),
                            ),
                          );
                        }
                        return SliverList.separated(
                          itemCount: lessons.length,
                          separatorBuilder: (context, index) => const Divider(),
                          itemBuilder: (context, index) {
                            final ConversationSummary lesson = lessons[index];
                            return ConversationDismissible(
                              id: lesson.conversation.id,
                              onDelete: () =>
                                  unawaited(_cubit.deleteLesson(lesson)),
                              child: HistoryConversationTile(
                                summary: lesson,
                                onTap: () => _openLesson(lesson.conversation),
                              ),
                            );
                          },
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
        // Floating: docked would sit on the navigation bar's edge.
        floatingActionButtonLocation: .centerFloat,
        floatingActionButton: BlocSelector<LearnCubit, LearnState, bool>(
          bloc: _cubit,
          selector: (state) => state.canStart,
          builder: (context, canStart) {
            return FloatingActionButton.extended(
              // No hero: every tab's page is in the same route (the shell's
              // indexed stack), so the default tag would be shared.
              heroTag: null,
              onPressed: canStart ? _start : null,
              icon: const Icon(Icons.school_outlined),
              label: Text(l10n.learnStart),
              backgroundColor: canStart
                  ? context.colors.interactivePrimary
                  : context.colors.interactiveDisabled,
              foregroundColor: canStart
                  ? context.colors.onInteractivePrimary
                  : context.colors.onInteractiveDisabled,
            );
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.padded = true});

  final String title;

  /// Adds the page's side padding, for sections that aren't inside it.
  final bool padded;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: padded ? AppSpacing.xl : AppSpacing.none),
      child: Text(
        title,
        style: context.textTheme.titleSmall?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
