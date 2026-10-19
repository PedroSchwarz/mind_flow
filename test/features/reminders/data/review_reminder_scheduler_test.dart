import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/reminders/data/models/reminder_settings.dart';
import 'package:mindflow/features/reminders/data/notifications/review_notifications.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/reminders/data/review_reminder_scheduler.dart';
import 'package:mindflow/features/reminders/domain/review_reminder_plan.dart';
import 'package:mindflow/features/study/data/models/review_card.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/scheduling/card_schedule.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockReminderRepository extends Mock implements ReminderRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

class _MockReviewNotifications extends Mock implements ReviewNotifications {}

void main() {
  final now = DateTime(2026, 3, 10, 9);
  const enabled = ReminderSettings(isEnabled: true);

  late _MockReminderRepository reminderRepository;
  late _MockStudyRepository studyRepository;
  late _MockReviewNotifications notifications;
  late BehaviorSubject<ReminderSettings> settings;
  late BehaviorSubject<List<ReviewCard>> cards;
  late ReviewReminderScheduler scheduler;

  ReviewCard card(String id, DateTime dueAt, {String front = 'Q'}) =>
      ReviewCard(
        id: id,
        conversationId: null,
        interest: null,
        front: front,
        back: 'A',
        schedule: CardSchedule.initial(dueAt),
        createdAt: now,
      );

  setUp(() {
    reminderRepository = _MockReminderRepository();
    studyRepository = _MockStudyRepository();
    notifications = _MockReviewNotifications();
    settings = BehaviorSubject.seeded(enabled);
    cards = BehaviorSubject.seeded([card('1', now)]);
    when(() => reminderRepository.settings).thenAnswer((_) => settings.stream);
    when(() => studyRepository.watchCards()).thenAnswer((_) => cards.stream);
    when(
      () => notifications.schedule(
        any(),
        title: any(named: 'title'),
        body: any(named: 'body'),
      ),
    ).thenAnswer((_) async {});
    scheduler = ReviewReminderScheduler(
      reminderRepository: reminderRepository,
      studyRepository: studyRepository,
      notifications: notifications,
      localizations: () => lookupAppLocalizations(const Locale('en')),
      clock: () => now,
    );
  });

  tearDown(() async {
    await scheduler.dispose();
    await settings.close();
    await cards.close();
  });

  /// Every list of reminders handed to [ReviewNotifications.schedule].
  List<List<ReviewReminder>> scheduled() => verify(
    () => notifications.schedule(
      captureAny(),
      title: any(named: 'title'),
      body: any(named: 'body'),
    ),
  ).captured.cast<List<ReviewReminder>>();

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('schedules the planned reminders with localized text', () async {
    scheduler.start();
    await settle();

    final VerificationResult result = verify(
      () => notifications.schedule(
        captureAny(),
        title: captureAny(named: 'title'),
        body: captureAny(named: 'body'),
      ),
    );
    final [
      List<ReviewReminder> reminders,
      String title,
      String Function(int) body,
    ] = result.captured;
    expect(reminders, hasLength(7));
    expect(reminders.first, (at: DateTime(2026, 3, 10, 19), dueCount: 1));
    expect(title, 'Time to review');
    expect(body(3), '3 cards are ready. A quick review keeps them fresh.');
  });

  test('plans again when the cards are reviewed', () async {
    scheduler.start();
    await settle();

    cards.add([card('1', now.add(const Duration(days: 6)))]);
    await settle();

    final List<List<ReviewReminder>> plans = scheduled();
    expect(plans, hasLength(2));
    expect(plans.last.single.at, DateTime(2026, 3, 16, 19));
  });

  test('does not plan again when only card text changes', () async {
    scheduler.start();
    await settle();

    cards.add([card('1', now, front: 'Edited')]);
    await settle();

    expect(scheduled(), hasLength(1));
  });

  test('cancels everything when reminders are turned off', () async {
    scheduler.start();
    await settle();

    settings.add(enabled.copyWith(isEnabled: false));
    await settle();

    expect(scheduled().last, isEmpty);
  });

  test('keeps listening after a scheduling error', () async {
    var calls = 0;
    when(
      () => notifications.schedule(
        any(),
        title: any(named: 'title'),
        body: any(named: 'body'),
      ),
    ).thenAnswer((_) async {
      if (calls++ == 0) throw Exception('denied');
    });
    scheduler.start();
    await settle();

    settings.add(enabled.copyWith(hour: 8));
    await settle();

    expect(calls, 2);
  });
}
