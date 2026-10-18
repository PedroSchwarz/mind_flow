import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/features/home/presentation/bloc/home_cubit.dart';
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
      HomeStateFailure(:final String message) => Text(
        message,
        style: context.textTheme.bodyLarge,
      ),
    };
  }
}
