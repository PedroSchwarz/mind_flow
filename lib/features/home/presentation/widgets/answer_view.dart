import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class AnswerView extends StatelessWidget {
  const AnswerView({required this.state, required this.placeholder, super.key});

  final HomeState state;
  final String placeholder;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      HomeStateInitial() => Text(
        placeholder,
        style: context.textTheme.bodyLarge,
      ),
      HomeStateLoading() => const CircularProgressIndicator(),
      HomeStateSuccess(:final String answer) => MarkdownBody(
        data: answer,
        selectable: true,
      ),
      HomeStateFailure(:final QuestionFailure failure) => Text(
        _failureMessage(context.l10n, failure),
        style: context.textTheme.bodyLarge,
      ),
    };
  }

  static String _failureMessage(
    AppLocalizations l10n,
    QuestionFailure failure,
  ) {
    return switch (failure) {
      .network => l10n.errorNetwork,
      .invalidApiKey => l10n.errorInvalidApiKey,
      .quotaExceeded => l10n.errorQuotaExceeded,
      .unavailable => l10n.errorUnavailable,
      .blocked => l10n.errorBlocked,
      .emptyAnswer => l10n.errorEmptyAnswer,
      .unknown => l10n.errorUnknown,
    };
  }
}
