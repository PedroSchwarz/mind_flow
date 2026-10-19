import 'package:flutter/painting.dart';
import 'package:mindflow/app/design_system/app_colors.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

extension UserInterestColor on UserInterest {
  /// Accent hue for the interest. Use it as a translucent tint (e.g.
  /// `withValues(alpha: 0.16)`) so text on top keeps its contrast in both
  /// light and dark mode.
  Color get color {
    return switch (this) {
      .technology => AppColors.blue400,
      .health => AppColors.green400,
      .fitness => AppColors.orange400,
      .movies => AppColors.red400,
      .music => AppColors.pink400,
      .gaming => AppColors.purple400,
      .food => AppColors.amber400,
    };
  }

  Color get unselectedColor => color.withValues(alpha: 0.16);
  Color get selectedColor => color.withValues(alpha: 0.5);
}
