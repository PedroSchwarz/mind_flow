import 'dart:async';

import 'package:ai_app/features/conversation/data/exceptions/question_exception.dart';
import 'package:ai_app/features/conversation/data/models/conversation.dart';
import 'package:ai_app/features/conversation/data/repositories/conversation_repository.dart';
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
    required ConversationRepository conversationRepository,
  }) : _userRepository = userRepository,
       _conversationRepository = conversationRepository,
       super(
         HomeState(
           question: '',
           user: userRepository.currentUser,
           answer: const .initial(),
         ),
       );

  final UserRepository _userRepository;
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

  /// Shows a past conversation in the answer section.
  void conversationChanged(Conversation selectedConversation) {
    if (state.answer is AnswerLoading) return;
    emit(state.copyWith(answer: .history(selectedConversation)));
  }

  /// Removes [conversation] from the list right away (a dismissed row has to
  /// leave the tree before the database stream catches up), then deletes it.
  Future<void> deleteConversation(Conversation conversation) async {
    emit(
      state.copyWith(
        history: state.history?.where((c) => c.id != conversation.id).toList(),
        // Close it if it's the one open in the answer section.
        answer: state.answer == AnswerState.history(conversation)
            ? const .initial()
            : state.answer,
      ),
    );

    try {
      await _conversationRepository.delete(conversation.id);
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      // Read the history again so the row comes back.
      _watchHistory();
    }
  }

  void onDismissAnswer() {
    emit(state.copyWith(answer: const .initial()));
  }

  void onDismissConversation() {
    emit(state.copyWith(answer: const .initial()));
  }

  Future<void> submit() async {
    if (!state.canSubmit) return;

    final String question = state.question.trim();
    final UserInterest? interest = state.selectedInterest;
    emit(state.copyWith(answer: const .loading()));

    final String answer;
    try {
      answer = await _conversationRepository.generateAnswer(
        question,
        interest: interest,
      );
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(answer: .failure(e.failure), question: ''));
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(answer: const .failure(.unknown), question: ''));
      return;
    }

    if (isClosed) return;
    emit(state.copyWith(answer: .success(answer), question: ''));

    // The answer is already on screen; a failed save only loses the history
    // entry (and the way to continue it). The new row reaches the list
    // through the history stream.
    final Conversation conversation;
    try {
      conversation = await _conversationRepository.save(
        question: question,
        answer: answer,
        interest: interest,
      );
    } on Exception catch (e, st) {
      addError(e, st);
      return;
    }

    if (isClosed) return;
    // Only if that answer is still the one on screen.
    if (state.answer == AnswerState.success(answer)) {
      emit(
        state.copyWith(answer: .success(answer, conversation: conversation)),
      );
    }
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _historySubscription?.cancel();
    return super.close();
  }
}
