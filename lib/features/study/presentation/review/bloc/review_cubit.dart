import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';

part 'review_cubit.freezed.dart';
part 'review_state.dart';

/// The Review tab: due cards one at a time, each graded by how well it was
/// remembered, which schedules when it comes back.
class ReviewCubit extends Cubit<ReviewState> {
  ReviewCubit({required StudyRepository studyRepository})
    : _studyRepository = studyRepository,
      super(ReviewState(cards: null, now: studyRepository.now()));

  final StudyRepository _studyRepository;
  StreamSubscription<List<ReviewCard>>? _cardsSubscription;

  void load() {
    if (_cardsSubscription != null) return;
    _cardsSubscription = _studyRepository.watchCards().listen(
      (cards) =>
          emit(state.copyWith(cards: cards, now: _studyRepository.now())),
      onError: addError,
    );
  }

  /// Picks up cards that came due since (e.g. when the app is resumed).
  void refresh() {
    emit(state.copyWith(now: _studyRepository.now()));
  }

  void reveal() {
    if (state.current == null) return;
    emit(state.copyWith(isRevealed: true));
  }

  /// Schedules the current card from [grade] and moves to the next one.
  Future<void> grade(ReviewGrade grade) async {
    final ReviewCard? card = state.current;
    if (card == null || !state.isRevealed) return;

    final DateTime now = _studyRepository.now();
    // Rescheduled here right away, so the next card shows without waiting
    // for the database; its stream then emits the same schedule.
    emit(
      state.copyWith(
        cards: [
          for (final ReviewCard other in state.cards!)
            if (other.id == card.id)
              other.copyWith(
                schedule: other.schedule.next(grade, now),
                lastReviewedAt: now,
              )
            else
              other,
        ],
        now: now,
        isRevealed: false,
        reviewedCount: state.reviewedCount + 1,
      ),
    );

    try {
      await _studyRepository.review(card, grade);
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  @override
  Future<void> close() async {
    await _cardsSubscription?.cancel();
    return super.close();
  }
}
