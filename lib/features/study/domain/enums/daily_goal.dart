/// How many learning actions (questions asked, quizzes finished, cards
/// reviewed) make a day.
enum DailyGoal {
  casual(5),
  regular(10),
  serious(20);

  const DailyGoal(this.actions);

  final int actions;

  /// Easy to reach early on, so the first days are wins.
  static const DailyGoal initial = casual;
}
