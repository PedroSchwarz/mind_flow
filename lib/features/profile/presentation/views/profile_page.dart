import 'dart:async';

import 'package:ai_app/app/design_system/design_system.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:ai_app/features/user/presentation/widgets/interests_grid.dart';
import 'package:ai_app/features/user/presentation/widgets/username_form.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  static const String routeName = 'profile';

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final ProfileCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<ProfileCubit>();
  }

  @override
  void dispose() {
    unawaited(_cubit.close());
    super.dispose();
  }

  void _save() => unawaited(_cubit.save());

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<ProfileCubit, ProfileState>(
      bloc: _cubit,
      listenWhen: (previous, current) => !previous.isSaved && current.isSaved,
      // Home listens to the user, so it already shows the new profile.
      listener: (context, state) => context.pop(),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileTitle)),
        body: SafeArea(
          child: Padding(
            padding: const .all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                BlocSelector<ProfileCubit, ProfileState, ProfileFormError?>(
                  bloc: _cubit,
                  selector: (state) => state.error,
                  builder: (context, error) {
                    return UsernameForm(
                      initialValue: _cubit.state.username,
                      onChanged: _cubit.updateUsername,
                      error: error == .username
                          ? l10n.onboardingUsernameError
                          : null,
                    );
                  },
                ),
                const Gap(AppSpacing.xxl),
                Expanded(
                  child: BlocBuilder<ProfileCubit, ProfileState>(
                    bloc: _cubit,
                    buildWhen: (previous, current) =>
                        previous.interests != current.interests ||
                        previous.error != current.error,
                    builder: (context, state) {
                      return InterestsGrid(
                        interests: state.interests,
                        canSelectAll: state.canSelectAll,
                        onSelected: _cubit.toggleInterest,
                        onSelectAll: _cubit.selectAllInterests,
                        error: switch (state.error) {
                          .interests => l10n.onboardingInterestsError,
                          .saveFailed => l10n.profileSaveError,
                          .username || null => null,
                        },
                      );
                    },
                  ),
                ),
                const Gap(AppSpacing.xl),
                BlocSelector<
                  ProfileCubit,
                  ProfileState,
                  ({bool canSave, bool isSaving})
                >(
                  bloc: _cubit,
                  selector: (state) =>
                      (canSave: state.canSave, isSaving: state.isSaving),
                  builder: (context, button) {
                    return ElevatedButton(
                      onPressed: button.canSave ? _save : null,
                      child: button.isSaving
                          ? CircularProgressIndicator(
                              color: context.colors.onInteractivePrimary,
                            )
                          : Text(l10n.profileSave),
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
}
