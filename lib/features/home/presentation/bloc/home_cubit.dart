import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required QuestionRepository questionRepository})
    : _questionRepository = questionRepository,
      super(const HomeState.initial());

  final QuestionRepository _questionRepository;

  Future<void> submit(String question) async {
    final String trimmed = question.trim();
    if (trimmed.isEmpty || state is HomeStateLoading) return;

    emit(const HomeState.loading());

    try {
      final String answer = await _questionRepository.generateAnswer(trimmed);
      if (isClosed) return;
      emit(HomeState.success(answer: answer));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(HomeState.failure(message: e.toString()));
    }
  }
}
