import 'dart:async';

import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:ai_app/features/onboarding/presentation/widgets/onboarding_interests_grid.dart';
import 'package:ai_app/features/onboarding/presentation/widgets/onboarding_username_form.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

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

    return Scaffold(
      appBar: AppBar(title: Text(l10n.onboardingTitle)),
      body: SafeArea(
        child: Padding(
          padding: const .all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: .spaceBetween,
            crossAxisAlignment: .stretch,
            children: [
              BlocBuilder<OnboardingCubit, OnboardingState>(
                bloc: _cubit,
                builder: (context, state) {
                  switch (state.step) {
                    case .username:
                      return OnboardingUsernameForm(
                        initialValue: state.username,
                        onChanged: _cubit.updateUsername,
                        error: _buildError(error: state.error, l10n: l10n),
                      );
                    case .interests:
                      return Expanded(
                        child: OnboardingInterestsGrid(
                          interests: state.interests,
                          onSelected: _cubit.toggleInterest,
                          onSelectAll: _cubit.selectAllInterests,
                          error: _buildError(error: state.error, l10n: l10n),
                        ),
                      );
                  }
                },
              ),
              const Gap(AppSpacing.xl),
              BlocSelector<OnboardingCubit, OnboardingState, OnboardingStep>(
                bloc: _cubit,
                selector: (state) => state.step,
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      TextButton(
                        onPressed: state == .username
                            ? null
                            : _cubit.handleBack,
                        child: Text(l10n.onboardingBack),
                      ),
                      ElevatedButton(
                        onPressed: _cubit.handleNext,
                        child: Text(l10n.onboardingNext),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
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
    };
  }
}
