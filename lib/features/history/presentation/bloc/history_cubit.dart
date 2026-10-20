import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'history_cubit.freezed.dart';
part 'history_state.dart';

/// Every past conversation, filtered by interest like the home page.
class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({
    required UserRepository userRepository,
    required ConversationRepository conversationRepository,
  }) : _userRepository = userRepository,
       _conversationRepository = conversationRepository,
       super(HistoryState(user: userRepository.currentUser));

  final UserRepository _userRepository;
  final ConversationRepository _conversationRepository;
  StreamSubscription<User?>? _userSubscription;
  StreamSubscription<List<ConversationSummary>>? _conversationsSubscription;

  void load() {
    if (_userSubscription != null) return;
    _userSubscription = _userRepository.user.listen(_onUserChanged);
    _watchConversations();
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
    emit(
      state.copyWith(user: user, selectedInterest: null, conversations: null),
    );
    _watchConversations();
  }

  /// Selecting the selected interest again clears the filter.
  void toggleInterest(UserInterest interest) {
    _selectInterest(state.selectedInterest == interest ? null : interest);
  }

  void clearInterest() => _selectInterest(null);

  void _selectInterest(UserInterest? interest) {
    if (interest == state.selectedInterest) return;
    // Back to "not loaded" so the previous filter's rows never show under
    // the new one.
    emit(state.copyWith(selectedInterest: interest, conversations: null));
    _watchConversations();
  }

  void _watchConversations() {
    unawaited(_conversationsSubscription?.cancel());
    _conversationsSubscription = _conversationRepository
        .watchAll(interest: state.selectedInterest)
        .listen(
          (conversations) => emit(state.copyWith(conversations: conversations)),
          onError: addError,
        );
  }

  /// Removes the row right away (a dismissed row has to leave the tree
  /// before the stream catches up), then deletes it once the undo window
  /// passes.
  void delete(ConversationSummary summary) {
    final String id = summary.conversation.id;
    emit(
      state.copyWith(
        conversations: state.conversations
            ?.where((c) => c.conversation.id != id)
            .toList(),
      ),
    );
    _conversationRepository.deleteLater(id);
  }

  /// Brings back a conversation deleted moments ago: the list stream shows
  /// it again.
  void undoDelete(ConversationSummary summary) {
    _conversationRepository.undoDelete(summary.conversation.id);
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _conversationsSubscription?.cancel();
    return super.close();
  }
}
