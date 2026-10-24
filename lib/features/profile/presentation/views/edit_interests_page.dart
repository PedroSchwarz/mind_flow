import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_interests_cubit.dart';
import 'package:mindflow/features/profile/presentation/widgets/save_button.dart';
import 'package:mindflow/features/user/presentation/widgets/interests_grid.dart';
import 'package:mindflow/l10n/l10n.dart';

class EditInterestsPage extends StatefulWidget {
  const EditInterestsPage({super.key});

  static const String routeName = 'interests';

  @override
  State<EditInterestsPage> createState() => _EditInterestsPageState();
}

class _EditInterestsPageState extends State<EditInterestsPage> {
  late final EditInterestsCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<EditInterestsCubit>();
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

    return BlocListener<EditInterestsCubit, EditInterestsState>(
      bloc: _cubit,
      listenWhen: (previous, current) => !previous.isSaved && current.isSaved,
      // The profile and home pages follow the user, so they already show it.
      listener: (context, state) => context.pop(),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileInterests)),
        body: CenteredContent(
          maxWidth: AppLayout.formWidth,
          child: SafeArea(
            child: Padding(
              padding: const .all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  PageHeading(
                    title: l10n.onboardingInterestsTitle,
                    message: l10n.onboardingInterestsMessage,
                  ),
                  const Gap(AppSpacing.xl),
                  Expanded(
                    child: BlocBuilder<EditInterestsCubit, EditInterestsState>(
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
                          error: switch (state.error) {
                            .empty => l10n.onboardingInterestsError,
                            .saveFailed => l10n.profileSaveError,
                            null => null,
                          },
                        );
                      },
                    ),
                  ),
                  const Gap(AppSpacing.xl),
                  BlocSelector<
                    EditInterestsCubit,
                    EditInterestsState,
                    ({bool canSave, bool isSaving})
                  >(
                    bloc: _cubit,
                    selector: (state) =>
                        (canSave: state.canSave, isSaving: state.isSaving),
                    builder: (context, button) => SaveButton(
                      onPressed: button.canSave ? _save : null,
                      isSaving: button.isSaving,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
