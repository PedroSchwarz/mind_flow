import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/auth/presentation/widgets/sign_in_buttons.dart';
import 'package:mindflow/features/backup/data/exceptions/backup_exception.dart';
import 'package:mindflow/features/backup/presentation/widgets/backup_progress.dart';
import 'package:mindflow/features/home/presentation/views/home_page.dart';
import 'package:mindflow/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:mindflow/features/user/presentation/widgets/interests_grid.dart';
import 'package:mindflow/features/user/presentation/widgets/username_form.dart';
import 'package:mindflow/gen/assets.gen.dart';
import 'package:mindflow/l10n/l10n.dart';

/// Short steps: the learner's name, their interests, then, where accounts
/// are offered, signing in or skipping it. Where accounts are offered, a
/// welcome comes first, where signing in brings a backup back instead. A progress bar shows where they
/// are, and back (the button or the system gesture) returns to the previous
/// step instead of leaving.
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
      child:
          BlocSelector<
            OnboardingCubit,
            OnboardingState,
            ({OnboardingStep step, bool isRestoring})
          >(
            bloc: _cubit,
            selector: (state) =>
                (step: state.step, isRestoring: state.isRestoring),
            builder: (context, view) {
              final OnboardingStep step = view.step;
              final OnboardingState state = _cubit.state;
              return PopScope(
                // After the first step, back goes to the one before. Never while
                // restoring: it would close the page mid-download.
                canPop: step == state.firstStep && !view.isRestoring,
                onPopInvokedWithResult: (didPop, _) {
                  if (!didPop && !view.isRestoring) _cubit.handleBack();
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
                            // The welcome isn't a numbered step.
                            if (step != OnboardingStep.welcome) ...[
                              const Gap(AppSpacing.md),
                              _StepBar(
                                current: state.steps.indexOf(step) + 1,
                                total: state.steps.length,
                                onBack: step == state.firstStep
                                    ? null
                                    : _cubit.handleBack,
                              ),
                              const Gap(AppSpacing.xxl),
                            ],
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
                                  OnboardingStep.welcome => _buildWelcomeStep(
                                    l10n,
                                  ),
                                  OnboardingStep.username => _buildUsernameStep(
                                    l10n,
                                  ),
                                  OnboardingStep.interests =>
                                    _buildInterestsStep(l10n),
                                  OnboardingStep.account => _buildAccountStep(
                                    l10n,
                                  ),
                                },
                              ),
                            ),
                            // The welcome has its own buttons.
                            if (step != OnboardingStep.welcome) ...[
                              const Gap(AppSpacing.xl),
                              // Enabled once the step is complete, so there's no
                              // tapping into an error; the keyboard's done key still
                              // explains what's missing.
                              BlocSelector<
                                OnboardingCubit,
                                OnboardingState,
                                ({bool isSaving, bool isBusy, bool canContinue})
                              >(
                                bloc: _cubit,
                                selector: (state) => (
                                  isSaving: state.isSaving,
                                  isBusy: state.isBusy,
                                  canContinue: state.canContinue,
                                ),
                                builder: (context, button) => switch (step) {
                                  // Signing in is the way forward here; this one
                                  // finishes without it.
                                  OnboardingStep.account => AppButton.text(
                                    onPressed: button.isBusy && !button.isSaving
                                        ? null
                                        : _next,
                                    isLoading: button.isSaving,
                                    label: l10n.onboardingSkip,
                                    expand: true,
                                  ),
                                  _ => AppButton(
                                    onPressed:
                                        button.canContinue || button.isSaving
                                        ? _next
                                        : null,
                                    isLoading: button.isSaving,
                                    // The last step finishes; one before the account
                                    // step only moves on.
                                    icon: _isLast(step)
                                        ? AppIcons.check
                                        : AppIcons.arrowForward,
                                    label: _isLast(step)
                                        ? l10n.onboardingTitle
                                        : l10n.onboardingContinue,
                                    expand: true,
                                  ),
                                },
                              ),
                              const Gap(AppSpacing.xl),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }

  bool _isLast(OnboardingStep step) => step == _cubit.state.steps.last;

  Widget _buildWelcomeStep(AppLocalizations l10n) {
    return Column(
      key: const ValueKey(OnboardingStep.welcome),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(AppSpacing.xxxl),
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
              ],
            ),
          ),
        ),
        const Gap(AppSpacing.xl),
        BlocBuilder<OnboardingCubit, OnboardingState>(
          bloc: _cubit,
          buildWhen: (previous, current) =>
              previous.account != current.account ||
              previous.signingInWith != current.signingInWith ||
              previous.isRestoring != current.isRestoring ||
              previous.restoreStep != current.restoreStep ||
              previous.restoreProgress != current.restoreProgress ||
              previous.error != current.error,
          builder: (context, state) => _WelcomeActions(
            state: state,
            error: _buildError(
              error: state.error,
              failure: state.signInFailure,
              restoreFailure: state.restoreFailure,
              l10n: l10n,
            ),
            onStart: _next,
            onSignIn: (method) => unawaited(_cubit.signIn(method)),
            onRestore: () => unawaited(_cubit.restore()),
          ),
        ),
        const Gap(AppSpacing.xl),
      ],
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
          // The welcome already said hello.
          if (_cubit.state.hasWelcome)
            PageHeading(
              title: l10n.onboardingNameTitle,
              message: _cubit.state.hasNoBackup
                  ? l10n.onboardingNoBackup
                  : l10n.onboardingNameMessage,
            )
          else ...[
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
          ],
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

  Widget _buildAccountStep(AppLocalizations l10n) {
    return SingleChildScrollView(
      key: const ValueKey(OnboardingStep.account),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PageHeading(
            title: l10n.onboardingAccountTitle,
            message: l10n.onboardingAccountMessage,
          ),
          const Gap(AppSpacing.xxxl),
          BlocBuilder<OnboardingCubit, OnboardingState>(
            bloc: _cubit,
            buildWhen: (previous, current) =>
                previous.signingInWith != current.signingInWith ||
                previous.isSaving != current.isSaving ||
                previous.error != current.error,
            builder: (context, state) {
              final String? error = _buildError(
                error: state.error,
                failure: state.signInFailure,
                l10n: l10n,
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SignInButtons(
                    methods: state.signInMethods,
                    signingInWith: state.signingInWith,
                    isEnabled: !state.isSaving,
                    onSignIn: (method) => unawaited(_cubit.signIn(method)),
                  ),
                  if (error != null) ...[
                    const Gap(AppSpacing.lg),
                    Text(
                      error,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colors.statusError,
                      ),
                    ),
                  ],
                  const Gap(AppSpacing.xl),
                  Text(
                    l10n.onboardingAccountLater,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  String? _buildError({
    required OnboardingFormError? error,
    required AppLocalizations l10n,
    SignInFailure? failure,
    BackupFailure? restoreFailure,
  }) {
    return switch (error) {
      null => null,
      .username => l10n.onboardingUsernameError,
      .interests => l10n.onboardingInterestsError,
      .saveFailed => l10n.onboardingSaveError,
      .signInFailed => switch (failure) {
        .network => l10n.signInFailedNetwork,
        .unavailable => l10n.signInUnavailable,
        .wrongAccount || .unknown || null => l10n.signInFailed,
      },
      .restoreFailed => switch (restoreFailure) {
        .network => l10n.backupFailedNetwork,
        .noBackup => l10n.backupNoBackup,
        .newerVersion => l10n.backupNewerVersion,
        .unreadable => l10n.backupUnreadable,
        .unavailable => l10n.backupUnavailable,
        .unknown || null => l10n.backupRestoreFailed,
      },
    };
  }
}

/// What the welcome offers: starting fresh, or signing in to bring a backup
/// back, and the restore's progress once it runs.
class _WelcomeActions extends StatelessWidget {
  const _WelcomeActions({
    required this.state,
    required this.error,
    required this.onStart,
    required this.onSignIn,
    required this.onRestore,
  });

  final OnboardingState state;
  final String? error;
  final VoidCallback onStart;
  final ValueChanged<SignInMethod> onSignIn;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AuthAccount? account = state.account;
    final String? error = this.error;

    if (state.isRestoring) {
      return BackupProgress(
        // Until the first report, it's looking the backup up.
        step: state.restoreStep ?? .downloading,
        progress: state.restoreProgress,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton(
          onPressed: state.isBusy ? null : onStart,
          icon: AppIcons.arrowForward,
          label: l10n.onboardingStart,
          expand: true,
        ),
        const Gap(AppSpacing.xxl),
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Text(
                l10n.onboardingHaveAccount,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const Gap(AppSpacing.xl),
        if (account == null)
          SignInButtons(
            methods: state.signInMethods,
            signingInWith: state.signingInWith,
            isEnabled: !state.isBusy,
            onSignIn: onSignIn,
          )
        else ...[
          // Signed in already, from before or after a failed restore.
          Text(
            l10n.onboardingSignedInAs(account.name ?? account.email ?? ''),
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const Gap(AppSpacing.md),
          AppButton.outlined(
            onPressed: state.isBusy ? null : onRestore,
            icon: AppIcons.cloudDownload,
            label: l10n.onboardingRestore,
            expand: true,
          ),
        ],
        if (error != null) ...[
          const Gap(AppSpacing.lg),
          Text(
            error,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.statusError,
            ),
          ),
        ],
      ],
    );
  }
}

/// Back, a segmented progress bar and "Step x of y".
class _StepBar extends StatelessWidget {
  const _StepBar({
    required this.current,
    required this.total,
    required this.onBack,
  });

  /// From 1.
  final int current;
  final int total;

  /// `null` on the first step: there's nowhere to go back to.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final AppColorScheme colors = context.colors;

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
