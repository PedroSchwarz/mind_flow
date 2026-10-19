import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/enums/review_grade.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/features/study/presentation/review/bloc/review_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockStudyRepository extends Mock implements StudyRepository {}

void main() {
  final now = DateTime(2026, 3, 10, 9);

  ReviewCard card(String id, {required DateTime dueAt}) => ReviewCard(
    id: id,
    conversationId: null,
    interest: null,
    front: 'Front $id',
    back: 'Back $id',
    schedule: CardSchedule.initial(dueAt),
    createdAt: now,
  );

  final ReviewCard due = card('1', dueAt: now);
  final ReviewCard alsoDue = card('2', dueAt: now);
  final ReviewCard later = card('3', dueAt: now.add(const Duration(days: 2)));

  late _MockStudyRepository repository;
  late BehaviorSubject<List<ReviewCard>> cards;

  setUpAll(() {
    registerFallbackValue(due);
    registerFallbackValue(ReviewGrade.good);
  });

  setUp(() {
    repository = _MockStudyRepository();
    cards = BehaviorSubject.seeded([due, alsoDue, later]);
    when(() => repository.now()).thenReturn(now);
    when(() => repository.watchCards()).thenAnswer((_) => cards.stream);
    when(() => repository.review(any(), any())).thenAnswer((_) async {});
  });

  tearDown(() => cards.close());

  ReviewCubit build() => ReviewCubit(studyRepository: repository);

  test('due cards are the ones due now, soonest first', () {
    final state = ReviewState(cards: [due, alsoDue, later], now: now);

    expect(state.dueCards, [due, alsoDue]);
    expect(state.current, due);
    expect(state.nextDueAt, later.schedule.dueAt);
  });

  blocTest<ReviewCubit, ReviewState>(
    'grading reschedules the card and moves to the next one',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      cubit.reveal();
      await cubit.grade(ReviewGrade.good);
    },
    verify: (cubit) {
      expect(cubit.state.current, alsoDue);
      expect(cubit.state.isRevealed, isFalse);
      expect(cubit.state.reviewedCount, 1);
      expect(cubit.state.dueCards, [alsoDue]);
      verify(() => repository.review(due, ReviewGrade.good)).called(1);
    },
  );

  blocTest<ReviewCubit, ReviewState>(
    'cards can only be graded once their answer shows',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      await cubit.grade(ReviewGrade.easy);
    },
    verify: (_) => verifyNever(() => repository.review(any(), any())),
  );

  blocTest<ReviewCubit, ReviewState>(
    'refresh picks up cards that came due',
    build: build,
    act: (cubit) async {
      cubit.load();
      await Future<void>.delayed(Duration.zero);
      when(() => repository.now()).thenReturn(now.add(const Duration(days: 3)));
      cubit.refresh();
    },
    verify: (cubit) => expect(cubit.state.dueCards, [due, alsoDue, later]),
  );
}
