import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'explain_cubit.freezed.dart';
part 'explain_state.dart';

/// What was selected, and where.
typedef ExplainRequest = ({
  String phrase,

  /// The whole answer the phrase was selected in.
  String passage,
  String? conversationId,
  LearningLevel? level,
  UserInterest? interest,
});

/// Explains a selected phrase in its context, and can keep it as a review
/// card.
class ExplainCubit extends Cubit<ExplainState> {
  ExplainCubit({
    required ConversationRepository conversationRepository,
    required StudyRepository studyRepository,
  }) : _conversationRepository = conversationRepository,
       _studyRepository = studyRepository,
       super(const ExplainState(phrase: ''));

  /// Longer selections are cut: it's a phrase, not the whole answer.
  static const int maxPhraseLength = 200;

  final ConversationRepository _conversationRepository;
  final StudyRepository _studyRepository;
  ExplainRequest? _request;

  /// [selection] with its whitespace collapsed, cut to [maxPhraseLength].
  static String phraseOf(String selection) {
    final String phrase = selection.trim().replaceAll(RegExp(r'\s+'), ' ');
    return phrase.length <= maxPhraseLength
        ? phrase
        : '${phrase.substring(0, maxPhraseLength).trimRight()}…';
  }

  Future<void> start(ExplainRequest request) async {
    _request = request;
    emit(ExplainState(phrase: phraseOf(request.phrase)));
    try {
      final String explanation = await _conversationRepository.explain(
        state.phrase,
        passage: request.passage,
        level: request.level,
        interest: request.interest,
        onPartial: (partial) {
          if (!isClosed) emit(state.copyWith(explanation: partial));
        },
      );
      if (isClosed) return;
      emit(state.copyWith(explanation: explanation, isDone: true));
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(failure: e.failure));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(failure: .unknown));
    }
  }

  Future<void> retry() async {
    final ExplainRequest? request = _request;
    if (request == null) return;
    await start(request);
  }

  /// Keeps the phrase and its explanation as a review card, due right away.
  Future<void> saveCard() async {
    final ExplainRequest? request = _request;
    if (request == null || !state.canSaveCard) return;
    emit(state.copyWith(cardStatus: .saving));
    try {
      await _studyRepository.addCard(
        front: state.phrase,
        back: state.explanation,
        conversationId: request.conversationId,
        interest: request.interest,
      );
      if (isClosed) return;
      emit(state.copyWith(cardStatus: .saved));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(cardStatus: .failed));
    }
  }
}
