import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/history/presentation/bloc/history_cubit.dart';
import 'package:mindflow/features/history/presentation/widgets/history_conversation_list.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  final today = DateTime(2026, 3, 10);

  ConversationSummary summary(
    String id, {
    required DateTime lastActivityAt,
    UserInterest? interest,
    int followUpCount = 0,
  }) {
    return ConversationSummary(
      conversation: Conversation(
        id: id,
        interest: interest,
        question: 'Question $id',
        answer: 'Answer $id',
        createdAt: lastActivityAt,
      ),
      followUpCount: followUpCount,
      lastActivityAt: lastActivityAt,
    );
  }

  final ConversationSummary music = summary(
    '1',
    interest: UserInterest.music,
    lastActivityAt: DateTime(2026, 3, 10, 9, 30),
    followUpCount: 3,
  );
  final ConversationSummary general = summary(
    '2',
    lastActivityAt: DateTime(2026, 3, 9, 20),
  );
  final ConversationSummary old = summary(
    '3',
    interest: UserInterest.food,
    lastActivityAt: DateTime(2025, 12, 24, 12),
  );

  final List<HistoryDay> days = [
    (day: DateTime(2026, 3, 10), conversations: [music]),
    (day: DateTime(2026, 3, 9), conversations: [general]),
    (day: DateTime(2025, 12, 24), conversations: [old]),
  ];

  Future<void> pump(
    WidgetTester tester, {
    ValueChanged<Conversation>? onTap,
    ValueChanged<ConversationSummary>? onDelete,
    ValueChanged<ConversationSummary>? onUndoDelete,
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
                    HistoryConversationList(
                      days: days,
                      today: today,
                      onTap: onTap ?? (_) {},
                      onDelete: onDelete ?? (_) {},
                      onUndoDelete: onUndoDelete ?? (_) {},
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

  testWidgets('names the days, with the year only when it is not this one', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Yesterday'), findsOneWidget);
    expect(find.text('Wednesday, December 24, 2025'), findsOneWidget);
  });

  testWidgets('shows the interest, time, exchange and follow-ups', (
    tester,
  ) async {
    await pump(tester);

    expect(find.text('Music'), findsOneWidget);
    // intl puts a narrow no-break space before "AM".
    expect(find.textContaining('9:30'), findsOneWidget);
    expect(find.text('Question 1'), findsOneWidget);
    expect(find.text('Answer 1'), findsOneWidget);
    expect(find.text('3 follow-ups'), findsOneWidget);
    // No interest, no follow-ups.
    expect(find.text('General'), findsOneWidget);
    expect(find.textContaining('follow-up'), findsOneWidget);
  });

  testWidgets('tapping a row opens its conversation', (tester) async {
    Conversation? tapped;
    await pump(tester, onTap: (c) => tapped = c);

    await tester.tap(find.text('Question 2'));

    expect(tapped, general.conversation);
  });

  testWidgets('swiping a row away deletes it, with an undo', (tester) async {
    ConversationSummary? deleted;
    ConversationSummary? restored;
    await pump(
      tester,
      onDelete: (s) => deleted = s,
      onUndoDelete: (s) => restored = s,
    );

    await tester.drag(find.text('Question 1'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(deleted, music);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(restored, music);
  });
}
