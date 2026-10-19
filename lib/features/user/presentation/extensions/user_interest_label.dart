import 'package:mindflow/features/user/domain/enums/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

extension UserInterestLabel on UserInterest {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .technology => l10n.interestTechnology,
      .health => l10n.interestHealth,
      .fitness => l10n.interestFitness,
      .movies => l10n.interestMovies,
      .music => l10n.interestMusic,
      .gaming => l10n.interestGaming,
      .food => l10n.interestFood,
    };
  }
}
