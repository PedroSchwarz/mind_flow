import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/auth/data/exceptions/sign_in_exception.dart';
import 'package:mindflow/features/auth/data/models/auth_account.dart';
import 'package:mindflow/features/auth/data/repositories/auth_repository.dart';
import 'package:mindflow/features/auth/domain/enums/sign_in_method.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/reminders/data/repositories/reminder_repository.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';

part 'account_cubit.freezed.dart';
part 'account_state.dart';

/// The account and the data kept on this device: signs in, clears the
/// conversations, or everything on logout.
class AccountCubit extends Cubit<AccountState> {
  AccountCubit({
    required UserRepository userRepository,
    required AuthRepository authRepository,
    required ConversationRepository conversationRepository,
    required StudyRepository studyRepository,
    required ReminderRepository reminderRepository,
    required PathRepository pathRepository,
    required DailyGoalRepository dailyGoalRepository,
    required TopicRepository topicRepository,
  }) : _userRepository = userRepository,
       _authRepository = authRepository,
       _conversationRepository = conversationRepository,
       _studyRepository = studyRepository,
       _reminderRepository = reminderRepository,
       _pathRepository = pathRepository,
       _dailyGoalRepository = dailyGoalRepository,
       _topicRepository = topicRepository,
       super(AccountState(signInMethods: authRepository.methods));

  final UserRepository _userRepository;
  final AuthRepository _authRepository;
  final ConversationRepository _conversationRepository;
  final StudyRepository _studyRepository;
  final ReminderRepository _reminderRepository;
  final PathRepository _pathRepository;
  final DailyGoalRepository _dailyGoalRepository;
  final TopicRepository _topicRepository;
  StreamSubscription<int>? _countSubscription;
  StreamSubscription<AuthAccount?>? _accountSubscription;

  void load() {
    _countSubscription ??= _conversationRepository.watchCount().listen(
      (count) => emit(state.copyWith(conversationCount: count)),
      onError: addError,
    );
    _accountSubscription ??= _authRepository.account.listen(
      (account) => emit(state.copyWith(account: account)),
      onError: addError,
    );
  }

  /// Signs in with [method]; backing out of it changes nothing.
  Future<void> signIn(SignInMethod method) async {
    if (state.isBusy) return;
    emit(
      state.copyWith(
        status: .signingIn,
        signingInWith: method,
        signInFailure: null,
      ),
    );
    try {
      await _authRepository.signIn(method);
      if (isClosed) return;
      emit(state.copyWith(status: .idle, signingInWith: null));
    } on SignInException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(
        state.copyWith(
          status: .signInFailed,
          signingInWith: null,
          signInFailure: e.failure,
        ),
      );
    }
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
      // Whoever onboards next signs in with their own account.
      await _authRepository.signOut();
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
    await _accountSubscription?.cancel();
    return super.close();
  }
}
