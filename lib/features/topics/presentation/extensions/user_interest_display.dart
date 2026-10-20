import 'package:flutter/widgets.dart';
import 'package:mindflow/app/design_system/app_colors.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/presentation/extensions/topic_style.dart';
import 'package:mindflow/features/topics/presentation/widgets/topic_scope.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';

/// How a topic looks: a built-in one's translated name, color and icon, or
/// what the learner chose for their own.
///
/// The `BuildContext` versions read the [TopicScope], so the widget rebuilds
/// when the topic changes. The `In` versions are for code with no context.
extension UserInterestDisplay on UserInterest {
  String label(BuildContext context) =>
      labelIn(TopicScope.of(context), context.l10n);

  /// Accent hue for the topic. Use it as a translucent tint (e.g.
  /// [unselectedColor]) so text on top keeps its contrast in both light and
  /// dark mode.
  Color color(BuildContext context) => colorIn(TopicScope.of(context));

  Color unselectedColor(BuildContext context) =>
      color(context).withValues(alpha: 0.16);

  IconData icon(BuildContext context) => iconIn(TopicScope.of(context));

  String labelIn(TopicCatalog catalog, AppLocalizations l10n) {
    return switch (id) {
      'technology' => l10n.interestTechnology,
      'health' => l10n.interestHealth,
      'fitness' => l10n.interestFitness,
      'movies' => l10n.interestMovies,
      'music' => l10n.interestMusic,
      'gaming' => l10n.interestGaming,
      'food' => l10n.interestFood,
      _ => catalog.customOf(this)?.name ?? l10n.interestGeneral,
    };
  }

  Color colorIn(TopicCatalog catalog) {
    return switch (id) {
      'technology' => AppColors.blue400,
      'health' => AppColors.green400,
      'fitness' => AppColors.orange400,
      'movies' => AppColors.red400,
      'music' => AppColors.pink400,
      'gaming' => AppColors.purple400,
      'food' => AppColors.amber400,
      _ => catalog.customOf(this)?.color.value ?? AppColors.neutral400,
    };
  }

  IconData iconIn(TopicCatalog catalog) {
    return switch (id) {
      'technology' => AppIcons.computer,
      'health' => AppIcons.healthAndSafety,
      'fitness' => AppIcons.fitnessCenter,
      'movies' => AppIcons.movie,
      'music' => AppIcons.musicNote,
      'gaming' => AppIcons.stadiaController,
      'food' => AppIcons.foodBank,
      _ => catalog.customOf(this)?.icon.data ?? AppIcons.chatBubble,
    };
  }

  /// Questions that make a good first ask about this topic: concrete,
  /// curious, and answerable with a short lesson and a quiz.
  List<String> starterQuestionsIn(TopicCatalog catalog, AppLocalizations l10n) {
    return switch (id) {
      'technology' => [l10n.starterTechnology1, l10n.starterTechnology2],
      'health' => [l10n.starterHealth1, l10n.starterHealth2],
      'fitness' => [l10n.starterFitness1, l10n.starterFitness2],
      'movies' => [l10n.starterMovies1, l10n.starterMovies2],
      'music' => [l10n.starterMusic1, l10n.starterMusic2],
      'gaming' => [l10n.starterGaming1, l10n.starterGaming2],
      'food' => [l10n.starterFood1, l10n.starterFood2],
      _ => switch (catalog.customOf(this)) {
        final CustomTopic topic => topic.starters,
        null => const [],
      },
    };
  }
}
