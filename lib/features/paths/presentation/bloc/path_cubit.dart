import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/lesson_request.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';

part 'path_cubit.freezed.dart';
part 'path_state.dart';

/// One learning path: plans it when it's new, then follows it while its
/// steps are passed.
class PathCubit extends Cubit<PathState> {
  PathCubit({required PathRepository pathRepository})
    : _pathRepository = pathRepository,
      super(const PathState());

  final PathRepository _pathRepository;
  StreamSubscription<LearningPath?>? _pathSubscription;
  PathRequest? _request;

  /// Follows path [id].
  void open(String id) {
    if (_pathSubscription != null) return;
    _pathSubscription = _pathRepository
        .watch(id)
        .listen(
          (path) => emit(state.copyWith(isLoaded: true, path: path)),
          onError: addError,
        );
  }

  /// Plans a path for [request], stores it and then follows it.
  Future<void> create(PathRequest request) async {
    if (_pathSubscription != null || state.isCreating) return;
    _request = request;
    emit(state.copyWith(isCreating: true, failure: null));
    try {
      final LearningPath path = await _pathRepository.create(request);
      if (isClosed) return;
      // Shown right away; the database then emits the same path.
      emit(state.copyWith(isCreating: false, isLoaded: true, path: path));
      open(path.id);
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isCreating: false, failure: e.failure));
    } on Exception catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(state.copyWith(isCreating: false, failure: .unknown));
    }
  }

  /// Plans the same path again after a failure.
  Future<void> retry() async {
    final PathRequest? request = _request;
    if (request == null) return;
    await create(request);
  }

  /// The lesson for step [index], told where it sits in the path.
  LessonRequest lessonFor(int index) =>
      _pathRepository.lessonFor(state.path!, index);

  /// Turns speaking practice on in [language], or off when it's `null`.
  /// Lessons already started keep theirs.
  Future<void> setPracticeLanguage(PracticeLanguage? language) async {
    final LearningPath? path = state.path;
    if (path == null) return;
    try {
      await _pathRepository.setPracticeLanguage(path.id, language);
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  Future<void> delete() async {
    final LearningPath? path = state.path;
    if (path == null) return;
    try {
      await _pathRepository.delete(path.id);
      if (isClosed) return;
      emit(state.copyWith(isDeleted: true));
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  @override
  Future<void> close() async {
    await _pathSubscription?.cancel();
    return super.close();
  }
}
