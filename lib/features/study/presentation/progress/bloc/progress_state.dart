part of 'progress_cubit.dart';

@freezed
abstract class ProgressState with _$ProgressState {
  const factory ProgressState({
    required DailyGoal goal,

    /// `null` until it's first read.
    StudyProgress? progress,
  }) = _ProgressState;

  const ProgressState._();

  /// Today's share of the goal, from 0 to 1.
  double get todayShare => switch (progress) {
    final StudyProgress progress =>
      (progress.todayActions / goal.actions).clamp(0, 1),
    null => 0,
  };

  /// Whether each of the last 7 days reached the goal, oldest first.
  List<bool> get weekGoalMet => [
    for (final int actions in progress?.weekActions ?? const <int>[])
      actions >= goal.actions,
  ];
}
