import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

/// Records the learner's voice into memory, never to disk: a recording is
/// sent once and then dropped.
class VoiceRecorder {
  VoiceRecorder({AudioRecorder? recorder})
    : _recorder = recorder ?? AudioRecorder();

  /// Enough for speech, and small: 16 kHz mono is about 32 KB a second.
  static const int sampleRate = 16000;

  final AudioRecorder _recorder;
  StreamSubscription<Uint8List>? _subscription;
  BytesBuilder? _samples;

  /// Asks for the microphone the first time; `false` when it's denied.
  Future<bool> requestPermission() => _recorder.hasPermission();

  Future<void> start() async {
    await cancel();
    final BytesBuilder samples = _samples = BytesBuilder(copy: false);
    final Stream<Uint8List> stream = await _recorder.startStream(
      const RecordConfig(
        encoder: .pcm16bits,
        sampleRate: sampleRate,
        numChannels: 1,
      ),
    );
    _subscription = stream.listen(samples.add);
  }

  /// The recording as WAV; `null` when nothing was recorded.
  Future<Uint8List?> stop() async {
    await _recorder.stop();
    await _subscription?.cancel();
    _subscription = null;
    final Uint8List? pcm = _samples?.takeBytes();
    _samples = null;
    if (pcm == null || pcm.isEmpty) return null;
    return wav(pcm, sampleRate: sampleRate);
  }

  /// Stops and drops the recording, if one is running.
  Future<void> cancel() async {
    await _subscription?.cancel();
    _subscription = null;
    _samples = null;
    if (await _recorder.isRecording()) await _recorder.cancel();
  }

  Future<void> dispose() async {
    await cancel();
    await _recorder.dispose();
  }

  /// [pcm] (16-bit little-endian mono) behind a WAV header.
  static Uint8List wav(Uint8List pcm, {required int sampleRate}) {
    const channels = 1;
    const bytesPerSample = 2;
    final header = ByteData(44)
      ..setUint32(0, 0x52494646) // "RIFF"
      ..setUint32(4, 36 + pcm.length, .little)
      ..setUint32(8, 0x57415645) // "WAVE"
      ..setUint32(12, 0x666d7420) // "fmt "
      ..setUint32(16, 16, .little)
      ..setUint16(20, 1, .little) // PCM
      ..setUint16(22, channels, .little)
      ..setUint32(24, sampleRate, .little)
      ..setUint32(28, sampleRate * channels * bytesPerSample, .little)
      ..setUint16(32, channels * bytesPerSample, .little)
      ..setUint16(34, bytesPerSample * 8, .little)
      ..setUint32(36, 0x64617461) // "data"
      ..setUint32(40, pcm.length, .little);
    return (BytesBuilder(copy: false)
          ..add(header.buffer.asUint8List())
          ..add(pcm))
        .takeBytes();
  }
}
