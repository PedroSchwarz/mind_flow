import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_starters.dart';
import 'package:mindflow/l10n/generated/app_localizations_en.dart';

void main() {
  final l10n = AppLocalizationsEn();
  const builtIn = TopicCatalog();

  test('every built-in interest has starter questions', () {
    for (final UserInterest interest in UserInterest.builtIns) {
      expect(interest.starterQuestionsIn(builtIn, l10n), isNotEmpty);
    }
  });

  test('takes each interest first question before any second one', () {
    final List<StarterQuestion> starters = starterQuestionsFor(
      {UserInterest.food, UserInterest.music},
      builtIn,
      l10n,
    );

    expect(starters.map((starter) => starter.interest), [
      UserInterest.music,
      UserInterest.food,
      UserInterest.music,
      UserInterest.food,
    ]);
    expect(starters.first.question, l10n.starterMusic1);
    expect(starters[2].question, l10n.starterMusic2);
  });

  test('stops at the count, and at what one interest has', () {
    expect(
      starterQuestionsFor(UserInterest.builtIns.toSet(), builtIn, l10n),
      hasLength(4),
    );
    expect(
      starterQuestionsFor({UserInterest.gaming}, builtIn, l10n),
      hasLength(2),
    );
    expect(starterQuestionsFor({}, builtIn, l10n), isEmpty);
  });

  test("a custom topic's starters come after the built-in ones", () {
    final catalog = TopicCatalog([
      CustomTopic(
        id: 'chess',
        name: 'Chess',
        color: .teal,
        icon: .chess,
        createdAt: DateTime(2026, 10, 20),
        starters: ['Why open with the center?'],
      ),
      CustomTopic(
        id: 'no-starters-yet',
        name: 'Stoicism',
        color: .amber,
        icon: .psychology,
        createdAt: DateTime(2026, 10, 21),
      ),
    ]);

    expect(
      starterQuestionsFor(
        {
          const UserInterest('no-starters-yet'),
          const UserInterest('chess'),
          UserInterest.food,
        },
        catalog,
        l10n,
      ).map((starter) => starter.question),
      [l10n.starterFood1, 'Why open with the center?', l10n.starterFood2],
    );
  });
}
