import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

extension UserInterestIcon on UserInterest {
  IconData get icon {
    return switch (this) {
      .technology => AppIcons.computer,
      .health => AppIcons.healthAndSafety,
      .fitness => AppIcons.fitnessCenter,
      .movies => AppIcons.movie,
      .music => AppIcons.musicNote,
      .gaming => AppIcons.stadiaController,
      .food => AppIcons.foodBank,
    };
  }
}
