import 'dart:convert';
import 'dart:typed_data';

import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';

/// Listens to the learner saying a phrase, with Gemini, and says how close
/// it came. Recordings are sent once and never kept.
class PronunciationRepository {
  PronunciationRepository({required Genkit genkit, required String model})
    : _genkit = genkit,
      _model = model;

  static const int maxTips = 3;

  final Genkit _genkit;
  final String _model;

  /// Rates [recording] (WAV) as an attempt at [phrase] in [language], with
  /// tips written in the language tagged [explainIn] (BCP 47).
  ///
  /// Throws a [QuestionException] when it can't be rated.
  Future<PronunciationFeedback> check({
    required String phrase,
    required PracticeLanguage language,
    required Uint8List recording,
    required String explainIn,
  }) async {
    final GenerateResponseHelper<PronunciationFeedback> response =
        await guardModelCall(
          () => _genkit.generate(
            model: googleAI.gemini(_model),
            system: _prompt(language, explainIn),
            promptParts: [
              TextPart(text: 'Target phrase: ${phrase.trim()}'),
              MediaPart(
                media: Media(
                  contentType: 'audio/wav',
                  url: 'data:audio/wav;base64,${base64Encode(recording)}',
                ),
              ),
            ],
            outputSchema: PronunciationFeedback.schema,
            outputConstrained: true,
            use: [retry(maxRetries: 3)],
          ),
        );
    final PronunciationFeedback? feedback = response.output;
    if (feedback == null) {
      throw const QuestionException(QuestionFailure.emptyAnswer);
    }
    return feedback.copyWith(
      heard: feedback.heard.trim(),
      tips: [
        for (final String tip in feedback.tips)
          if (tip.trim().isNotEmpty) tip.trim(),
      ].take(maxTips).toList(),
    );
  }

  static String _prompt(PracticeLanguage language, String explainIn) {
    return 'You are a friendly but honest pronunciation coach. The learner '
        'is practicing ${language.nativeName} (${language.tag}) and recorded '
        'themselves saying the target phrase. First transcribe what they '
        'actually said, sound by sound: never correct it toward the target, '
        'so a vowel or consonant from another language shows in the '
        'spelling. Then compare each sound with how a native speaker says '
        'it, listening for vowels, consonants, stress and endings: good '
        'means every sound is right, close means it is understandable but '
        'some sounds are off, tryAgain means it is hard to understand or '
        'a different phrase. Only flag a sound you clearly heard wrong: '
        'when unsure, give the learner the benefit of the doubt, since '
        'telling them a right sound is wrong does more harm than missing a '
        'small slip. For each sound to fix, name the word, what it '
        'sounded like and how to say it, comparing it with a familiar sound '
        'where it helps. Write the tips in the language with the tag '
        '$explainIn, quoting ${language.nativeName} words as they are.';
  }
}
