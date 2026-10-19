import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:schemantic/schemantic.dart';

part 'answer_insights.freezed.dart';
part 'answer_insights.g.dart';

/// Study notes for one answer: what to remember and what to ask next.
@freezed
abstract class AnswerInsights with _$AnswerInsights {
  const factory AnswerInsights({
    required List<String> takeaways,
    required List<String> followUps,
  }) = _AnswerInsights;

  factory AnswerInsights.fromJson(Map<String, dynamic> json) =>
      _$AnswerInsightsFromJson(json);

  /// What the model is asked to return: the same shape as
  /// `AnswerInsights.fromJson`.
  static final SchemanticType<AnswerInsights> schema = SchemanticType.from(
    jsonSchema: {
      'type': 'object',
      'properties': {
        'takeaways': {
          'type': 'array',
          'description': 'The key points to remember, one short sentence each',
          'items': {'type': 'string'},
        },
        'followUps': {
          'type': 'array',
          'description': 'Questions the learner could ask next',
          'items': {'type': 'string'},
        },
      },
      'required': ['takeaways', 'followUps'],
    },
    parse: (json) => AnswerInsights.fromJson(json as Map<String, dynamic>),
  );
}
