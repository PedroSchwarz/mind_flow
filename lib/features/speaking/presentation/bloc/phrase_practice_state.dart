part of 'phrase_practice_cubit.dart';

/// Where an attempt at the phrase stands.
enum PracticeStep { ready, recording, checking, rated }

@freezed
abstract class PhrasePracticeState with _$PhrasePracticeState {
  const factory PhrasePracticeState({
    @Default(PracticeStep.ready) PracticeStep step,

    /// The latest attempt's rating; kept while the next one is recorded.
    PronunciationFeedback? feedback,

    /// Why the latest attempt couldn't be rated; cleared by the next one.
    QuestionFailure? failure,

    /// The microphone was denied: recording needs it allowed in Settings.
    @Default(false) bool isMicrophoneDenied,

    /// The device has no voice for the language, so it can't read the
    /// phrase aloud.
    @Default(false) bool isVoiceMissing,
  }) = _PhrasePracticeState;
}
