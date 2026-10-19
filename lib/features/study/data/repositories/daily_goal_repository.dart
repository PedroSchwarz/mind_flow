import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns the daily goal: persisted in shared_preferences and exposed as a
/// [ValueStream] so every screen showing it follows changes.
class DailyGoalRepository {
  DailyGoalRepository({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const String goalKey = 'goal.daily';

  final SharedPreferencesAsync _preferences;
  final BehaviorSubject<DailyGoal> _goal = BehaviorSubject.seeded(
    DailyGoal.initial,
  );

  ValueStream<DailyGoal> get goal => _goal.stream;

  DailyGoal get currentGoal => _goal.value;

  /// Reads the stored goal; the initial one when none (or an unknown one)
  /// was saved.
  Future<DailyGoal> load() async {
    final String? name = await _preferences.getString(goalKey);
    final DailyGoal goal =
        DailyGoal.values.where((goal) => goal.name == name).firstOrNull ??
        DailyGoal.initial;
    _set(goal);
    return goal;
  }

  Future<void> save(DailyGoal goal) async {
    await _preferences.setString(goalKey, goal.name);
    _set(goal);
  }

  /// Back to the initial goal.
  Future<void> clear() async {
    await _preferences.remove(goalKey);
    _set(DailyGoal.initial);
  }

  Future<void> dispose() => _goal.close();

  void _set(DailyGoal goal) {
    if (_goal.isClosed) return;
    _goal.add(goal);
  }
}
