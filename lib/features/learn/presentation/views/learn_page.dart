import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/lesson_photo.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/views/conversation_thread_page.dart';
import 'package:mindflow/features/conversation/presentation/widgets/conversation_dismissible.dart';
import 'package:mindflow/features/history/presentation/widgets/history_conversation_list.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/home/presentation/widgets/interest_filter_bar.dart';
import 'package:mindflow/features/learn/presentation/bloc/learn_cubit.dart';
import 'package:mindflow/features/learn/presentation/widgets/language_path_card.dart';
import 'package:mindflow/features/learn/presentation/widgets/level_selector.dart';
import 'package:mindflow/features/learn/presentation/widgets/level_suggestion.dart';
import 'package:mindflow/features/learn/presentation/widgets/photo_source_sheet.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/presentation/views/path_page.dart';
import 'package:mindflow/features/paths/presentation/widgets/path_card.dart';
import 'package:mindflow/features/paths/presentation/widgets/practice_language_picker.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Guided lessons, built top to bottom: what to learn, its topic and the
/// level, then one lesson or a learning path of several. Quick questions
/// stay on Home.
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
  final ImagePicker _picker = ImagePicker();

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

  /// Plans a path to speak the language picked, with speaking practice on
  /// from the start.
  Future<void> _practiceLanguage() async {
    final AppLocalizations l10n = context.l10n;
    FocusManager.instance.primaryFocus?.unfocus();
    final PracticeLanguageChoice? choice = await showPracticeLanguagePicker(
      context,
      selected: null,
      canTurnOff: false,
      title: l10n.learnLanguageTitle,
      message: l10n.learnLanguagePickerMessage,
    );
    final PracticeLanguage? language = choice?.language;
    if (language == null || !mounted) return;
    unawaited(
      context.pushNamed<void>(
        PathPage.createRouteName,
        extra: (
          goal: l10n.learnLanguageGoal(language.nativeName),
          // A language isn't one of the topics.
          interest: null,
          level: _cubit.state.level,
          practiceLanguage: language,
        ),
      ),
    );
  }

  /// A lesson on a photo taken or picked. What's typed, if anything, says
  /// what to learn about it; otherwise the photo's subject is the topic.
  Future<void> _lessonFromPhoto() async {
    FocusManager.instance.primaryFocus?.unfocus();
    // Desktops have no camera to offer: straight to the files.
    final ImageSource? source = _picker.supportsImageSource(ImageSource.camera)
        ? await showPhotoSourceSheet(context)
        : ImageSource.gallery;
    if (source == null || !mounted) return;
    final LessonPhoto? photo;
    try {
      photo = await _pickPhoto(source);
    } on Exception catch (e, st) {
      // Camera access refused, or a file that couldn't be read.
      log("Couldn't open the photo", error: e, stackTrace: st, name: 'Learn');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.learnPhotoError)));
      return;
    }
    if (photo == null || !mounted) return;
    unawaited(
      context.pushNamed<void>(
        ConversationThreadPage.lessonRouteName,
        extra: _cubit.state.lesson.copyWith(photo: photo),
      ),
    );
    _cubit.lessonStarted();
  }

  /// `null` when the learner backs out.
  Future<LessonPhoto?> _pickPhoto(ImageSource source) async {
    final String language = Localizations.localeOf(context).toLanguageTag();
    // Plenty to read a page from, and a fraction of a camera photo's size.
    final XFile? file = await _picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
    );
    if (file == null) return null;
    final String path = file.path.toLowerCase();
    return LessonPhoto(
      bytes: await file.readAsBytes(),
      mimeType:
          file.mimeType ??
          switch (path) {
            _ when path.endsWith('.png') => 'image/png',
            _ when path.endsWith('.webp') => 'image/webp',
            _ when path.endsWith('.heic') => 'image/heic',
            _ => 'image/jpeg',
          },
      describeIn: language,
    );
  }

  /// Back to no interest in particular.
  void _clearInterest() {
    if (_cubit.state.interest case final UserInterest interest) {
      _cubit.toggleInterest(interest);
    }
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

  /// What to learn, its topic and level, and the buttons that start it.
  List<Widget> _formSlivers(AppLocalizations l10n) => [
    SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.none,
      ),
      sliver: SliverToBoxAdapter(
        child: AppTextField(
          controller: _topicController,
          label: l10n.learnTopicLabel,
          hint: l10n.learnTopicHint,
          onChanged: _cubit.topicChanged,
          onSubmitted: (_) => _start(),
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.go,
        ),
      ),
    ),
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
            const Gap(AppSpacing.xxl),
            _FieldLabel(l10n.learnInterestTitle),
            const Gap(AppSpacing.sm),
            // Catalog order, so the chips don't shuffle between launches.
            InterestFilterBar(
              interests: TopicScope.of(context).ordered(state.userInterests),
              selected: state.interest,
              onSelected: _cubit.toggleInterest,
              noneLabel: l10n.interestGeneral,
              onClear: _clearInterest,
            ),
          ],
        );
      },
    ),
    SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      sliver: SliverList.list(
        children: [
          const Gap(AppSpacing.xxl),
          _FieldLabel(l10n.learnLevelTitle, padded: false),
          const Gap(AppSpacing.md),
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
              alignment: Alignment.topCenter,
              child: switch (selection) {
                (final LevelRecommendation recommendation?, final level) =>
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: LevelSuggestion(
                      recommendation: recommendation,
                      selected: level,
                      onUse: _cubit.useRecommendedLevel,
                    ),
                  ),
                (null, _) => const SizedBox(width: double.infinity),
              },
            ),
          ),
          BlocSelector<LearnCubit, LearnState, LearningLevel>(
            bloc: _cubit,
            selector: (state) => state.level,
            builder: (context, level) =>
                LevelSelector(selected: level, onChanged: _cubit.levelChanged),
          ),
          const Gap(AppSpacing.xxxl),
          BlocSelector<LearnCubit, LearnState, bool>(
            bloc: _cubit,
            selector: (state) => state.canStart,
            builder: (context, canStart) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppButton(
                  onPressed: canStart ? _start : null,
                  icon: AppIcons.school,
                  label: l10n.learnStart,
                  expand: true,
                ),
                const Gap(AppSpacing.md),
                // The topic as several lessons in order instead of
                // one.
                AppButton.tonal(
                  onPressed: canStart ? _planPath : null,
                  icon: AppIcons.route,
                  label: l10n.learnPlanPath,
                  expand: true,
                ),
                const Gap(AppSpacing.md),
                // Needs no topic: the photo can be it.
                AppButton.outlined(
                  onPressed: () => unawaited(_lessonFromPhoto()),
                  icon: AppIcons.photoCamera,
                  label: l10n.learnFromPhoto,
                  expand: true,
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 150),
                  child: canStart
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.md),
                          child: Text(
                            l10n.learnStartHint,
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
          const Gap(AppSpacing.xxl),
          // Speaking practice is otherwise only found by typing a goal
          // like "speak German".
          LanguagePathCard(onTap: () => unawaited(_practiceLanguage())),
        ],
      ),
    ),
  ];

  /// Paths planned so far.
  Widget _paths(
    AppLocalizations l10n, {
    required bool isWide,
  }) => BlocSelector<LearnCubit, LearnState, List<LearningPath>?>(
    bloc: _cubit,
    selector: (state) => state.paths,
    builder: (context, paths) {
      if (paths == null || paths.isEmpty) {
        return const SliverToBoxAdapter();
      }
      final Widget header = SectionHeader(
        title: l10n.learnPathsTitle,
        count: '${paths.length}',
      );
      // Beside the form there's room for them all: a grid instead
      // of a row to scroll sideways.
      if (isWide) {
        return SliverMainAxisGroup(
          slivers: [
            SliverToBoxAdapter(child: header),
            const SliverGap(AppSpacing.md),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 320,
                  mainAxisExtent: 156,
                  mainAxisSpacing: AppSpacing.lg,
                  crossAxisSpacing: AppSpacing.lg,
                ),
                itemCount: paths.length,
                itemBuilder: (context, index) => PathCard(
                  path: paths[index],
                  onTap: () => _openPath(paths[index]),
                ),
              ),
            ),
            const SliverGap(AppSpacing.xxxl),
          ],
        );
      }
      return SliverList.list(
        children: [
          const Gap(AppSpacing.xxxl),
          header,
          const Gap(AppSpacing.sm),
          SizedBox(
            height: 156,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              itemCount: paths.length,
              separatorBuilder: (context, index) => const Gap(AppSpacing.lg),
              itemBuilder: (context, index) => PathCard(
                path: paths[index],
                onTap: () => _openPath(paths[index]),
              ),
            ),
          ),
        ],
      );
    },
  );

  /// Single lessons, newest first, under a header pinned while they scroll.
  List<Widget> _lessonSlivers(AppLocalizations l10n) => [
    // Stays under the app bar while the lessons scroll; opaque so the
    // rows don't show through it.
    PinnedHeaderSliver(
      child: ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: BlocSelector<LearnCubit, LearnState, int?>(
            bloc: _cubit,
            selector: (state) => state.lessons?.length,
            builder: (context, count) => SectionHeader(
              title: l10n.learnLessonsTitle,
              count: count == null || count == 0 ? null : '$count',
            ),
          ),
        ),
      ),
    ),
    const SliverGap(AppSpacing.sm),
    BlocSelector<LearnCubit, LearnState, List<ConversationSummary>?>(
      bloc: _cubit,
      selector: (state) => state.lessons,
      builder: (context, lessons) {
        if (lessons == null) {
          return const ConversationHistorySkeleton(count: 3);
        }
        if (lessons.isEmpty) {
          return SliverToBoxAdapter(
            child: EmptyState(
              icon: AppIcons.school,
              title: l10n.learnNoLessons,
              compact: true,
            ),
          );
        }
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
          sliver: SliverList.separated(
            itemCount: lessons.length,
            separatorBuilder: (context, index) => const Gap(AppSpacing.md),
            itemBuilder: (context, index) {
              final ConversationSummary lesson = lessons[index];
              return ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppSpacing.xl),
                ),
                child: ConversationDismissible(
                  id: lesson.conversation.id,
                  onDelete: () => _cubit.deleteLesson(lesson),
                  onUndo: () => _cubit.undoDeleteLesson(lesson),
                  isLesson: true,
                  child: HistoryConversationTile(
                    summary: lesson,
                    onTap: () => _openLesson(lesson.conversation),
                  ),
                ),
              );
            },
          ),
        );
      },
    ),
  ];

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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWide = constraints.maxWidth >= AppLayout.twoColumns;
          // The title lines up with the content's edge.
          final double inset = AppLayout.inset(
            constraints.maxWidth,
            isWide ? AppLayout.wideWidth : AppLayout.contentWidth,
          );
          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 64,
              titleSpacing: AppSpacing.xl + inset,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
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
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                // Wide: the form on the left, what it made on the right.
                if (isWide)
                  SliverContentWidth(
                    maxWidth: AppLayout.wideWidth,
                    slivers: [
                      SliverCrossAxisGroup(
                        slivers: [
                          SliverCrossAxisExpanded(
                            flex: 4,
                            sliver: SliverMainAxisGroup(
                              slivers: _formSlivers(l10n),
                            ),
                          ),
                          SliverCrossAxisExpanded(
                            flex: 5,
                            sliver: SliverMainAxisGroup(
                              slivers: [
                                const SliverGap(AppSpacing.md),
                                _paths(l10n, isWide: true),
                                ..._lessonSlivers(l10n),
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
                      ..._formSlivers(l10n),
                      _paths(l10n, isWide: false),
                      const SliverGap(AppSpacing.xxxl),
                      ..._lessonSlivers(l10n),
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

/// Names a part of the lesson form.
class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.title, {this.padded = true});

  final String title;

  /// Adds the page's side padding, for sections that aren't inside it.
  final bool padded;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: padded ? AppSpacing.xl : AppSpacing.none,
      ),
      child: Text(
        title,
        style: context.textTheme.labelLarge?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
