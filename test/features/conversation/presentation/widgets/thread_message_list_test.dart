import 'package:ai_app/features/conversation/data/models/conversation_message.dart';
import 'package:ai_app/features/conversation/domain/enums/message_role.dart';
import 'package:ai_app/features/conversation/presentation/widgets/thread_message_list.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final List<ConversationMessage> messages = [
    for (int i = 0; i < 30; i++)
      ConversationMessage(
        id: 'm-$i',
        role: i.isEven ? MessageRole.user : MessageRole.model,
        text: 'Message $i',
        createdAt: DateTime(2026),
      ),
  ];

  Future<void> pump(WidgetTester tester, {String? pending}) {
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ThreadMessageList(messages: messages, pending: pending),
        ),
      ),
    );
  }

  testWidgets('opens at the bottom of a long thread', (tester) async {
    await pump(tester);

    expect(find.text('Message 29'), findsOneWidget);
    expect(find.text('Message 0'), findsNothing);
  });

  testWidgets('shows a pending message below the thread while thinking', (
    tester,
  ) async {
    await pump(tester, pending: 'Why?');

    expect(find.text('Why?'), findsOneWidget);
    expect(find.text('Thinking…'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Thinking…')).dy,
      greaterThan(tester.getTopLeft(find.text('Why?')).dy),
    );
  });
}
