import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/features/user/presentation/extensions/user_interest_starters.dart';
import 'package:mindflow/l10n/generated/app_localizations_en.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('every interest has starter questions', () {
    for (final UserInterest interest in UserInterest.values) {
      expect(interest.starterQuestions(l10n), isNotEmpty);
    }
  });

  test('takes each interest first question before any second one', () {
    final List<StarterQuestion> starters = starterQuestionsFor({
      UserInterest.food,
      UserInterest.music,
    }, l10n);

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
      starterQuestionsFor(UserInterest.values.toSet(), l10n),
      hasLength(4),
    );
    expect(starterQuestionsFor({UserInterest.gaming}, l10n), hasLength(2));
    expect(starterQuestionsFor({}, l10n), isEmpty);
  });
}
