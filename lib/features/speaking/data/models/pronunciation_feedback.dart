import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:schemantic/schemantic.dart';

part 'pronunciation_feedback.freezed.dart';
part 'pronunciation_feedback.g.dart';

/// What the model made of one attempt at saying a phrase.
@freezed
abstract class PronunciationFeedback with _$PronunciationFeedback {
  const factory PronunciationFeedback({
    /// What the learner said, as the model heard it.
    required String heard,
    required PronunciationRating rating,

    /// The sounds to work on, one short sentence each; empty when it was
    /// good.
    required List<String> tips,
  }) = _PronunciationFeedback;

  factory PronunciationFeedback.fromJson(Map<String, dynamic> json) =>
      _$PronunciationFeedbackFromJson(json);

  /// What the model is asked to return: the same shape as
  /// `PronunciationFeedback.fromJson`.
  static final SchemanticType<PronunciationFeedback> schema =
      SchemanticType.from(
        jsonSchema: {
          'type': 'object',
          'properties': {
            'heard': {
              'type': 'string',
              'description':
                  'Exactly what the learner said, transcribed as heard, '
                  'mistakes included; empty when no speech was heard',
            },
            'rating': {
              'type': 'string',
              'enum': [
                for (final PronunciationRating rating
                    in PronunciationRating.values)
                  rating.name,
              ],
              'description':
                  'good: a native speaker would understand it easily. '
                  'close: understandable, with a sound or two off. '
                  'tryAgain: hard to understand, a different phrase, or no '
                  'speech',
            },
            'tips': {
              'type': 'array',
              'description':
                  'Up to 3 specific sounds or words to fix, each saying '
                  'what was heard and how to say it instead; empty when '
                  'the rating is good',
              'items': {'type': 'string'},
            },
          },
          'required': ['heard', 'rating', 'tips'],
        },
        parse: (json) =>
            PronunciationFeedback.fromJson(json as Map<String, dynamic>),
      );
}
