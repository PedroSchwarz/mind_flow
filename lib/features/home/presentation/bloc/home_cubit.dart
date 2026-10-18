import 'dart:async';

import 'package:ai_app/features/question/data/exceptions/question_exception.dart';
import 'package:ai_app/features/question/data/repositories/question_repository.dart';
import 'package:ai_app/features/user/data/models/user.dart';
import 'package:ai_app/features/user/data/repositories/user_repository.dart';
import 'package:ai_app/features/user/domain/enums/user_interest.dart';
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
         HomeState(
           status: .initial,
           question: '',
           user: userRepository.currentUser,
           selectedInterests: const {},
         ),
       );

  final UserRepository _userRepository;
  final QuestionRepository _questionRepository;
  late final StreamSubscription<User?> _userSubscription;

  void load() {
    _userSubscription = _userRepository.user.listen(_onUserChanged);
  }

  void _onUserChanged(User? user) {
    emit(
      state.copyWith(
        user: user,
        // Drop selections the user no longer has.
        selectedInterests: state.selectedInterests.intersection(
          user?.interests ?? const {},
        ),
      ),
    );
  }

  void toggleInterest(UserInterest interest) {
    final Set<UserInterest> interests = state.selectedInterests;

    emit(
      state.copyWith(
        selectedInterests: interests.contains(interest)
            ? interests.difference({interest})
            : interests.union({interest}),
      ),
    );
  }

  void clearInterests() {
    emit(state.copyWith(selectedInterests: const {}));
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
        interests: state.selectedInterests,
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

  @override
  Future<void> close() async {
    await _userSubscription.cancel();
    return super.close();
  }
}
