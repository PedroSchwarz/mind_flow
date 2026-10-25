import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:mindflow/app/database/app_database.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/stores/conversations_store.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/paths/data/stores/paths_store.dart';
import 'package:mindflow/features/study/data/stores/study_store.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

void main() {
  late AppDatabase db;
  late Genkit genkit;
  late PathRepository repository;
  late ConversationsStore conversations;
  late DateTime now;

  /// Requests the fake model received, and the plan it answers with.
  late List<ModelRequest> requests;
  late Map<String, Object?> plan;

  const PathRequest request = (
    goal: ' Statistics ',
    interest: UserInterest.technology,
    level: LearningLevel.beginner,
    practiceLanguage: null,
  );

  Map<String, String> step(String title) => {
    'title': title,
    'objective': 'Use $title.',
  };

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
    // `Genkit` is a final class, so it can't be mocked: a real instance with
    // a fake model instead.
    genkit = Genkit(plugins: [RetryPlugin()], isDevEnv: false, promptDir: null);
    requests = [];
    plan = {
      'title': 'Statistics basics',
      'summary': 'From averages to tests.',
      'steps': [step('Averages'), step('Spread'), step('Distributions')],
    };
    genkit.defineModel(
      name: 'googleai/fake',
      fn: (request, context) async {
        requests.add(request);
        return ModelResponse(
          finishReason: FinishReason.stop,
          message: Message(
            role: Role.model,
            content: [TextPart(text: jsonEncode(plan))],
          ),
        );
      },
    );
    conversations = ConversationsStore(db);
    now = DateTime(2026, 3, 10);
    repository = PathRepository(
      genkit: genkit,
      store: PathsStore(db),
      model: 'fake',
      clock: () => now = now.add(const Duration(minutes: 1)),
    );
  });

  tearDown(() async {
    await db.close();
    await genkit.shutdown();
  });

  /// Saves lesson [id], as the thread page does once it's written.
  Future<void> saveLesson(String id) {
    return conversations.insert(
      Conversation(
        id: id,
        interest: UserInterest.technology,
        question: 'Q',
        answer: 'A',
        createdAt: now,
        level: LearningLevel.beginner,
      ),
    );
  }

  group('create', () {
    test('plans the path and stores it', () async {
      final LearningPath path = await repository.create(request);

      expect(path.goal, 'Statistics');
      expect(path.title, 'Statistics basics');
      expect(path.level, LearningLevel.beginner);
      expect(path.steps.map((s) => s.title), [
        'Averages',
        'Spread',
        'Distributions',
      ]);
      expect(await repository.watch(path.id).first, path);
    });

    test('asks for steps at the level, with the interest', () async {
      await repository.create(request);

      final String system = requests.single.messages.first.text;
      expect(system, contains(LearningLevel.beginner.audience));
      expect(system, contains('technology'));
      expect(requests.single.messages.last.text, 'Statistics');
    });

    test('keeps at most ${PathRepository.maxSteps} steps', () async {
      plan['steps'] = [for (var i = 0; i < 10; i++) step('S$i')];

      final LearningPath path = await repository.create(request);

      expect(path.steps, hasLength(PathRepository.maxSteps));
    });

    test('a goal to speak a language practices it', () async {
      plan['practiceLanguage'] = 'de-DE';

      final LearningPath path = await repository.create(request);

      expect(path.practiceLanguage, PracticeLanguage.german);
      expect(
        (await repository.watch(path.id).first)?.practiceLanguage,
        PracticeLanguage.german,
      );
      expect(
        repository.lessonFor(path, 0).practiceLanguage,
        PracticeLanguage.german,
      );
    });

    test('other goals practice no language', () async {
      final LearningPath path = await repository.create(request);

      expect(path.practiceLanguage, isNull);
      expect(repository.lessonFor(path, 0).practiceLanguage, isNull);
    });

    test('a language the learner picked is practiced, whatever the model '
        'says', () async {
      plan['practiceLanguage'] = 'fr-FR';

      final LearningPath path = await repository.create((
        goal: 'Learn to speak Deutsch',
        interest: null,
        level: LearningLevel.beginner,
        practiceLanguage: PracticeLanguage.german,
      ));

      expect(path.practiceLanguage, PracticeLanguage.german);
      expect(
        requests.single.messages.first.content.first.text,
        contains('The learner wants to speak de-DE'),
      );
    });

    test('an unknown language is left out', () async {
      plan['practiceLanguage'] = 'tlh';

      final LearningPath path = await repository.create(request);

      expect(path.practiceLanguage, isNull);
    });

    test('fails when too few steps come back', () async {
      plan['steps'] = [step('Averages'), step('  ')];

      await expectLater(
        repository.create(request),
        throwsA(
          isA<QuestionException>().having(
            (e) => e.failure,
            'failure',
            QuestionFailure.emptyAnswer,
          ),
        ),
      );
      expect(await repository.watchAll().first, isEmpty);
    });
  });

  test('the practice language can be changed and turned off', () async {
    final LearningPath path = await repository.create(request);

    await repository.setPracticeLanguage(path.id, PracticeLanguage.french);
    expect(
      (await repository.watch(path.id).first)?.practiceLanguage,
      PracticeLanguage.french,
    );

    await repository.setPracticeLanguage(path.id, null);
    expect((await repository.watch(path.id).first)?.practiceLanguage, isNull);
  });

  test("a step's lesson knows where it sits in the path", () async {
    final LearningPath path = await repository.create(request);

    final LessonRequest lesson = repository.lessonFor(path, 1);

    expect(lesson.topic, 'Spread');
    expect(lesson.level, LearningLevel.beginner);
    expect(lesson.interest, UserInterest.technology);
    expect(lesson.pathStepId, path.steps[1].id);
    expect(lesson.curriculum, contains('step 2 of 3'));
    expect(lesson.curriculum, contains('Earlier steps covered: Averages'));
    expect(lesson.curriculum, contains('Use Spread.'));
    expect(
      repository.lessonFor(path, 0).curriculum,
      contains('It is the first step.'),
    );
  });

  group('recordQuiz', () {
    late LearningPath path;

    setUp(() async {
      path = await repository.create(request);
      await saveLesson('c-1');
      await repository.linkLesson(path.steps.first.id, 'c-1');
    });

    Future<LearningPath> reread() async =>
        (await repository.watch(path.id).first)!;

    test('ignores lessons outside a path', () async {
      await saveLesson('c-other');

      expect(
        await repository.recordQuiz(
          conversationId: 'c-other',
          correctCount: 5,
          questionCount: 5,
        ),
        isNull,
      );
    });

    test('below the pass score keeps the best result only', () async {
      final PathStepOutcome? outcome = await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 3,
        questionCount: 5,
      );
      await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 1,
        questionCount: 5,
      );

      expect(outcome, (passed: false, nextStep: null, isPathComplete: false));
      final PathStep first = (await reread()).steps.first;
      expect(first.bestScore, 0.6);
      expect(first.isPassed, isFalse);
      expect((await reread()).statusOf(1), PathStepStatus.locked);
    });

    test('a first try with no correct answer scores zero', () async {
      final PathStepOutcome? outcome = await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 0,
        questionCount: 5,
      );

      expect(outcome?.passed, isFalse);
      expect((await reread()).steps.first.bestScore, 0);
    });

    test('passing unlocks the next step', () async {
      final PathStepOutcome? outcome = await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 4,
        questionCount: 5,
      );

      expect(outcome, (
        passed: true,
        nextStep: 'Spread',
        isPathComplete: false,
      ));
      final LearningPath updated = await reread();
      expect(updated.statusOf(0), PathStepStatus.passed);
      expect(updated.statusOf(1), PathStepStatus.available);
      expect(updated.currentIndex, 1);
    });

    test('a passed step stays passed after a worse retake', () async {
      await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 5,
        questionCount: 5,
      );
      final PathStepOutcome? retake = await repository.recordQuiz(
        conversationId: 'c-1',
        correctCount: 0,
        questionCount: 5,
      );

      expect(retake?.passed, isTrue);
      final PathStep first = (await reread()).steps.first;
      expect(first.isPassed, isTrue);
      expect(first.bestScore, 1);
    });

    test('passing the last step completes the path', () async {
      for (final (int index, PathStep step) in path.steps.indexed) {
        await saveLesson('l-$index');
        await repository.linkLesson(step.id, 'l-$index');
      }
      PathStepOutcome? outcome;
      for (var index = 0; index < path.steps.length; index++) {
        outcome = await repository.recordQuiz(
          conversationId: 'l-$index',
          correctCount: 5,
          questionCount: 5,
        );
      }

      expect(outcome, (passed: true, nextStep: null, isPathComplete: true));
      expect((await reread()).isComplete, isTrue);
    });
  });

  test('deleting a lesson frees its step and keeps the pass', () async {
    final LearningPath path = await repository.create(request);
    await saveLesson('c-1');
    await repository.linkLesson(path.steps.first.id, 'c-1');
    await repository.recordQuiz(
      conversationId: 'c-1',
      correctCount: 5,
      questionCount: 5,
    );

    await conversations.delete('c-1');

    final PathStep first = (await repository.watch(path.id).first)!.steps.first;
    expect(first.conversationId, isNull);
    expect(first.isPassed, isTrue);
  });

  test('delete removes the path with its steps', () async {
    final LearningPath path = await repository.create(request);

    await repository.delete(path.id);

    expect(await repository.watch(path.id).first, isNull);
    expect(await db.select(db.pathSteps).get(), isEmpty);
  });

  test('the list drops a deleted path, next to study watchers', () async {
    final LearningPath path = await repository.create(request);
    // Progress watches other tables; it must not swallow path changes.
    final StreamSubscription<void> study = StudyStore(
      db,
    ).watchLevelSignals().listen((_) {});
    await pumpEventQueue();
    final List<List<LearningPath>> lists = [];
    final StreamSubscription<void> sub = repository.watchAll().listen(
      lists.add,
    );
    await pumpEventQueue();

    await repository.delete(path.id);
    await pumpEventQueue();
    await sub.cancel();
    await study.cancel();

    expect(lists.map((l) => l.length), [1, 0]);
  });

  test('lists paths newest first', () async {
    final LearningPath first = await repository.create(request);
    final LearningPath second = await repository.create(request);

    expect((await repository.watchAll().first).map((p) => p.id), [
      second.id,
      first.id,
    ]);
  });
}
