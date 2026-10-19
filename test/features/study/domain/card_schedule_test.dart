import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';

void main() {
  final now = DateTime(2026, 3, 10, 9);
  final fresh = CardSchedule.initial(now);

  test('a new card is due right away', () {
    expect(fresh.isDue(now), isTrue);
    expect(fresh.isMastered, isFalse);
  });

  test('good recalls come back after 1, then 6 days, then growing', () {
    final CardSchedule first = fresh.next(.good, now);
    final CardSchedule second = first.next(.good, first.dueAt);
    final CardSchedule third = second.next(.good, second.dueAt);

    expect(first.intervalDays, 1);
    expect(first.dueAt, now.add(const Duration(days: 1)));
    expect(second.intervalDays, 6);
    expect(third.intervalDays, (6 * third.easeFactor).round());
    expect(third.repetitions, 3);
  });

  test('a lapse starts over and comes back in 10 minutes', () {
    final CardSchedule learned = fresh
        .next(.good, now)
        .next(.good, now)
        .next(.good, now);

    final CardSchedule lapsed = learned.next(.again, now);

    expect(lapsed.repetitions, 0);
    expect(lapsed.intervalDays, 0);
    expect(lapsed.dueAt, now.add(CardSchedule.relearnDelay));
    expect(lapsed.easeFactor, lessThan(learned.easeFactor));
  });

  test('easy grows faster than good, hard slower', () {
    final CardSchedule learned = fresh.next(.good, now).next(.good, now);

    final int hard = learned.next(.hard, now).intervalDays;
    final int good = learned.next(.good, now).intervalDays;
    final int easy = learned.next(.easy, now).intervalDays;

    expect(hard, lessThan(good));
    expect(easy, greaterThan(good));
  });

  test('the ease never drops below the minimum', () {
    var schedule = fresh;
    for (var i = 0; i < 20; i++) {
      schedule = schedule.next(ReviewGrade.again, now);
    }

    expect(schedule.easeFactor, CardSchedule.minimumEase);
  });

  test('three weeks apart counts as mastered', () {
    expect(fresh.copyWith(intervalDays: 21).isMastered, isTrue);
    expect(fresh.copyWith(intervalDays: 20).isMastered, isFalse);
  });
}
