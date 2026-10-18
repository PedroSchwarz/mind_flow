import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/home/presentation/widgets/conversation_history.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pump(WidgetTester tester, List<Conversation> conversations) {
    return tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              ConversationHistory(
                conversations: conversations,
                emptyMessage: 'Nothing yet',
              ),
            ],
          ),
        ),
      ),
    );
  }

  testWidgets('shows the empty message when there is no history', (
    tester,
  ) async {
    await pump(tester, const []);

    expect(find.text('Nothing yet'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('lists each conversation with its interest', (tester) async {
    await pump(tester, [
      Conversation(
        id: '1',
        interest: UserInterest.music,
        question: 'Best album?',
        answer: 'Abbey Road',
        createdAt: DateTime(2026),
      ),
      Conversation(
        id: '2',
        interest: null,
        question: 'Hello?',
        answer: 'Hi',
        createdAt: DateTime(2026),
      ),
    ]);

    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('Best album?'), findsOneWidget);
    expect(find.text('Music'), findsOneWidget);
    expect(find.text('Nothing yet'), findsNothing);
  });
}
