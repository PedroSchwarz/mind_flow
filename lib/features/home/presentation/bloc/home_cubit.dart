import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required QuestionRepository questionRepository})
    : _questionRepository = questionRepository,
      super(const HomeState(status: .initial, question: ''));

  final QuestionRepository _questionRepository;

  void questionChanged(String question) {
    emit(state.copyWith(question: question));
  }

  Future<void> submit() async {
    if (!state.canSubmit) return;

    emit(state.copyWith(status: .loading, failure: null));

    try {
      final String answer = await _questionRepository.generateAnswer(
        state.question.trim(),
      );
      if (isClosed) return;
      emit(state.copyWith(status: .success, answer: answer));
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .failure, failure: e.failure));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .failure, failure: QuestionFailure.unknown));
    }
  }
}
