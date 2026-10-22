import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';

void main() {
  test('wav puts a 16-bit mono header before the samples', () {
    final pcm = Uint8List.fromList([1, 2, 3, 4]);

    final Uint8List wav = VoiceRecorder.wav(pcm, sampleRate: 16000);
    final data = ByteData.sublistView(wav);

    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(data.getUint32(4, Endian.little), 36 + 4);
    expect(String.fromCharCodes(wav.sublist(8, 16)), 'WAVEfmt ');
    expect(data.getUint16(22, Endian.little), 1);
    expect(data.getUint32(24, Endian.little), 16000);
    expect(data.getUint32(28, Endian.little), 32000);
    expect(data.getUint16(34, Endian.little), 16);
    expect(String.fromCharCodes(wav.sublist(36, 40)), 'data');
    expect(data.getUint32(40, Endian.little), 4);
    expect(wav.sublist(44), pcm);
  });
}
