import 'dart:async';

import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/home/presentation/widgets/answer_view.dart';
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
                    previous.selectedInterests != current.selectedInterests,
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
                          selected: state.selectedInterests.contains(interest),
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
                      selector: (state) => state.selectedInterests.isNotEmpty,
                      builder: (context, hasFilters) {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: hasFilters
                              ? ActionChip(
                                  onPressed: _cubit.clearInterests,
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
