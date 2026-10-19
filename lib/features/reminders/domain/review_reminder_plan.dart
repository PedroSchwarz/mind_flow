/// One reminder to schedule: when it fires and how many cards it announces.
typedef ReviewReminder = ({DateTime at, int dueCount});

/// The reminders for the [days] calendar days starting today, at [hour]:
/// [minute] local time. A day gets one only when cards are due by then, and
/// it counts all of them, so a reminder that was ignored comes back the next
/// day with the cards still waiting.
///
/// Times already past are skipped: today's reminder only fires while it's
/// still ahead.
List<ReviewReminder> planReviewReminders({
  required List<DateTime> dueDates,
  required DateTime now,
  required int hour,
  required int minute,
  int days = 7,
}) {
  final DateTime today = now.toLocal();
  return [
    for (var day = 0; day < days; day++)
      // Calendar days, not 24-hour spans, so DST changes keep the time.
      if (DateTime(today.year, today.month, today.day + day, hour, minute)
          case final DateTime at when at.isAfter(now))
        if (dueDates.where((due) => !due.isAfter(at)).length
            case final int count when count > 0)
          (at: at, dueCount: count),
  ];
}
