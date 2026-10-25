import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/data/models/conversation_summary.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/level/level_recommendation.dart';
import 'package:mindflow/features/user/data/models/user.dart';
import 'package:mindflow/features/user/data/repositories/user_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';

part 'learn_cubit.freezed.dart';
part 'learn_state.dart';

/// The Learn tab: what the next lesson is about and at which level, and the
/// lessons taken so far. The lesson itself runs in the thread page.
///
/// The level follows the suggestion from past quizzes on the selected
/// interest, until the learner picks one.
class LearnCubit extends Cubit<LearnState> {
  LearnCubit({
    required UserRepository userRepository,
    required ConversationRepository conversationRepository,
    required StudyRepository studyRepository,
    required PathRepository pathRepository,
  }) : _userRepository = userRepository,
       _conversationRepository = conversationRepository,
       _studyRepository = studyRepository,
       _pathRepository = pathRepository,
       super(LearnState(user: userRepository.currentUser, topic: ''));

  final UserRepository _userRepository;
  final ConversationRepository _conversationRepository;
  final StudyRepository _studyRepository;
  final PathRepository _pathRepository;
  StreamSubscription<User?>? _userSubscription;
  StreamSubscription<List<ConversationSummary>>? _lessonsSubscription;
  StreamSubscription<LevelRecommendation?>? _recommendationSubscription;
  StreamSubscription<List<LearningPath>>? _pathsSubscription;

  void load() {
    if (_userSubscription != null) return;
    _userSubscription = _userRepository.user.listen(_onUserChanged);
    _watchLessons();
    _watchRecommendation();
    _pathsSubscription = _pathRepository.watchAll().listen(
      (paths) => emit(state.copyWith(paths: paths)),
      onError: addError,
    );
  }

  void _onUserChanged(User? user) {
    final UserInterest? interest = state.interest;
    // Drop the interest when the user no longer has it.
    final bool keepInterest =
        interest == null || (user?.interests.contains(interest) ?? false);
    emit(state.copyWith(user: user, interest: keepInterest ? interest : null));
    if (!keepInterest) _watchRecommendation();
  }

  void _watchLessons() {
    unawaited(_lessonsSubscription?.cancel());
    _lessonsSubscription = _conversationRepository.watchLessons().listen(
      (lessons) => emit(state.copyWith(lessons: lessons)),
      onError: addError,
    );
  }

  /// Follows the suggestion for the selected interest: each one has its own
  /// quizzes.
  void _watchRecommendation() {
    unawaited(_recommendationSubscription?.cancel());
    _recommendationSubscription = _studyRepository
        .watchLevelRecommendation(interest: state.interest)
        .listen(_onRecommendation, onError: addError);
  }

  void _onRecommendation(LevelRecommendation? recommendation) {
    emit(
      state.copyWith(
        recommendation: recommendation,
        level: state.isLevelChosen
            ? state.level
            : recommendation?.level ?? LearnState.defaultLevel,
      ),
    );
  }

  /// Selecting the selected interest again clears it.
  void toggleInterest(UserInterest interest) {
    emit(
      state.copyWith(interest: state.interest == interest ? null : interest),
    );
    _watchRecommendation();
  }

  /// The learner's own pick: suggestions no longer change it.
  void levelChanged(LearningLevel level) {
    emit(state.copyWith(level: level, isLevelChosen: true));
  }

  /// Goes back to following the suggestion.
  void useRecommendedLevel() {
    final LevelRecommendation? recommendation = state.recommendation;
    if (recommendation == null) return;
    emit(state.copyWith(level: recommendation.level, isLevelChosen: false));
  }

  void topicChanged(String topic) {
    emit(state.copyWith(topic: topic));
  }

  /// The page opened [LearnState.lesson] or planned [LearnState.path]: the
  /// field is ready for the next one. Interest and level stay, for a series
  /// of lessons.
  void lessonStarted() {
    emit(state.copyWith(topic: '', attachment: null));
  }

  /// Puts [attachment] with the topic, or takes it off with `null`.
  void attachmentChanged(Attachment? attachment) {
    emit(state.copyWith(attachment: attachment));
  }

  /// Removes [lesson] from the list right away (a dismissed row has to leave
  /// the tree before the stream catches up), then deletes it once the undo
  /// window passes.
  void deleteLesson(ConversationSummary lesson) {
    final String id = lesson.conversation.id;
    emit(
      state.copyWith(
        lessons: state.lessons?.where((l) => l.conversation.id != id).toList(),
      ),
    );
    _conversationRepository.deleteLater(id);
  }

  /// Brings back a lesson deleted moments ago: the lessons stream shows it
  /// again.
  void undoDeleteLesson(ConversationSummary lesson) {
    _conversationRepository.undoDelete(lesson.conversation.id);
  }

  @override
  Future<void> close() async {
    await _userSubscription?.cancel();
    await _lessonsSubscription?.cancel();
    await _recommendationSubscription?.cancel();
    await _pathsSubscription?.cancel();
    return super.close();
  }
}
