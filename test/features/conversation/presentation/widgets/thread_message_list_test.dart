import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/presentation/widgets/thread_message_list.dart';
import 'package:mindflow/l10n/l10n.dart';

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

  const insights = AnswerInsights(
    takeaways: ['Takeaway'],
    followUps: ['Next question?'],
  );

  Future<void> pump(
    WidgetTester tester, {
    List<ConversationMessage>? thread,
    String? pending,
    String partialAnswer = '',
    bool isWritingNotes = false,
    ValueChanged<String>? onFollowUp,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ThreadMessageList(
            messages: thread ?? messages,
            pending: pending,
            partialAnswer: partialAnswer,
            isWritingNotes: isWritingNotes,
            onFollowUp: onFollowUp ?? (_) {},
          ),
        ),
      ),
    );
  }

  /// A question and an answer with study notes, twice.
  final List<ConversationMessage> withNotes = [
    for (int i = 0; i < 4; i++)
      ConversationMessage(
        id: 'n-$i',
        role: i.isEven ? MessageRole.user : MessageRole.model,
        text: 'Note $i',
        createdAt: DateTime(2026),
        insights: i.isEven ? null : insights,
      ),
  ];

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

  testWidgets('replaces the thinking bubble with the answer as it comes', (
    tester,
  ) async {
    await pump(tester, pending: 'Why?', partialAnswer: 'Because');

    expect(find.text('Because'), findsOneWidget);
    expect(find.text('Thinking…'), findsNothing);
  });

  testWidgets('offers questions to ask next only under the latest answer', (
    tester,
  ) async {
    String? asked;
    await pump(tester, thread: withNotes, onFollowUp: (q) => asked = q);

    // Takeaways: open under the latest answer, collapsed under older ones.
    expect(find.text('Key takeaways'), findsNWidgets(2));
    expect(find.text('Takeaway'), findsOneWidget);
    expect(find.text('Next question?'), findsOneWidget);

    await tester.tap(find.text('Next question?'));
    expect(asked, 'Next question?');
  });

  testWidgets('hides the questions to ask next while a reply is pending', (
    tester,
  ) async {
    await pump(tester, thread: withNotes, pending: 'Why?');

    expect(find.text('Next question?'), findsNothing);
  });

  testWidgets('shows a placeholder while the notes are written', (
    tester,
  ) async {
    await pump(tester, isWritingNotes: true);

    expect(find.text('Writing study notes…'), findsOneWidget);
  });
}
