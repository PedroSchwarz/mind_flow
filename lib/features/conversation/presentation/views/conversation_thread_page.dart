import 'dart:async';

import 'package:ai_app/app/design_system/app_theme.dart';
import 'package:ai_app/app/locator/locator.dart';
import 'package:ai_app/features/conversation/presentation/bloc/conversation_thread_cubit.dart';
import 'package:ai_app/features/conversation/presentation/extensions/question_failure_message.dart';
import 'package:ai_app/features/conversation/presentation/widgets/thread_composer.dart';
import 'package:ai_app/features/conversation/presentation/widgets/thread_message_list.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Continues a saved conversation; the model gets the whole thread as
/// context.
class ConversationThreadPage extends StatefulWidget {
  const ConversationThreadPage({required this.conversationId, super.key});

  static const String routeName = 'conversation';

  final String conversationId;

  @override
  State<ConversationThreadPage> createState() => _ConversationThreadPageState();
}

class _ConversationThreadPageState extends State<ConversationThreadPage> {
  late final ConversationThreadCubit _cubit;
  final TextEditingController _controller = .new();

  @override
  void initState() {
    super.initState();
    _cubit = locator<ConversationThreadCubit>(param1: widget.conversationId)
      ..load();
  }

  @override
  void dispose() {
    _controller.dispose();
    unawaited(_cubit.close());
    super.dispose();
  }

  void _send() {
    unawaited(_cubit.send());
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return BlocListener<ConversationThreadCubit, ConversationThreadState>(
      bloc: _cubit,
      listenWhen: (previous, current) =>
          previous.failure == null && current.failure != null,
      listener: (context, state) {
        // The cubit gave the message back; put it in the field to retry.
        _controller.text = state.draft;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(state.failure!.message(l10n))));
      },
      child: Scaffold(
        appBar: AppBar(
          title:
              BlocSelector<
                ConversationThreadCubit,
                ConversationThreadState,
                String?
              >(
                bloc: _cubit,
                selector: (state) => state.thread?.conversation.question,
                builder: (context, question) =>
                    Text(question ?? '', maxLines: 1, overflow: .ellipsis),
              ),
        ),
        body: Column(
          children: [
            Expanded(
              child:
                  BlocBuilder<ConversationThreadCubit, ConversationThreadState>(
                    bloc: _cubit,
                    buildWhen: (previous, current) =>
                        previous.isLoaded != current.isLoaded ||
                        previous.thread != current.thread ||
                        previous.pending != current.pending,
                    builder: (context, state) {
                      // Not read yet: the database answers within
                      // milliseconds, so a spinner would only flash.
                      if (!state.isLoaded) return const SizedBox.shrink();
                      if (state.thread == null) {
                        return Center(
                          child: Text(
                            l10n.threadNotFound,
                            style: context.textTheme.bodyLarge,
                          ),
                        );
                      }
                      return ThreadMessageList(
                        messages: state.thread!.messages,
                        pending: state.pending,
                      );
                    },
                  ),
            ),
            BlocSelector<
              ConversationThreadCubit,
              ConversationThreadState,
              bool
            >(
              bloc: _cubit,
              selector: (state) => state.canSend,
              builder: (context, canSend) => ThreadComposer(
                controller: _controller,
                canSend: canSend,
                onChanged: _cubit.draftChanged,
                onSend: _send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
