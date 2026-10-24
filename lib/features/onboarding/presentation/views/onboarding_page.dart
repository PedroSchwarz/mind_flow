import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/user/presentation/widgets/interests_grid.dart';
import 'package:mindflow/features/user/presentation/widgets/username_form.dart';
import 'package:mindflow/gen/assets.gen.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Two short steps: the learner's name, then their interests. A progress
/// bar shows where they are, and back (the button or the system gesture)
/// returns to the previous step instead of leaving.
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

  void _next() {
    FocusManager.instance.primaryFocus?.unfocus();
    unawaited(_cubit.handleNext());
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<OnboardingCubit, OnboardingState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          !previous.isCompleted && current.isCompleted,
      listener: (context, state) => context.goNamed(HomePage.routeName),
      child: BlocSelector<OnboardingCubit, OnboardingState, OnboardingStep>(
        bloc: _cubit,
        selector: (state) => state.step,
        builder: (context, step) => PopScope(
          // On the second step, back goes to the first one.
          canPop: step == OnboardingStep.username,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !_cubit.state.isSaving) _cubit.handleBack();
          },
          child: Scaffold(
            body: CenteredContent(
              maxWidth: AppLayout.formWidth,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Gap(AppSpacing.md),
                      _StepBar(
                        step: step,
                        onBack: step == OnboardingStep.username
                            ? null
                            : _cubit.handleBack,
                      ),
                      const Gap(AppSpacing.xxl),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          switchInCurve: Curves.easeOut,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween(
                                    begin: const Offset(0.04, 0),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                          child: switch (step) {
                            OnboardingStep.username => _buildUsernameStep(l10n),
                            OnboardingStep.interests => _buildInterestsStep(
                              l10n,
                            ),
                          },
                        ),
                      ),
                      const Gap(AppSpacing.xl),
                      // Enabled once the step is complete, so there's no
                      // tapping into an error; the keyboard's done key still
                      // explains what's missing.
                      BlocSelector<
                        OnboardingCubit,
                        OnboardingState,
                        ({bool isSaving, bool canContinue})
                      >(
                        bloc: _cubit,
                        selector: (state) => (
                          isSaving: state.isSaving,
                          canContinue: state.canContinue,
                        ),
                        builder: (context, button) => AppButton(
                          onPressed: button.canContinue || button.isSaving
                              ? _next
                              : null,
                          isLoading: button.isSaving,
                          icon: step == OnboardingStep.username
                              ? AppIcons.arrowForward
                              : AppIcons.check,
                          label: step == OnboardingStep.username
                              ? l10n.onboardingContinue
                              : l10n.onboardingTitle,
                          expand: true,
                        ),
                      ),
                      const Gap(AppSpacing.xl),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Each step listens only to the fields it shows, so typing doesn't rebuild
  // the grid and toggling interests doesn't rebuild the form.
  Widget _buildUsernameStep(AppLocalizations l10n) {
    return SingleChildScrollView(
      key: const ValueKey(OnboardingStep.username),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            Assets.appicon.appicon.path,
            width: 72,
            height: 72,
            // The title below names the app.
            excludeFromSemantics: true,
          ),
          const Gap(AppSpacing.xxl),
          PageHeading(
            title: l10n.onboardingWelcomeTitle,
            message: l10n.onboardingWelcomeMessage,
          ),
          const Gap(AppSpacing.xxxl),
          BlocSelector<OnboardingCubit, OnboardingState, OnboardingFormError?>(
            bloc: _cubit,
            selector: (state) => state.error,
            builder: (context, error) {
              return UsernameForm(
                initialValue: _cubit.state.username,
                onChanged: _cubit.updateUsername,
                onSubmitted: (_) => _next(),
                // The first thing to do here: the keyboard opens with it.
                autofocus: true,
                error: _buildError(error: error, l10n: l10n),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildInterestsStep(AppLocalizations l10n) {
    return Column(
      key: const ValueKey(OnboardingStep.interests),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PageHeading(
          title: l10n.onboardingInterestsTitle,
          message: l10n.onboardingInterestsMessage,
        ),
        const Gap(AppSpacing.xl),
        Expanded(
          child: BlocBuilder<OnboardingCubit, OnboardingState>(
            bloc: _cubit,
            buildWhen: (previous, current) =>
                previous.interests != current.interests ||
                previous.error != current.error,
            builder: (context, state) {
              return InterestsGrid(
                interests: state.interests,
                onSelected: _cubit.toggleInterest,
                onSelectAll: _cubit.selectAllInterests,
                onDeleted: _cubit.forgetInterest,
                error: _buildError(error: state.error, l10n: l10n),
                hint: state.hasInterests ? null : l10n.onboardingInterestsHint,
              );
            },
          ),
        ),
      ],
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

/// Back, a segmented progress bar and "Step x of y".
class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.onBack});

  final OnboardingStep step;

  /// `null` on the first step: there's nowhere to go back to.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;
    const total = 2;
    final int current = step.index + 1;

    return Row(
      children: [
        SizedBox.square(
          dimension: 48,
          child: onBack == null
              ? null
              : IconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: onBack,
                  icon: const Icon(AppIcons.arrowBack),
                ),
        ),
        const Gap(AppSpacing.md),
        Expanded(
          child: Semantics(
            label: l10n.onboardingStepOf(current, total),
            excludeSemantics: true,
            child: Row(
              children: [
                for (int i = 1; i <= total; i++) ...[
                  if (i > 1) const Gap(AppSpacing.sm),
                  Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                      height: AppSpacing.sm,
                      decoration: BoxDecoration(
                        color: i <= current
                            ? colors.interactivePrimary
                            : colors.backgroundMuted,
                        borderRadius: const BorderRadius.all(
                          Radius.circular(AppSpacing.xs),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const Gap(AppSpacing.lg),
        Text(
          l10n.onboardingStepOf(current, total),
          style: context.textTheme.labelMedium?.copyWith(
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
