import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';

void main() {
  late Genkit genkit;
  late PronunciationRepository repository;
  late List<ModelRequest> requests;
  late Map<String, Object> reply;

  final recording = Uint8List.fromList([1, 2, 3]);

  setUp(() {
    // `Genkit` is a final class, so it can't be mocked: a real instance with
    // a fake model instead.
    genkit = Genkit(plugins: [RetryPlugin()], isDevEnv: false, promptDir: null);
    requests = [];
    reply = {
      'heard': ' Guten Morken ',
      'rating': 'close',
      'tips': ['The g in Morgen is hard.', ' ', 'b', 'c', 'd'],
    };
    genkit.defineModel(
      name: 'googleai/fake',
      fn: (request, context) async {
        requests.add(request);
        return ModelResponse(
          finishReason: FinishReason.stop,
          message: Message(
            role: Role.model,
            content: [TextPart(text: jsonEncode(reply))],
          ),
        );
      },
    );
    repository = PronunciationRepository(genkit: genkit, model: 'fake');
  });

  tearDown(() => genkit.shutdown());

  Future<PronunciationFeedback> check() => repository.check(
    phrase: ' Guten Morgen ',
    language: PracticeLanguage.german,
    recording: recording,
    explainIn: 'pt-BR',
  );

  test('sends the phrase with the recording', () async {
    await check();

    final List<Part> parts = requests.single.messages.last.content;
    expect(parts.first.text, 'Target phrase: Guten Morgen');
    final Media media = parts.last.media!;
    expect(media.contentType, 'audio/wav');
    expect(media.url, 'data:audio/wav;base64,${base64Encode(recording)}');
    final String system = requests.single.messages.first.text;
    expect(system, contains('Deutsch (de-DE)'));
    expect(system, contains('pt-BR'));
  });

  test('returns the rating with at most 3 tips, trimmed', () async {
    final PronunciationFeedback feedback = await check();

    expect(feedback.heard, 'Guten Morken');
    expect(feedback.rating, PronunciationRating.close);
    expect(feedback.tips, ['The g in Morgen is hard.', 'b', 'c']);
  });
}
