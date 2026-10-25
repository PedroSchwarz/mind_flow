import 'dart:math';

import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/models/path_plan.dart';
import 'package:mindflow/features/paths/data/stores/paths_store.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:uuid/uuid.dart';

/// What a new learning path is for. `practiceLanguage` is the language to
/// practice speaking when the learner picked one; otherwise the model
/// tells from the goal.
typedef PathRequest = ({
  String goal,
  UserInterest? interest,
  LearningLevel level,
  PracticeLanguage? practiceLanguage,
});

/// Learning paths: planned by Gemini, kept on the device, and moved along
/// by quizzes on each step's lesson.
class PathRepository {
  PathRepository({
    required Genkit genkit,
    required PathsStore store,
    required String model,
    Uuid uuid = const Uuid(),
    DateTime Function()? clock,
    TopicCatalog Function()? topics,
  }) : _genkit = genkit,
       _store = store,
       _model = model,
       _uuid = uuid,
       _clock = clock ?? DateTime.now,
       _topics = topics ?? (() => const TopicCatalog());

  /// Share of a quiz to get right to pass a step.
  static const double passScore = 0.7;
  static const int minSteps = 3;
  static const int maxSteps = 7;

  final Genkit _genkit;
  final PathsStore _store;
  final String _model;
  final Uuid _uuid;
  final DateTime Function() _clock;

  /// The current topics, to name the learner's own to the model.
  final TopicCatalog Function() _topics;

  /// Plans a path toward [request]'s goal and stores it.
  ///
  /// Throws a [QuestionException] when it can't be planned.
  Future<LearningPath> create(PathRequest request) async {
    final GenerateResponseHelper<PathPlan> response = await guardModelCall(
      () => _genkit.generate(
        model: googleAI.gemini(_model),
        system: _planPrompt(request),
        prompt: request.goal.trim(),
        outputSchema: PathPlan.schema,
        outputConstrained: true,
        use: [retry(maxRetries: 3)],
      ),
    );
    final PathPlan? plan = response.output;
    final List<PlannedStep> steps = [
      for (final PlannedStep step in plan?.steps ?? const <PlannedStep>[])
        if (step.title.trim().isNotEmpty) step,
    ].take(maxSteps).toList();
    if (plan == null || steps.length < minSteps) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }

    final path = LearningPath(
      id: _uuid.v4(),
      goal: request.goal.trim(),
      title: plan.title.trim().isEmpty
          ? request.goal.trim()
          : plan.title.trim(),
      summary: plan.summary.trim(),
      interest: request.interest,
      level: request.level,
      createdAt: _clock(),
      practiceLanguage:
          request.practiceLanguage ??
          PracticeLanguage.fromTag(plan.practiceLanguage),
      steps: [
        for (final PlannedStep step in steps)
          PathStep(
            id: _uuid.v4(),
            title: step.title.trim(),
            objective: step.objective.trim(),
          ),
      ],
    );
    await _store.insert(path);
    return path;
  }

  /// Every path, newest first, right away and after every change.
  Stream<List<LearningPath>> watchAll() => _store.watchAll();

  /// One path, right away and after every change; `null` once deleted.
  Stream<LearningPath?> watch(String id) => _store.watch(id);

  /// The lesson for step [index] of [path], told where it sits in the path.
  LessonRequest lessonFor(LearningPath path, int index) {
    final PathStep step = path.steps[index];
    final List<String> earlier = [
      for (final PathStep previous in path.steps.take(index)) previous.title,
    ];
    return LessonRequest(
      topic: step.title,
      interest: path.interest,
      level: path.level,
      pathStepId: step.id,
      practiceLanguage: path.practiceLanguage,
      curriculum:
          'This lesson is step ${index + 1} of ${path.steps.length} in the '
          'learning path "${path.title}" toward the goal "${path.goal}". '
          '${earlier.isEmpty ? 'It is the first step.' : 'Earlier steps covered: ${earlier.join('; ')}. Build on them without repeating them.'} '
          'By the end, the learner should be able to: ${step.objective} '
          'Stay within this step; later steps cover the rest.',
    );
  }

  /// Turns speaking practice on in [language] for lessons started from now
  /// on, or off when it's `null`.
  Future<void> setPracticeLanguage(String pathId, PracticeLanguage? language) {
    return _store.updatePracticeLanguage(pathId, language);
  }

  /// Ties step [stepId] to its lesson, once the lesson is saved.
  Future<void> linkLesson(String stepId, String conversationId) {
    return _store.linkLesson(stepId, conversationId);
  }

  /// Records a quiz on lesson [conversationId]: keeps the best score and
  /// passes the step at [passScore]. `null` when the lesson isn't part of a
  /// path.
  Future<PathStepOutcome?> recordQuiz({
    required String conversationId,
    required int correctCount,
    required int questionCount,
  }) async {
    final (LearningPath, int)? found = await _store.findByLesson(
      conversationId,
    );
    if (found == null || questionCount == 0) return null;
    final (LearningPath path, int index) = found;
    final PathStep step = path.steps[index];

    final double score = correctCount / questionCount;
    // A passed step stays passed, from the first time, even when a retake
    // scores lower.
    final DateTime? passedAt =
        step.passedAt ?? (score >= passScore ? _clock() : null);
    final passed = passedAt != null;
    await _store.updateResult(
      step.id,
      bestScore: max(score, step.bestScore ?? 0),
      passedAt: passedAt,
    );

    final List<PathStep> steps = [...path.steps]
      ..[index] = step.copyWith(passedAt: passedAt);
    final LearningPath updated = path.copyWith(steps: steps);
    return (
      passed: passed,
      nextStep: switch (updated.currentIndex) {
        final int next when passed => updated.steps[next].title,
        _ => null,
      },
      isPathComplete: updated.isComplete,
    );
  }

  Future<void> delete(String id) => _store.delete(id);

  /// Deletes every path.
  Future<void> clear() => _store.clear();

  String _planPrompt(PathRequest request) {
    final String topic = switch (request.interest) {
      final UserInterest interest =>
        ' The learner is interested in ${_topics().promptName(interest)}: '
            'draw examples from it where they fit.',
      null => '',
    };
    final String language = switch (request.practiceLanguage) {
      final PracticeLanguage language =>
        ' The learner wants to speak ${language.tag}: set it as the language '
            'to practice.',
      null => '',
    };
    return "You design learning paths. Break the learner's goal into "
        '$minSteps to $maxSteps lessons taken in order, from the foundations '
        'to applying them, for ${request.level.audience}. Each lesson '
        'builds on the ones before it and is small enough for one sitting. '
        'Give each a short title naming its topic and a one-sentence '
        'objective saying what the learner can do after it. Also give the '
        'path a short title and a one-sentence summary. When the goal is to '
        'speak a language, set the language to practice and plan lessons '
        'around everyday situations and phrases to say aloud.$language$topic '
        'Use the '
        'language of the goal.';
  }
}
