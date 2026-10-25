import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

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

  /// The thread shown in the answer section, if any.
  StreamSubscription<ConversationThread?>? _openThreadSubscription;
  String? _openConversationId;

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

  /// Puts [attachment] with the question, or takes it off with `null`.
  void attachmentChanged(Attachment? attachment) {
    emit(state.copyWith(attachment: attachment));
  }

  /// Asks [question] right away, about [interest]: a starter question
  /// tapped on an empty Home. The interest is selected first, so the answer
  /// is filed under it and the history follows.
  Future<void> ask(String question, {UserInterest? interest}) async {
    if (state.answer is AnswerLoading) return;
    _selectInterest(interest);
    emit(state.copyWith(question: question));
    await submit();
  }

  /// Shows a past conversation in the answer section: its latest exchange,
  /// updated as the thread grows (e.g. after replying in the thread page).
  void conversationChanged(Conversation selectedConversation) {
    if (state.answer is AnswerLoading) return;
    if (_isOpen(selectedConversation)) return;

    _closeThread();
    _openConversationId = selectedConversation.id;
    // Nothing is emitted until the thread is read: it takes milliseconds, and
    // showing the opening answer first would flash before the latest one.
    _openThreadSubscription = _conversationRepository
        .watchThread(selectedConversation.id)
        .listen(
          (thread) => emit(
            state.copyWith(
              // Deleted elsewhere: nothing left to show.
              answer: thread == null ? const .initial() : .history(thread),
            ),
          ),
          onError: addError,
        );
  }

  /// Removes [conversation] from the list right away (a dismissed row has to
  /// leave the tree before the stream catches up), then deletes it once the
  /// undo window passes.
  void deleteConversation(Conversation conversation) {
    final bool isOpen = _isOpen(conversation);
    if (isOpen) _closeThread();
    emit(
      state.copyWith(
        history: state.history?.where((c) => c.id != conversation.id).toList(),
        answer: isOpen ? const .initial() : state.answer,
      ),
    );
    _conversationRepository.deleteLater(conversation.id);
  }

  /// Brings back a conversation deleted moments ago: the history stream
  /// shows it again.
  void undoDelete(Conversation conversation) {
    _conversationRepository.undoDelete(conversation.id);
  }

  void onDismissAnswer() {
    emit(state.copyWith(answer: const .initial()));
  }

  void onDismissConversation() {
    _closeThread();
    emit(state.copyWith(answer: const .initial()));
  }

  bool _isOpen(Conversation conversation) =>
      _openConversationId == conversation.id;

  /// Stops following the thread in the answer section.
  void _closeThread() {
    unawaited(_openThreadSubscription?.cancel());
    _openThreadSubscription = null;
    _openConversationId = null;
  }

  Future<void> submit() async {
    if (!state.canSubmit) return;

    String question = state.question.trim();
    final Attachment? attachment = state.attachment;
    final UserInterest? interest = state.selectedInterest;
    // A new answer replaces the open conversation.
    _closeThread();
    emit(state.copyWith(answer: const .loading()));

    final String answer;
    try {
      // Sent on its own: what it's about is the question.
      if (attachment != null && question.isEmpty) {
        question = await _conversationRepository.nameAttachment(attachment);
      }
      answer = await _conversationRepository.generateAnswer(
        question,
        interest: interest,
        attachment: attachment,
        onPartial: (partial) {
          // Only while this answer is the one on screen.
          if (isClosed || state.answer is! AnswerLoading) return;
          emit(state.copyWith(answer: .loading(partial: partial)));
        },
      );
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      // The question stays in the field, so trying again is one tap.
      emit(state.copyWith(answer: .failure(e.failure)));
      return;
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(answer: const .failure(.unknown)));
      return;
    }

    if (isClosed) return;
    emit(
      state.copyWith(answer: .success(answer), question: '', attachment: null),
    );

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
    if (!_isShowing(answer, conversation: null)) return;
    emit(
      state.copyWith(
        answer: .success(
          answer,
          conversation: conversation,
          isWritingNotes: true,
        ),
      ),
    );

    // Study notes are a bonus: without them the answer is still complete.
    AnswerInsights? insights;
    try {
      insights = await _conversationRepository.addInsights(conversation.id);
    } on Exception catch (e, st) {
      addError(e, st);
    }

    if (isClosed) return;
    if (!_isShowing(answer, conversation: conversation)) return;
    emit(
      state.copyWith(
        answer: .success(
          answer,
          conversation: conversation,
          insights: insights,
        ),
      ),
    );
  }

  /// Whether the answer section still shows the new [answer], saved as
  /// [conversation] (`null`: not saved yet).
  bool _isShowing(String answer, {required Conversation? conversation}) {
    return switch (state.answer) {
      AnswerSuccess(
        answer: final String shown,
        conversation: final Conversation? saved,
      ) =>
        shown == answer && saved == conversation,
      _ => false,
    };
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _historySubscription?.cancel();
    await _openThreadSubscription?.cancel();
    return super.close();
  }
}
