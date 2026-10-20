import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/features/user/presentation/widgets/interests_grid.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  CustomTopic topic(int i) => CustomTopic(
    id: 'topic-$i',
    name: 'Topic $i',
    color: .teal,
    icon: .chess,
    createdAt: DateTime(2026, 10, 20, i),
  );

  Future<List<List<UserInterest>>> pump(
    WidgetTester tester,
    TopicCatalog catalog, {
    Set<UserInterest> interests = const {},
  }) async {
    final List<List<UserInterest>> selectedAll = [];
    await tester.pumpWidget(
      TopicScope(
        catalog: catalog,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: InterestsGrid(
              interests: interests,
              onSelected: (_) {},
              onSelectAll: selectedAll.add,
              onDeleted: (_) {},
              error: null,
            ),
          ),
        ),
      ),
    );
    return selectedAll;
  }

  testWidgets(
    'shows custom topics after the built-in ones, then the add tile',
    (tester) async {
      final List<List<UserInterest>> selectedAll = await pump(
        tester,
        TopicCatalog([topic(1)]),
        interests: {const UserInterest('topic-1')},
      );

      await tester.scrollUntilVisible(find.text('Add topic'), 100);
      expect(find.text('Topic 1'), findsOneWidget);
      expect(find.byTooltip('Edit Topic 1'), findsOneWidget);
      // Built-in topics can't be edited.
      expect(find.byTooltip('Edit Food'), findsNothing);
      expect(find.text('You selected 1 out of 8'), findsOneWidget);

      await tester.tap(find.text('Select all'));
      expect(selectedAll.single, [
        ...UserInterest.builtIns,
        const UserInterest('topic-1'),
      ]);
    },
  );

  testWidgets('says so instead of offering more past the limit', (
    tester,
  ) async {
    await pump(
      tester,
      TopicCatalog([
        for (var i = 0; i < TopicRepository.maxCustom; i++) topic(i),
      ]),
    );

    await tester.scrollUntilVisible(
      find.text('You can make up to 12 topics.'),
      200,
    );
    expect(find.text('Add topic'), findsNothing);
  });
}
