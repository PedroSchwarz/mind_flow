import 'dart:async';

import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/home/presentation/views/home_page.dart';
import 'package:ai_app/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:ai_app/features/onboarding/presentation/widgets/onboarding_interests_grid.dart';
import 'package:ai_app/features/onboarding/presentation/widgets/onboarding_username_form.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String routeName = 'onboarding';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final OnboardingCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<OnboardingCubit>();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<OnboardingCubit, OnboardingState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          !previous.isCompleted && current.isCompleted,
      listener: (context, state) => context.goNamed(HomePage.routeName),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.onboardingTitle)),
        body: SafeArea(
          child: Padding(
            padding: const .all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                Expanded(
                  child:
                      BlocSelector<
                        OnboardingCubit,
                        OnboardingState,
                        OnboardingStep
                      >(
                        bloc: _cubit,
                        selector: (state) => state.step,
                        builder: (context, step) {
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: switch (step) {
                              .username => _buildUsernameStep(l10n),
                              .interests => _buildInterestsStep(l10n),
                            },
                          );
                        },
                      ),
                ),
                const Gap(AppSpacing.xl),
                BlocSelector<
                  OnboardingCubit,
                  OnboardingState,
                  ({OnboardingStep step, bool isSaving})
                >(
                  bloc: _cubit,
                  selector: (state) =>
                      (step: state.step, isSaving: state.isSaving),
                  builder: (context, buttons) {
                    return Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        TextButton(
                          onPressed:
                              buttons.step == .username || buttons.isSaving
                              ? null
                              : _cubit.handleBack,
                          child: Text(l10n.onboardingBack),
                        ),
                        ElevatedButton(
                          onPressed: buttons.isSaving ? null : _next,
                          child: buttons.isSaving
                              ? CircularProgressIndicator(
                                  color: context.colors.onInteractivePrimary,
                                )
                              : Text(l10n.onboardingNext),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _next() => unawaited(_cubit.handleNext());

  // Each step listens only to the fields it shows, so typing doesn't rebuild
  // the grid and toggling interests doesn't rebuild the form.
  Widget _buildUsernameStep(AppLocalizations l10n) {
    return BlocSelector<OnboardingCubit, OnboardingState, OnboardingFormError?>(
      key: const ValueKey(OnboardingStep.username),
      bloc: _cubit,
      selector: (state) => state.error,
      builder: (context, error) {
        return OnboardingUsernameForm(
          initialValue: _cubit.state.username,
          onChanged: _cubit.updateUsername,
          error: _buildError(error: error, l10n: l10n),
        );
      },
    );
  }

  Widget _buildInterestsStep(AppLocalizations l10n) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      key: const ValueKey(OnboardingStep.interests),
      bloc: _cubit,
      buildWhen: (previous, current) =>
          previous.interests != current.interests ||
          previous.error != current.error,
      builder: (context, state) {
        return OnboardingInterestsGrid(
          interests: state.interests,
          canSelectAll: state.canSelectAll,
          onSelected: _cubit.toggleInterest,
          onSelectAll: _cubit.selectAllInterests,
          error: _buildError(error: state.error, l10n: l10n),
        );
      },
    );
  }

  String? _buildError({
    required OnboardingFormError? error,
    required AppLocalizations l10n,
  }) {
    return switch (error) {
      null => null,
      .username => l10n.onboardingUsernameError,
      .interests => l10n.onboardingInterestsError,
      .saveFailed => l10n.onboardingSaveError,
    };
  }
}
