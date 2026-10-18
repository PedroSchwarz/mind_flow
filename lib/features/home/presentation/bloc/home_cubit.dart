import 'package:ai_app/features/onboarding/domain/enums/user_interest.dart';
import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_cubit.freezed.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required UserRepository userRepository,
    required QuestionRepository questionRepository,
  }) : _userRepository = userRepository,
       _questionRepository = questionRepository,
       super(
         const HomeState(status: .initial, question: '', selectedInsterest: {}),
       );

  final UserRepository _userRepository;
  final QuestionRepository _questionRepository;

  User? get user => _userRepository.currentUser;

  void toggleInterest(UserInterest interest) {
    final Set<UserInterest> interests = state.selectedInsterest;

    emit(
      state.copyWith(
        selectedInsterest: interests.contains(interest)
            ? interests.difference({interest})
            : interests.union({interest}),
      ),
    );
  }

  void clearInterests() {
    emit(state.copyWith(selectedInsterest: {}));
  }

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
