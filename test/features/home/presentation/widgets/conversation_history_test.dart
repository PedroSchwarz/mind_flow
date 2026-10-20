import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/home/presentation/widgets/conversation_history.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  final music = Conversation(
    id: '1',
    interest: UserInterest.music,
    question: 'Best album?',
    answer: 'Abbey Road',
    createdAt: DateTime(2026),
  );

  Future<void> pump(
    WidgetTester tester,
    List<Conversation> conversations, {
    ValueChanged<Conversation>? onTap,
    ValueChanged<Conversation>? onDelete,
    ValueChanged<Conversation>? onUndoDelete,
  }) {
    return tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => Scaffold(
                body: CustomScrollView(
                  slivers: [
                    ConversationHistory(
                      onTap: onTap ?? (_) {},
                      onDelete: onDelete ?? (_) {},
                      onUndoDelete: onUndoDelete ?? (_) {},
                      conversations: conversations,
                      emptyMessage: 'Nothing yet',
                    ),
                  ],
                ),
              ),
            ),
          ],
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
      music,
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

  testWidgets('reports the tapped conversation', (tester) async {
    Conversation? tapped;
    await pump(tester, [music], onTap: (conversation) => tapped = conversation);

    await tester.tap(find.text('Best album?'));

    expect(tapped, music);
  });

  testWidgets('swiping a row away deletes it, with an undo', (tester) async {
    Conversation? deleted;
    Conversation? restored;
    await pump(
      tester,
      [music],
      onDelete: (conversation) => deleted = conversation,
      onUndoDelete: (conversation) => restored = conversation,
    );

    await tester.drag(find.text('Best album?'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(deleted, music);
    expect(find.text('Best album?'), findsNothing);
    expect(find.text('Conversation deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(restored, music);
  });

  testWidgets('skeleton shows one placeholder row per count', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [ConversationHistorySkeleton(count: 5)],
          ),
        ),
      ),
    );

    expect(find.byType(Gap), findsNWidgets(4));
    expect(find.byType(ListTile), findsNothing);
  });
}
