import 'package:flutter/widgets.dart';
import 'package:mindflow/app/design_system/app_colors.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';

extension TopicColorValue on TopicColor {
  Color get value {
    return switch (this) {
      .blue => AppColors.blue400,
      .green => AppColors.green400,
      .orange => AppColors.orange400,
      .red => AppColors.red400,
      .pink => AppColors.pink400,
      .purple => AppColors.purple400,
      .amber => AppColors.amber400,
      .teal => AppColors.teal400,
    };
  }
}

extension TopicIconData on TopicIcon {
  IconData get data {
    return switch (this) {
      .menuBook => AppIcons.menuBook,
      .autoStories => AppIcons.autoStories,
      .historyEdu => AppIcons.historyEdu,
      .language => AppIcons.language,
      .public => AppIcons.public,
      .science => AppIcons.science,
      .calculate => AppIcons.calculate,
      .psychology => AppIcons.psychology,
      .code => AppIcons.code,
      .smartphone => AppIcons.smartphone,
      .rocketLaunch => AppIcons.rocketLaunch,
      .eco => AppIcons.eco,
      .park => AppIcons.park,
      .pets => AppIcons.pets,
      .hiking => AppIcons.hiking,
      .directionsRun => AppIcons.directionsRun,
      .sportsSoccer => AppIcons.sportsSoccer,
      .sportsBasketball => AppIcons.sportsBasketball,
      .selfImprovement => AppIcons.selfImprovement,
      .spa => AppIcons.spa,
      .palette => AppIcons.palette,
      .brush => AppIcons.brush,
      .photoCamera => AppIcons.photoCamera,
      .theaterComedy => AppIcons.theaterComedy,
      .piano => AppIcons.piano,
      .chess => AppIcons.chess,
      .extension => AppIcons.extension,
      .favorite => AppIcons.favorite,
      .savings => AppIcons.savings,
      .accountBalance => AppIcons.accountBalance,
      .trendingUp => AppIcons.trendingUp,
      .gavel => AppIcons.gavel,
      .flight => AppIcons.flight,
      .travelExplore => AppIcons.travelExplore,
      .restaurant => AppIcons.restaurant,
      .localCafe => AppIcons.localCafe,
    };
  }
}
