import 'dart:async';

import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
import 'package:ai_app/features/conversation/data/repositories/question_repository.dart';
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
    required ConversationRepository conversationRepository,
  }) : _userRepository = userRepository,
       _questionRepository = questionRepository,
       _conversationRepository = conversationRepository,
       super(
         HomeState(
           status: .initial,
           question: '',
           user: userRepository.currentUser,
         ),
       );

  final UserRepository _userRepository;
  final QuestionRepository _questionRepository;
  final ConversationRepository _conversationRepository;
  StreamSubscription<User?>? _userSubscription;
  StreamSubscription<List<Conversation>>? _historySubscription;

  void load() {
    if (_userSubscription != null) return;
    _userSubscription = _userRepository.user.listen(_onUserChanged);
    _watchHistory();
  }

  void _onUserChanged(User? user) {
    final UserInterest? selected = state.selectedInterest;
    // Drop the selection when the user no longer has that interest.
    final bool keepSelection =
        selected != null && (user?.interests.contains(selected) ?? false);

    if (selected == null || keepSelection) {
      emit(state.copyWith(user: user));
      return;
    }
    emit(state.copyWith(user: user, selectedInterest: null, history: null));
    _watchHistory();
  }

  /// Selecting the selected interest again clears the filter.
  void toggleInterest(UserInterest interest) {
    _selectInterest(state.selectedInterest == interest ? null : interest);
  }

  void clearInterest() => _selectInterest(null);

  void _selectInterest(UserInterest? interest) {
    if (interest == state.selectedInterest) return;
    // History goes back to "not loaded" so the previous filter's rows never
    // show under the new one.
    emit(state.copyWith(selectedInterest: interest, history: null));
    _watchHistory();
  }

  void _watchHistory() {
    unawaited(_historySubscription?.cancel());
    _historySubscription = _conversationRepository
        .watchRecent(interest: state.selectedInterest)
        .listen(
          (history) => emit(state.copyWith(history: history)),
          onError: addError,
        );
  }

  void questionChanged(String question) {
    emit(state.copyWith(question: question));
  }

  Future<void> submit() async {
    if (!state.canSubmit) return;

    final String question = state.question.trim();
    final UserInterest? interest = state.selectedInterest;
    emit(state.copyWith(status: .loading, failure: null));

    final String answer;
    try {
      answer = await _questionRepository.generateAnswer(
        question,
        interest: interest,
      );
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .failure, failure: e.failure));
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .failure, failure: QuestionFailure.unknown));
      return;
    }

    if (isClosed) return;
    emit(state.copyWith(status: .success, answer: answer));

    // The answer is already on screen; a failed save only loses the history
    // entry. The new row reaches the list through the history stream.
    try {
      await _conversationRepository.save(
        question: question,
        answer: answer,
        interest: interest,
      );
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _historySubscription?.cancel();
    return super.close();
  }
}
