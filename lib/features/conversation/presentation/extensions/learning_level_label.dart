import 'package:flutter/material.dart';
import 'package:mindflow/app/design_system/app_icons.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/l10n/l10n.dart';

extension LearningLevelLabel on LearningLevel {
  String label(AppLocalizations l10n) {
    return switch (this) {
      .beginner => l10n.levelBeginner,
      .student => l10n.levelStudent,
      .expert => l10n.levelExpert,
    };
  }

  String description(AppLocalizations l10n) {
    return switch (this) {
      .beginner => l10n.levelBeginnerDescription,
      .student => l10n.levelStudentDescription,
      .expert => l10n.levelExpertDescription,
    };
  }

  IconData get icon {
    return switch (this) {
      .beginner => AppIcons.eco,
      .student => AppIcons.school,
      .expert => AppIcons.workspacePremium,
    };
  }
}
