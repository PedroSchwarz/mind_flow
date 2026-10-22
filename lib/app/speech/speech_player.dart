import 'package:flutter_tts/flutter_tts.dart';

/// Reads text aloud with the device's own voices: offline and free.
class SpeechPlayer {
  SpeechPlayer({FlutterTts? tts}) : _tts = tts ?? FlutterTts();

  /// A little under the normal 0.5, so a learner can follow each sound.
  static const double learnerRate = 0.42;

  final FlutterTts _tts;
  bool _isReady = false;

  /// Reads [text] in the language tagged [language] (BCP 47), cutting off
  /// whatever was playing.
  ///
  /// Returns `false` without a sound when the device has no voice for it.
  Future<bool> speak(String text, {required String language}) async {
    await _prepare();
    if (await _tts.isLanguageAvailable(language) != true) return false;
    await _tts.stop();
    await _tts.setLanguage(language);
    await _tts.speak(text);
    return true;
  }

  Future<void> stop() => _tts.stop();

  Future<void> _prepare() async {
    // Playback, not ambient: a learner who taps a phrase expects to hear it
    // even with the silent switch on. Every time: recording switches the
    // session to play-and-record, which would leave this on the earpiece.
    await _tts.setIosAudioCategory(.playback, [
      .duckOthers,
      .interruptSpokenAudioAndMixWithOthers,
    ]);
    if (_isReady) return;
    await _tts.setSpeechRate(learnerRate);
    _isReady = true;
  }
}
