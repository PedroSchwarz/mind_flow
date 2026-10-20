import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/home/presentation/bloc/home_cubit.dart';
import 'package:mindflow/features/home/presentation/widgets/answer_view.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  final conversation = Conversation(
    id: 'c-1',
    interest: null,
    question: 'Best album?',
    answer: 'Abbey Road',
    createdAt: DateTime(2026),
  );
  // Long enough to scroll under the pinned title.
  final String longAnswer = List.filled(
    80,
    'Because of the songs.',
  ).join('\n\n');
  final thread = ConversationThread(
    conversation: conversation,
    replies: [
      ConversationMessage(
        id: 'm-1',
        role: MessageRole.user,
        text: 'Why?',
        createdAt: DateTime(2026, 2),
      ),
      ConversationMessage(
        id: 'm-2',
        role: MessageRole.model,
        text: longAnswer,
        createdAt: DateTime(2026, 2),
      ),
    ],
  );

  const insights = AnswerInsights(
    takeaways: ['Recorded in 1969'],
    followUps: ['Who produced it?'],
  );

  late ScrollController controller;
  late int dismissed;
  Conversation? continued;
  (Conversation, String)? asked;

  Future<void> pump(
    WidgetTester tester,
    AnswerState answer, {
    bool inSheet = false,
  }) {
    controller = ScrollController();
    addTearDown(controller.dispose);
    dismissed = 0;
    continued = null;
    asked = null;
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomScrollView(
            controller: controller,
            slivers: [
              AnswerView(
                answer: answer,
                inSheet: inSheet,
                onDismissAnswer: () => dismissed++,
                onDismissConversation: () => dismissed++,
                onContinueConversation: (c) => continued = c,
                onAskFollowUp: (c, question) => asked = (c, question),
              ),
              // What follows the answer on the home page.
              const SliverToBoxAdapter(
                child: SizedBox(height: 2000, child: Text('Recent')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double top(WidgetTester tester, Finder finder) =>
      tester.getTopLeft(finder).dy;

  testWidgets('shows the latest exchange with the follow-up count', (
    tester,
  ) async {
    await pump(tester, AnswerState.history(thread));

    expect(find.text('Why?'), findsOneWidget);
    expect(find.text('Best album?'), findsNothing);
    expect(find.text('1 follow-up'), findsOneWidget);
  });

  testWidgets('in a sheet: no close button and no card, title still pinned', (
    tester,
  ) async {
    await pump(tester, AnswerState.history(thread), inSheet: true);

    expect(find.byTooltip('Close'), findsNothing);
    expect(
      find.ancestor(
        of: find.text('1 follow-up'),
        matching: find.byType(DecoratedBox),
      ),
      findsNothing,
    );

    controller.jumpTo(600);
    await tester.pump();
    expect(top(tester, find.text('Why?')), greaterThanOrEqualTo(0));
  });

  testWidgets('keeps the title and close button pinned over its answer', (
    tester,
  ) async {
    await pump(tester, AnswerState.history(thread));
    final double restingTop = top(tester, find.text('Why?'));

    controller.jumpTo(600);
    await tester.pump();

    // Pinned at the top instead of scrolled away by 600.
    expect(top(tester, find.text('Why?')), lessThan(restingTop));
    expect(top(tester, find.text('Why?')), greaterThanOrEqualTo(0));
    await tester.tap(find.byTooltip('Close'));
    expect(dismissed, 1);
  });

  testWidgets('the title leaves with its answer', (tester) async {
    await pump(tester, AnswerState.history(thread));

    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();

    expect(find.text('Why?').hitTestable(), findsNothing);
  });

  testWidgets('continues the conversation from the card', (tester) async {
    await pump(
      tester,
      AnswerState.success('Abbey Road', conversation: conversation),
    );

    await tester.tap(find.text('Continue conversation'));

    expect(continued, conversation);
    expect(find.text('1 follow-up'), findsNothing);
  });

  testWidgets('a new answer can only be continued once saved', (tester) async {
    await pump(tester, const AnswerState.success('Abbey Road'));

    expect(find.text('Continue conversation'), findsNothing);
  });

  testWidgets('the loading title is not pinned and has no close button', (
    tester,
  ) async {
    await pump(tester, const AnswerState.loading());

    expect(find.text('Thinking…'), findsOneWidget);
    expect(find.byTooltip('Close'), findsNothing);
    expect(find.byType(PinnedHeaderSliver), findsNothing);
  });

  testWidgets('shows the answer as it is written, without a close button', (
    tester,
  ) async {
    await pump(tester, const AnswerState.loading(partial: 'Abbey'));

    expect(find.text("Here's the answer"), findsOneWidget);
    expect(find.text('Abbey'), findsOneWidget);
    expect(find.text('Thinking…'), findsNothing);
    expect(find.byTooltip('Close'), findsNothing);
  });

  testWidgets('shows a placeholder while the study notes are written', (
    tester,
  ) async {
    await pump(
      tester,
      AnswerState.success(
        'Abbey Road',
        conversation: conversation,
        isWritingNotes: true,
      ),
    );

    expect(find.text('Writing study notes…'), findsOneWidget);
  });

  testWidgets('asks a suggested question in the saved conversation', (
    tester,
  ) async {
    await pump(
      tester,
      AnswerState.success(
        'Abbey Road',
        conversation: conversation,
        insights: insights,
      ),
    );

    expect(find.text('Key takeaways'), findsOneWidget);
    expect(find.text('Recorded in 1969'), findsOneWidget);
    await tester.tap(find.text('Who produced it?'));

    expect(asked, (conversation, 'Who produced it?'));
  });

  testWidgets('shows the study notes of a past conversation', (tester) async {
    await pump(
      tester,
      AnswerState.history(
        ConversationThread(
          conversation: conversation.copyWith(insights: insights),
          replies: const [],
        ),
      ),
    );

    expect(find.text('Recorded in 1969'), findsOneWidget);
    expect(find.text('Who produced it?'), findsOneWidget);
  });
}
