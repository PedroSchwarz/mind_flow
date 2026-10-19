import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/enums/user_interest.dart';

part 'learn_cubit.freezed.dart';
part 'learn_state.dart';

/// The Learn tab: what the next lesson is about and at which level, and the
/// lessons taken so far. The lesson itself runs in the thread page.
class LearnCubit extends Cubit<LearnState> {
  LearnCubit({
    required UserRepository userRepository,
    required ConversationRepository conversationRepository,
  }) : _userRepository = userRepository,
       _conversationRepository = conversationRepository,
       super(LearnState(user: userRepository.currentUser, topic: ''));

  final UserRepository _userRepository;
  final ConversationRepository _conversationRepository;
  StreamSubscription<User?>? _userSubscription;
  StreamSubscription<List<ConversationSummary>>? _lessonsSubscription;

  void load() {
    if (_userSubscription != null) return;
    _userSubscription = _userRepository.user.listen(_onUserChanged);
    _watchLessons();
  }

  void _onUserChanged(User? user) {
    final UserInterest? interest = state.interest;
    // Drop the interest when the user no longer has it.
    final bool keepInterest =
        interest == null || (user?.interests.contains(interest) ?? false);
    emit(state.copyWith(user: user, interest: keepInterest ? interest : null));
  }

  void _watchLessons() {
    unawaited(_lessonsSubscription?.cancel());
    _lessonsSubscription = _conversationRepository.watchLessons().listen(
      (lessons) => emit(state.copyWith(lessons: lessons)),
      onError: addError,
    );
  }

  /// Selecting the selected interest again clears it.
  void toggleInterest(UserInterest interest) {
    emit(
      state.copyWith(interest: state.interest == interest ? null : interest),
    );
  }

  void levelChanged(LearningLevel level) {
    emit(state.copyWith(level: level));
  }

  void topicChanged(String topic) {
    emit(state.copyWith(topic: topic));
  }

  /// The page opened [LearnState.lesson]: the field is ready for the next
  /// one. Interest and level stay, for a series of lessons.
  void lessonStarted() {
    emit(state.copyWith(topic: ''));
  }

  /// Removes [lesson] from the list right away (a dismissed row has to leave
  /// the tree before the database stream catches up), then deletes it.
  Future<void> deleteLesson(ConversationSummary lesson) async {
    final String id = lesson.conversation.id;
    emit(
      state.copyWith(
        lessons: state.lessons?.where((l) => l.conversation.id != id).toList(),
      ),
    );

    try {
      await _conversationRepository.delete(id);
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      // Read the list again so the row comes back.
      _watchLessons();
    }
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _lessonsSubscription?.cancel();
    return super.close();
  }
}
