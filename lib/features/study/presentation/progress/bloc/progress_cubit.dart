import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/study/data/models/study_progress.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';

part 'progress_cubit.freezed.dart';
part 'progress_state.dart';

/// Follows the learning progress and the daily goal it's measured against.
class ProgressCubit extends Cubit<ProgressState> {
  ProgressCubit({
    required StudyRepository studyRepository,
    required DailyGoalRepository dailyGoalRepository,
  }) : _studyRepository = studyRepository,
       _dailyGoalRepository = dailyGoalRepository,
       super(ProgressState(goal: dailyGoalRepository.currentGoal));

  final StudyRepository _studyRepository;
  final DailyGoalRepository _dailyGoalRepository;
  StreamSubscription<StudyProgress>? _progressSubscription;
  StreamSubscription<DailyGoal>? _goalSubscription;

  void load() {
    if (_progressSubscription != null) return;
    _progressSubscription = _studyRepository.watchProgress().listen(
      (progress) => emit(state.copyWith(progress: progress)),
      onError: addError,
    );
    _goalSubscription = _dailyGoalRepository.goal.listen(
      (goal) => emit(state.copyWith(goal: goal)),
      onError: addError,
    );
  }

  Future<void> setGoal(DailyGoal goal) async {
    try {
      await _dailyGoalRepository.save(goal);
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  @override
  Future<void> close() async {
    await _progressSubscription?.cancel();
    await _goalSubscription?.cancel();
    return super.close();
  }
}
