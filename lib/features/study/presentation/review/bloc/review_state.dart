part of 'review_cubit.dart';

@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState({
    /// Every card, soonest due first. `null` until they're read from the
    /// database.
    required List<ReviewCard>? cards,

    /// What "due" is measured against; moved on with every change.
    required DateTime now,

    /// The current card's answer is showing.
    @Default(false) bool isRevealed,

    /// Cards reviewed since the tab was opened.
    @Default(0) int reviewedCount,
  }) = _ReviewState;

  const ReviewState._();

  List<ReviewCard> get dueCards => [
    for (final ReviewCard card in cards ?? const <ReviewCard>[])
      if (card.schedule.isDue(now)) card,
  ];

  /// The card to review now, if any is due.
  ReviewCard? get current => dueCards.firstOrNull;

  /// When the next card comes due, when none is due now.
  DateTime? get nextDueAt {
    DateTime? next;
    for (final ReviewCard card in cards ?? const <ReviewCard>[]) {
      final DateTime dueAt = card.schedule.dueAt;
      if (dueAt.isAfter(now) && (next == null || dueAt.isBefore(next))) {
        next = dueAt;
      }
    }
    return next;
  }
}
