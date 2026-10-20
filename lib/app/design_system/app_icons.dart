import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// The app's icon set: Material Symbols Rounded, from the
/// `material_symbols_icons` package.
///
/// Widgets name icons through here rather than `Icons` or `Symbols`, so the
/// set stays consistent and can be swapped in one place. Icons are outlined
/// at rest; pass `fill: 1` to [Icon] when one is selected or marks a result.
abstract final class AppIcons {
  // Navigation.
  static const IconData chatBubble = Symbols.chat_bubble_rounded;
  static const IconData school = Symbols.school_rounded;
  static const IconData style = Symbols.style_rounded;
  static const IconData history = Symbols.history_rounded;

  // Interests.
  static const IconData computer = Symbols.computer_rounded;
  static const IconData healthAndSafety = Symbols.health_and_safety_rounded;
  static const IconData fitnessCenter = Symbols.fitness_center_rounded;
  static const IconData movie = Symbols.movie_rounded;
  static const IconData musicNote = Symbols.music_note_rounded;
  static const IconData stadiaController = Symbols.stadia_controller_rounded;
  static const IconData foodBank = Symbols.food_bank_rounded;

  // Status and results.
  static const IconData checkCircle = Symbols.check_circle_rounded;
  static const IconData cancel = Symbols.cancel_rounded;
  static const IconData localFireDepartment =
      Symbols.local_fire_department_rounded;
  static const IconData taskAlt = Symbols.task_alt_rounded;
  static const IconData emojiEvents = Symbols.emoji_events_rounded;
  static const IconData celebration = Symbols.celebration_rounded;
  static const IconData info = Symbols.info_rounded;
  static const IconData cloudOff = Symbols.cloud_off_rounded;

  // Actions.
  static const IconData add = Symbols.add_rounded;
  static const IconData arrowBack = Symbols.arrow_back_rounded;
  static const IconData arrowForward = Symbols.arrow_forward_rounded;
  static const IconData check = Symbols.check_rounded;
  static const IconData chevronRight = Symbols.chevron_right_rounded;
  static const IconData close = Symbols.close_rounded;
  static const IconData delete = Symbols.delete_rounded;
  static const IconData deleteSweep = Symbols.delete_sweep_rounded;
  static const IconData expandMore = Symbols.expand_more_rounded;
  static const IconData iosShare = Symbols.ios_share_rounded;
  static const IconData logout = Symbols.logout_rounded;
  static const IconData northEast = Symbols.north_east_rounded;
  static const IconData openInFull = Symbols.open_in_full_rounded;
  static const IconData refresh = Symbols.refresh_rounded;
  static const IconData send = Symbols.send_rounded;
  static const IconData touchApp = Symbols.touch_app_rounded;

  // Learning.
  static const IconData accountTree = Symbols.account_tree_rounded;
  static const IconData autoAwesome = Symbols.auto_awesome_rounded;
  static const IconData eco = Symbols.eco_rounded;
  static const IconData flag = Symbols.flag_rounded;
  static const IconData forum = Symbols.forum_rounded;
  static const IconData insights = Symbols.insights_rounded;
  static const IconData lightbulb = Symbols.lightbulb_rounded;
  static const IconData lock = Symbols.lock_rounded;
  static const IconData lockOpen = Symbols.lock_open_rounded;
  static const IconData quiz = Symbols.quiz_rounded;
  static const IconData route = Symbols.route_rounded;
  static const IconData trackChanges = Symbols.track_changes_rounded;
  static const IconData workspacePremium = Symbols.workspace_premium_rounded;

  // Goals.
  static const IconData spa = Symbols.spa_rounded;
  static const IconData directionsWalk = Symbols.directions_walk_rounded;
  static const IconData directionsRun = Symbols.directions_run_rounded;

  // Profile and settings.
  static const IconData interests = Symbols.interests_rounded;
  static const IconData manageAccounts = Symbols.manage_accounts_rounded;
  static const IconData notifications = Symbols.notifications_rounded;
  static const IconData person = Symbols.person_rounded;
  static const IconData schedule = Symbols.schedule_rounded;
  static const IconData smartphone = Symbols.smartphone_rounded;
}
