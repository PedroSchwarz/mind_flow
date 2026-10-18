import 'dart:async';

import 'package:ai_app/app/design_system/app_spacing.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/home/presentation/widgets/answer_view.dart';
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
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _cubit = locator<HomeCubit>();
    _controller = .new();
  }

  @override
  void dispose() {
    _controller.dispose();
    // ignore: discarded_futures
    _cubit.close();
    super.dispose();
  }

  void _submit() => unawaited(_cubit.submit(_controller.text));

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: Padding(
        padding: const .all(AppSpacing.md),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                onTapOutside: (_) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                controller: _controller,
                decoration: .new(
                  hint: Text(l10n.questionHint),
                  label: Text(l10n.questionLabel),
                ),
                minLines: 1,
                maxLines: 10,
                textCapitalization: .sentences,
              ),
              const Gap(24),
              BlocBuilder<HomeCubit, HomeState>(
                bloc: _cubit,
                builder: (context, state) {
                  return AnswerView(
                    state: state,
                    placeholder: l10n.answerPlaceholder,
                  );
                },
              ),
              const Gap(24),
            ],
          ),
        ),
      ),
      floatingActionButton: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _controller,
        builder: (context, value, _) {
          return BlocSelector<HomeCubit, HomeState, bool>(
            bloc: _cubit,
            selector: (state) => state is HomeStateLoading,
            builder: (context, isLoading) {
              final bool canSubmit = !isLoading && value.text.trim().isNotEmpty;

              return FloatingActionButton(
                onPressed: canSubmit ? _submit : null,
                tooltip: l10n.generateAnswerTooltip,
                child: const Icon(Icons.send),
              );
            },
          );
        },
      ),
    );
  }
}
