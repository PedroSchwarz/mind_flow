import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'review_card.freezed.dart';

/// Something to recall: [front] asks, [back] answers.
@freezed
abstract class ReviewCard with _$ReviewCard {
  const factory ReviewCard({
    required String id,

    /// Where it came from; `null` once that conversation is deleted.
    required String? conversationId,
    required UserInterest? interest,
    required String front,
    required String back,
    required CardSchedule schedule,
    required DateTime createdAt,
    DateTime? lastReviewedAt,
  }) = _ReviewCard;
}
