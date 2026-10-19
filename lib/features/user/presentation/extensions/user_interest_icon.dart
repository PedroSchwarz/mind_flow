import 'package:flutter/material.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

extension UserInterestIcon on UserInterest {
  IconData get icon {
    return switch (this) {
      .technology => Icons.computer,
      .health => Icons.health_and_safety,
      .fitness => Icons.fitness_center,
      .movies => Icons.movie,
      .music => Icons.music_note,
      .gaming => Icons.gamepad,
      .food => Icons.food_bank,
    };
  }
}
