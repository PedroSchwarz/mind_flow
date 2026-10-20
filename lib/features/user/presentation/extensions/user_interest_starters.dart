import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

typedef StarterQuestion = ({UserInterest interest, String question});

/// Up to [count] starter questions across [interests], taking each
/// interest's first question before any second one, so a learner with many
/// interests sees several topics. Catalog order, so they don't shuffle.
List<StarterQuestion> starterQuestionsFor(
  Set<UserInterest> interests,
  TopicCatalog catalog,
  AppLocalizations l10n, {
  int count = 4,
}) {
  final List<UserInterest> ordered = catalog.ordered(interests);
  final List<StarterQuestion> picked = [];
  for (var round = 0; picked.length < count; round++) {
    var added = false;
    for (final interest in ordered) {
      final List<String> questions = interest.starterQuestionsIn(catalog, l10n);
      if (round >= questions.length) continue;
      picked.add((interest: interest, question: questions[round]));
      added = true;
      if (picked.length == count) break;
    }
    if (!added) break;
  }
  return picked;
}
