import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

part 'account_cubit.freezed.dart';
part 'account_state.dart';

/// The data kept on this device: clears the conversations, or everything on
/// logout.
class AccountCubit extends Cubit<AccountState> {
  AccountCubit({
    required UserRepository userRepository,
    required ConversationRepository conversationRepository,
    required StudyRepository studyRepository,
    required ReminderRepository reminderRepository,
    required PathRepository pathRepository,
    required DailyGoalRepository dailyGoalRepository,
    required TopicRepository topicRepository,
  }) : _userRepository = userRepository,
       _conversationRepository = conversationRepository,
       _studyRepository = studyRepository,
       _reminderRepository = reminderRepository,
       _pathRepository = pathRepository,
       _dailyGoalRepository = dailyGoalRepository,
       _topicRepository = topicRepository,
       super(const AccountState());

  final UserRepository _userRepository;
  final ConversationRepository _conversationRepository;
  final StudyRepository _studyRepository;
  final ReminderRepository _reminderRepository;
  final PathRepository _pathRepository;
  final DailyGoalRepository _dailyGoalRepository;
  final TopicRepository _topicRepository;
  StreamSubscription<int>? _countSubscription;

  void load() {
    _countSubscription ??= _conversationRepository.watchCount().listen(
      (count) => emit(state.copyWith(conversationCount: count)),
      onError: addError,
    );
  }

  /// Deletes every conversation; the profile stays.
  Future<void> clearHistory() async {
    if (state.isBusy) return;
    emit(state.copyWith(status: .clearingHistory));
    try {
      await _conversationRepository.clear();
      if (isClosed) return;
      emit(state.copyWith(status: .historyCleared));
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .clearHistoryFailed));
    }
  }

  /// Removes the conversations, then the profile: nothing of this user is
  /// left for whoever onboards next.
  Future<void> logout() async {
    if (state.isBusy) return;
    emit(state.copyWith(status: .loggingOut));
    try {
      // Conversations first: if that fails the user is still signed in,
      // instead of signed out with their history left behind.
      await _conversationRepository.clear();
      await _studyRepository.clear();
      await _pathRepository.clear();
      // After what refers to them, so nothing is left about a lost topic.
      await _topicRepository.clear();
      // Whoever onboards next opts in to reminders on their own.
      await _reminderRepository.clear();
      await _dailyGoalRepository.clear();
      await _userRepository.clear();
      if (isClosed) return;
      emit(state.copyWith(status: .loggedOut));
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(status: .logoutFailed));
    }
  }

  @override
  Future<void> close() async {
    await _countSubscription?.cancel();
    return super.close();
  }
}
