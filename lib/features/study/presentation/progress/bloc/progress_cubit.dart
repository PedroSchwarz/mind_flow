import 'dart:async';

import 'package:ai_app/features/study/data/models/study_progress.dart';
import 'package:ai_app/features/study/data/repositories/study_repository.dart';
import 'package:bloc/bloc.dart';

/// Follows the learning progress; `null` until it's first read.
class ProgressCubit extends Cubit<StudyProgress?> {
  ProgressCubit({required StudyRepository studyRepository})
    : _studyRepository = studyRepository,
      super(null);

  final StudyRepository _studyRepository;
  StreamSubscription<StudyProgress>? _progressSubscription;

  void load() {
    if (_progressSubscription != null) return;
    _progressSubscription = _studyRepository.watchProgress().listen(
      emit,
      onError: addError,
    );
  }

  @override
  Future<void> close() async {
    await _progressSubscription?.cancel();
    return super.close();
  }
}
