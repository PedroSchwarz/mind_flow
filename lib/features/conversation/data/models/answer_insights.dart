import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:schemantic/schemantic.dart';

part 'answer_insights.freezed.dart';
part 'answer_insights.g.dart';

/// Study notes for one answer: what to remember, what to ask next and,
/// when the answer has a structure worth seeing, a diagram of it.
@freezed
abstract class AnswerInsights with _$AnswerInsights {
  const factory AnswerInsights({
    required List<String> takeaways,
    required List<String> followUps,

    /// `null` when the answer has no process, cycle or breakdown to draw.
    @LessonDiagramConverter() LessonDiagram? diagram,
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
        'diagram': {
          'type': 'object',
          'description':
              'Only when the answer describes a process, a cycle or a '
              'breakdown into parts; omit it otherwise',
          'properties': {
            'kind': {
              'type': 'string',
              'enum': ['flow', 'cycle', 'hierarchy'],
              'description':
                  'flow: steps in order, possibly branching at decisions. '
                  'cycle: steps that repeat. hierarchy: a whole and its '
                  'parts',
            },
            'title': {
              'type': 'string',
              'description': 'What the diagram shows, under 40 characters',
            },
            'nodes': {
              'type': 'array',
              'description':
                  '3 to 8 nodes, in reading order. At most 3 nodes may sit '
                  'side by side on the same level',
              'items': {
                'type': 'object',
                'properties': {
                  'id': {'type': 'string'},
                  'label': {'type': 'string', 'description': 'At most 4 words'},
                  'kind': {
                    'type': 'string',
                    'enum': ['step', 'decision', 'terminal'],
                    'description':
                        'decision: a question that branches. terminal: a '
                        'start or end point. step: anything else',
                  },
                },
                'required': ['id', 'label', 'kind'],
              },
            },
            'edges': {
              'type': 'array',
              'description':
                  'Arrows between node ids. For a hierarchy, from parent to '
                  'child. A cycle can leave this empty',
              'items': {
                'type': 'object',
                'properties': {
                  'from': {'type': 'string'},
                  'to': {'type': 'string'},
                  'label': {
                    'type': 'string',
                    'description':
                        'Only when it adds meaning, like the answer to a '
                        'decision; 1 or 2 words',
                  },
                },
                'required': ['from', 'to'],
              },
            },
          },
          'required': ['kind', 'title', 'nodes', 'edges'],
        },
      },
      'required': ['takeaways', 'followUps'],
    },
    parse: (json) => AnswerInsights.fromJson(json as Map<String, dynamic>),
  );
}
