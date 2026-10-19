import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/reminders/domain/review_reminder_plan.dart';

void main() {
  // A Tuesday morning; reminders at 7 PM.
  final now = DateTime(2026, 3, 10, 9);

  List<ReviewReminder> plan(List<DateTime> dueDates, {DateTime? at}) =>
      planReviewReminders(
        dueDates: dueDates,
        now: at ?? now,
        hour: 19,
        minute: 0,
      );

  test('no cards, no reminders', () {
    expect(plan(const []), isEmpty);
  });

  test('cards due now are announced tonight and every day after', () {
    final List<ReviewReminder> reminders = plan([now, now]);

    expect(reminders, hasLength(7));
    expect(reminders.first, (at: DateTime(2026, 3, 10, 19), dueCount: 2));
    expect(reminders.last, (at: DateTime(2026, 3, 16, 19), dueCount: 2));
  });

  test("today's reminder is skipped once its time has passed", () {
    final List<ReviewReminder> reminders = plan([
      now,
    ], at: DateTime(2026, 3, 10, 20));

    expect(reminders.first.at, DateTime(2026, 3, 11, 19));
    expect(reminders, hasLength(6));
  });

  test('a day only gets a reminder once its cards are due by then', () {
    final List<ReviewReminder> reminders = plan([
      DateTime(2026, 3, 12, 8),
      // After 7 PM: counted the next day.
      DateTime(2026, 3, 12, 21),
    ]);

    expect(reminders.first, (at: DateTime(2026, 3, 12, 19), dueCount: 1));
    expect(reminders[1], (at: DateTime(2026, 3, 13, 19), dueCount: 2));
    expect(reminders, hasLength(5));
  });

  test('cards due after the window are left for a later plan', () {
    expect(plan([DateTime(2026, 4)]), isEmpty);
  });
}
