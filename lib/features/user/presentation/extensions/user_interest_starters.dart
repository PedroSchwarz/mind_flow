import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

typedef StarterQuestion = ({UserInterest interest, String question});

extension UserInterestStarters on UserInterest {
  /// Questions that make a good first ask about this interest: concrete,
  /// curious, and answerable with a short lesson and a quiz.
  List<String> starterQuestions(AppLocalizations l10n) {
    return switch (this) {
      .technology => [l10n.starterTechnology1, l10n.starterTechnology2],
      .health => [l10n.starterHealth1, l10n.starterHealth2],
      .fitness => [l10n.starterFitness1, l10n.starterFitness2],
      .movies => [l10n.starterMovies1, l10n.starterMovies2],
      .music => [l10n.starterMusic1, l10n.starterMusic2],
      .gaming => [l10n.starterGaming1, l10n.starterGaming2],
      .food => [l10n.starterFood1, l10n.starterFood2],
    };
  }
}

/// Up to [count] starter questions across [interests], taking each
/// interest's first question before any second one, so a learner with many
/// interests sees several topics. Enum order, so they don't shuffle.
List<StarterQuestion> starterQuestionsFor(
  Set<UserInterest> interests,
  AppLocalizations l10n, {
  int count = 4,
}) {
  final List<UserInterest> ordered = UserInterest.values
      .where(interests.contains)
      .toList();
  final List<StarterQuestion> picked = [];
  for (var round = 0; picked.length < count; round++) {
    var added = false;
    for (final UserInterest interest in ordered) {
      final List<String> questions = interest.starterQuestions(l10n);
      if (round >= questions.length) continue;
      picked.add((interest: interest, question: questions[round]));
      added = true;
      if (picked.length == count) break;
    }
    if (!added) break;
  }
  return picked;
}
