import 'dart:async';

import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/home/presentation/widgets/answer_view.dart';
import 'package:ai_app/features/home/presentation/widgets/conversation_history.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_color.dart';
import 'package:ai_app/features/user/presentation/extensions/user_interest_label.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = 'home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<HomeCubit>();
    _cubit.load();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _submit() => unawaited(_cubit.submit());

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: Padding(
        padding: const .symmetric(vertical: AppSpacing.md),
        child: SingleChildScrollView(
          child: Column(
            children: [
              BlocBuilder<HomeCubit, HomeState>(
                bloc: _cubit,
                buildWhen: (previous, current) =>
                    previous.user?.interests != current.user?.interests ||
                    previous.selectedInterest != current.selectedInterest,
                builder: (context, state) {
                  if (state.userInterests.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  // Enum order, so the chips don't shuffle between launches.
                  final List<UserInterest> interests = UserInterest.values
                      .where(state.userInterests.contains)
                      .toList();

                  return SizedBox(
                    height: 48,
                    child: ListView.separated(
                      scrollDirection: .horizontal,
                      itemCount: interests.length,
                      padding: const .symmetric(horizontal: AppSpacing.md),
                      separatorBuilder: (_, _) => const Gap(AppSpacing.lg),
                      itemBuilder: (context, index) {
                        final UserInterest interest = interests[index];

                        return FilterChip(
                          label: Text(interest.label(l10n)),
                          selected: state.selectedInterest == interest,
                          onSelected: (_) => _cubit.toggleInterest(interest),
                          backgroundColor: interest.unselectedColor,
                          selectedColor: interest.selectedColor,
                        );
                      },
                    ),
                  );
                },
              ),
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    BlocSelector<HomeCubit, HomeState, bool>(
                      bloc: _cubit,
                      selector: (state) => state.selectedInterest != null,
                      builder: (context, hasFilters) {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: hasFilters
                              ? ActionChip(
                                  onPressed: _cubit.clearInterest,
                                  avatar: const Icon(Icons.close),
                                  label: Text(l10n.homeClearFilters),
                                )
                              : const SizedBox.shrink(),
                        );
                      },
                    ),
                    TextField(
                      onTapOutside: (_) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      onChanged: _cubit.questionChanged,
                      decoration: .new(
                        hint: Text(l10n.questionHint),
                        label: Text(l10n.questionLabel),
                      ),
                      minLines: 1,
                      maxLines: 10,
                      textCapitalization: .sentences,
                    ),
                    const Gap(AppSpacing.xxxl),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: _cubit,
                      buildWhen: (previous, current) =>
                          previous.status != current.status ||
                          previous.answer != current.answer ||
                          previous.failure != current.failure,
                      builder: (context, state) {
                        return AnswerView(
                          state: state,
                          placeholder: l10n.answerPlaceholder,
                        );
                      },
                    ),
                    const Gap(AppSpacing.xxxl),
                    Text(
                      l10n.homeRecentConversations,
                      style: context.textTheme.titleMedium,
                    ),
                    const Gap(AppSpacing.md),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: _cubit,
                      buildWhen: (previous, current) =>
                          previous.history != current.history ||
                          previous.selectedInterest != current.selectedInterest,
                      builder: (context, state) {
                        final List<Conversation>? history = state.history;
                        // Not read yet: the database answers within
                        // milliseconds, so a spinner would only flash.
                        if (history == null) return const SizedBox.shrink();

                        final UserInterest? interest = state.selectedInterest;
                        return ConversationHistory(
                          conversations: history,
                          emptyMessage: interest == null
                              ? l10n.homeNoConversations
                              : l10n.homeStartConversation(
                                  interest.label(l10n),
                                ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: BlocSelector<HomeCubit, HomeState, bool>(
        bloc: _cubit,
        selector: (state) => state.canSubmit,
        builder: (context, canSubmit) {
          return FloatingActionButton(
            onPressed: canSubmit ? _submit : null,
            tooltip: l10n.generateAnswerTooltip,
            child: const Icon(Icons.send),
          );
        },
      ),
    );
  }
}
