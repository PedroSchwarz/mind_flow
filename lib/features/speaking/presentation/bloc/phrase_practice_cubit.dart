import 'dart:async';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';

part 'phrase_practice_cubit.freezed.dart';
part 'phrase_practice_state.dart';

/// The phrase to practice, and the language (BCP 47) to explain in.
typedef PhrasePracticeRequest = ({
  String phrase,
  PracticeLanguage language,
  String explainIn,
});

/// One phrase in a language lesson: hear it, say it, and get told how
/// close it came.
class PhrasePracticeCubit extends Cubit<PhrasePracticeState> {
  PhrasePracticeCubit({
    required PhrasePracticeRequest request,
    required SpeechPlayer speechPlayer,
    required VoiceRecorder recorder,
    required PronunciationRepository pronunciationRepository,
  }) : _request = request,
       _speechPlayer = speechPlayer,
       _recorder = recorder,
       _pronunciationRepository = pronunciationRepository,
       super(const PhrasePracticeState());

  /// Longer than any phrase; past it the recording stops on its own, so a
  /// forgotten one doesn't run on.
  static const Duration maxRecording = Duration(seconds: 30);

  final PhrasePracticeRequest _request;
  final SpeechPlayer _speechPlayer;
  final VoiceRecorder _recorder;
  final PronunciationRepository _pronunciationRepository;
  Timer? _limit;

  /// Reads the phrase aloud.
  Future<void> listen() async {
    if (state.step == .recording) return;
    try {
      final bool spoken = await _speechPlayer.speak(
        _request.phrase,
        language: _request.language.tag,
      );
      if (isClosed || state.isVoiceMissing == !spoken) return;
      emit(state.copyWith(isVoiceMissing: !spoken));
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  /// Starts recording an attempt; while one is recording, stops it and has
  /// it rated.
  Future<void> toggleRecording() async {
    switch (state.step) {
      case .recording:
        await _finishRecording();
      case .ready || .rated:
        await _startRecording();
      case .checking:
        break;
    }
  }

  Future<void> _startRecording() async {
    try {
      if (!await _recorder.requestPermission()) {
        if (isClosed) return;
        emit(state.copyWith(isMicrophoneDenied: true));
        return;
      }
      // Its own voice would end up in the recording.
      await _speechPlayer.stop();
      await _recorder.start();
    } on Exception catch (e, st) {
      addError(e, st);
      return;
    }
    if (isClosed) {
      unawaited(_recorder.cancel());
      return;
    }
    _limit = Timer(maxRecording, () => unawaited(_finishRecording()));
    emit(
      state.copyWith(
        step: .recording,
        failure: null,
        isMicrophoneDenied: false,
      ),
    );
  }

  Future<void> _finishRecording() async {
    if (state.step != .recording) return;
    _limit?.cancel();
    final Uint8List? recording;
    try {
      recording = await _recorder.stop();
    } on Exception catch (e, st) {
      addError(e, st);
      if (!isClosed) emit(state.copyWith(step: _restingStep));
      return;
    }
    if (isClosed) return;
    if (recording == null) {
      emit(state.copyWith(step: _restingStep));
      return;
    }

    emit(state.copyWith(step: .checking));
    try {
      final PronunciationFeedback feedback = await _pronunciationRepository
          .check(
            phrase: _request.phrase,
            language: _request.language,
            recording: recording,
            explainIn: _request.explainIn,
          );
      if (isClosed) return;
      emit(state.copyWith(step: .rated, feedback: feedback));
    } on QuestionException catch (e, st) {
      addError(e, st);
      if (!isClosed) {
        emit(state.copyWith(step: _restingStep, failure: e.failure));
      }
    } on Exception catch (e, st) {
      addError(e, st);
      if (!isClosed) {
        emit(state.copyWith(step: _restingStep, failure: .unknown));
      }
    }
  }

  /// Back to the earlier rating, if there is one.
  PracticeStep get _restingStep => state.feedback == null ? .ready : .rated;

  @override
  Future<void> close() async {
    _limit?.cancel();
    await _recorder.dispose();
    await _speechPlayer.stop();
    return super.close();
  }
}
