import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:mindflow/features/study/data/models/quiz.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';

part 'quiz_cubit.freezed.dart';
part 'quiz_state.dart';

/// A quiz on one conversation. Finishing it stores the score, turns the
/// questions into review cards and, for a learning path's lesson, can pass
/// the step.
class QuizCubit extends Cubit<QuizState> {
  QuizCubit({
    required ConversationRepository conversationRepository,
    required StudyRepository studyRepository,
    required PathRepository pathRepository,
  }) : _conversationRepository = conversationRepository,
       _studyRepository = studyRepository,
       _pathRepository = pathRepository,
       super(const .loading());

  final ConversationRepository _conversationRepository;
  final StudyRepository _studyRepository;
  final PathRepository _pathRepository;
  String? _conversationId;

  /// Writes a quiz on conversation [conversationId]; again (a new one) when
  /// called once more.
  Future<void> start(String conversationId) async {
    _conversationId = conversationId;
    emit(const .loading());
    try {
      final Quiz quiz = await _conversationRepository.generateQuiz(
        conversationId,
      );
      if (isClosed) return;
      emit(.answering(quiz: quiz, answers: const []));
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(.failure(e.failure));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(const .failure(.unknown));
    }
  }

  /// A new quiz on the same conversation.
  Future<void> retry() async {
    final String? conversationId = _conversationId;
    if (conversationId == null) return;
    await start(conversationId);
  }

  /// Picks option [index] of the current question; the first pick counts.
  void select(int index) {
    if (state case QuizAnswering(selected: null) && final answering) {
      emit(answering.copyWith(selected: index));
    }
  }

  /// Answers the current spoken question with how it was said: good or
  /// close picks the right option; try again misses it.
  void answerSpoken(PronunciationRating rating) {
    if (state case QuizAnswering(selected: null) && final answering
        when answering.question.isSpoken) {
      emit(
        answering.copyWith(
          selected: rating == .tryAgain
              ? missedSpoken
              : answering.question.correctIndex,
        ),
      );
    }
  }

  /// The learner can't speak now: this and the remaining spoken questions
  /// are answered by picking an option instead.
  void cantSpeak() {
    if (state case QuizAnswering(selected: null) && final answering) {
      final Quiz quiz = answering.quiz;
      emit(
        answering.copyWith(
          quiz: quiz.copyWith(
            questions: [
              for (final (int index, QuizQuestion question)
                  in quiz.questions.indexed)
                if (index < answering.index)
                  question
                else
                  question.copyWith(isSpoken: false),
            ],
          ),
        ),
      );
    }
  }

  /// Moves on once the current question is answered. After the last one the
  /// quiz is finished and stored.
  Future<void> next() async {
    if (state case QuizAnswering(
      :final quiz,
      :final answers,
      :final int selected,
    )) {
      final answered = <int>[...answers, selected];
      if (answered.length < quiz.questions.length) {
        emit(.answering(quiz: quiz, answers: answered));
        return;
      }

      final finished = QuizFinished(quiz: quiz, answers: answered);
      emit(finished);
      await _save(finished);
    }
  }

  /// The score shows either way; failing to store it only loses the cards
  /// and the progress.
  Future<void> _save(QuizFinished finished) async {
    final QuizFinished(:Quiz quiz, :List<int> answers) = finished;
    final String? conversationId = _conversationId;
    if (conversationId == null) return;
    try {
      final ConversationThread? thread = await _conversationRepository
          .watchThread(conversationId)
          .first;
      await _studyRepository.saveQuizResult(
        quiz: quiz,
        answers: answers,
        // Deleted meanwhile: the cards stay, without their source.
        conversationId: thread?.conversation.id,
        interest: thread?.conversation.interest,
        level: thread?.conversation.level,
      );
      final PathStepOutcome? outcome = await _pathRepository.recordQuiz(
        conversationId: conversationId,
        correctCount: finished.correctCount,
        questionCount: quiz.questions.length,
      );
      // Still on these results, not a retake.
      if (isClosed || outcome == null || state != finished) return;
      emit(finished.copyWith(pathOutcome: outcome));
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }
}
