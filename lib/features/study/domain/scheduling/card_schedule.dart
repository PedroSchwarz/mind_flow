import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';

part 'card_schedule.freezed.dart';

/// When a card comes back, using SM-2: every good recall spreads the
/// reviews further apart, a lapse starts them over.
@freezed
abstract class CardSchedule with _$CardSchedule {
  const factory CardSchedule({
    /// How fast the interval grows; easier cards grow faster.
    required double easeFactor,

    /// Days until the next review; `0` while the card is being learned.
    required int intervalDays,

    /// Good recalls in a row.
    required int repetitions,
    required DateTime dueAt,
  }) = _CardSchedule;

  /// A card nobody has reviewed yet: due right away.
  factory CardSchedule.initial(DateTime now) => CardSchedule(
    easeFactor: defaultEase,
    intervalDays: 0,
    repetitions: 0,
    dueAt: now,
  );

  const CardSchedule._();

  static const double defaultEase = 2.5;
  static const double minimumEase = 1.3;

  /// Coming back sooner than this after a lapse.
  static const Duration relearnDelay = Duration(minutes: 10);

  /// Remembered for three weeks or more.
  static const int masteredIntervalDays = 21;

  bool get isMastered => intervalDays >= masteredIntervalDays;

  bool isDue(DateTime now) => !dueAt.isAfter(now);

  /// The schedule after reviewing the card [now] with [grade].
  CardSchedule next(ReviewGrade grade, DateTime now) {
    // SM-2's quality score: 0-5, with 3 and up a successful recall.
    final int quality = switch (grade) {
      .again => 1,
      .hard => 3,
      .good => 4,
      .easy => 5,
    };
    final int miss = 5 - quality;
    final double ease = (easeFactor + 0.1 - miss * (0.08 + miss * 0.02)).clamp(
      minimumEase,
      double.infinity,
    );

    if (grade == .again) {
      return CardSchedule(
        easeFactor: ease,
        intervalDays: 0,
        repetitions: 0,
        dueAt: now.add(relearnDelay),
      );
    }

    final int repetitions = this.repetitions + 1;
    final int base = switch (repetitions) {
      1 => 1,
      2 => 6,
      _ => (intervalDays * ease).round(),
    };
    final int interval = switch (grade) {
      .hard => (base * 0.8).round().clamp(1, base),
      .easy => (base * 1.3).round() + 1,
      .again || .good => base,
    };
    return CardSchedule(
      easeFactor: ease,
      intervalDays: interval,
      repetitions: repetitions,
      dueAt: now.add(Duration(days: interval)),
    );
  }
}
