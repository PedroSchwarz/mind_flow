import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:schemantic/schemantic.dart';

part 'path_plan.freezed.dart';
part 'path_plan.g.dart';

/// A learning path as the model plans it, before it's stored.
@freezed
abstract class PathPlan with _$PathPlan {
  // Steps as maps too, not objects, so it reads back from toJson.
  // Freezed passes it on to the generated class.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory PathPlan({
    required String title,
    required String summary,
    required List<PlannedStep> steps,

    /// A [PracticeLanguage.tag] when the goal is to speak a language.
    String? practiceLanguage,
  }) = _PathPlan;

  factory PathPlan.fromJson(Map<String, dynamic> json) =>
      _$PathPlanFromJson(json);

  /// What the model is asked to return: the same shape as
  /// `PathPlan.fromJson`.
  static final SchemanticType<PathPlan> schema = SchemanticType.from(
    jsonSchema: {
      'type': 'object',
      'properties': {
        'title': {
          'type': 'string',
          'description': 'The path, under 40 characters',
        },
        'summary': {
          'type': 'string',
          'description': 'What the learner gets out of it, in one sentence',
        },
        'steps': {
          'type': 'array',
          'description':
              'Lessons in order, each building on the ones before it',
          'items': {
            'type': 'object',
            'properties': {
              'title': {
                'type': 'string',
                'description': 'The lesson topic, under 40 characters',
              },
              'objective': {
                'type': 'string',
                'description':
                    'What the learner can do after it, in one sentence',
              },
            },
            'required': ['title', 'objective'],
          },
        },
        'practiceLanguage': {
          'type': 'string',
          'enum': [
            for (final language in PracticeLanguage.values) language.tag,
          ],
          'description':
              'Only when the goal is to understand and speak this language, '
              'so the learner practices hearing and saying it. Leave it out '
              "for anything else, including studying a language's history, "
              'literature or linguistics',
        },
      },
      'required': ['title', 'summary', 'steps'],
    },
    parse: (json) => PathPlan.fromJson(json as Map<String, dynamic>),
  );
}

@freezed
abstract class PlannedStep with _$PlannedStep {
  const factory PlannedStep({
    required String title,
    required String objective,
  }) = _PlannedStep;

  factory PlannedStep.fromJson(Map<String, dynamic> json) =>
      _$PlannedStepFromJson(json);
}
