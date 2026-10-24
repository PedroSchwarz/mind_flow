import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/app/design_system/design_system.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/profile/presentation/bloc/edit_username_cubit.dart';
import 'package:mindflow/features/profile/presentation/widgets/save_button.dart';
import 'package:mindflow/features/user/presentation/widgets/username_form.dart';
import 'package:mindflow/l10n/l10n.dart';

class EditUsernamePage extends StatefulWidget {
  const EditUsernamePage({super.key});

  static const String routeName = 'username';

  @override
  State<EditUsernamePage> createState() => _EditUsernamePageState();
}

class _EditUsernamePageState extends State<EditUsernamePage> {
  late final EditUsernameCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = locator<EditUsernameCubit>();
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

    return BlocListener<EditUsernameCubit, EditUsernameState>(
      bloc: _cubit,
      listenWhen: (previous, current) => !previous.isSaved && current.isSaved,
      // The profile and home pages follow the user, so they already show it.
      listener: (context, state) => context.pop(),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.profileUsername)),
        body: CenteredContent(
          maxWidth: AppLayout.formWidth,
          child: SafeArea(
            child: Padding(
              padding: const .all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  PageHeading(
                    title: l10n.profileUsernameTitle,
                    message: l10n.profileUsernameMessage,
                  ),
                  const Gap(AppSpacing.xxxl),
                  BlocSelector<
                    EditUsernameCubit,
                    EditUsernameState,
                    EditUsernameError?
                  >(
                    bloc: _cubit,
                    selector: (state) => state.error,
                    builder: (context, error) {
                      return UsernameForm(
                        initialValue: _cubit.state.username,
                        onChanged: _cubit.usernameChanged,
                        onSubmitted: (_) {
                          if (_cubit.state.canSave) _save();
                        },
                        autofocus: true,
                        error: switch (error) {
                          .empty => l10n.onboardingUsernameError,
                          .saveFailed => l10n.profileSaveError,
                          null => null,
                        },
                      );
                    },
                  ),
                  const Spacer(),
                  BlocSelector<
                    EditUsernameCubit,
                    EditUsernameState,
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
