// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'path_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PathPlan _$PathPlanFromJson(Map<String, dynamic> json) => _PathPlan(
  title: json['title'] as String,
  summary: json['summary'] as String,
  steps: (json['steps'] as List<dynamic>)
      .map((e) => PlannedStep.fromJson(e as Map<String, dynamic>))
      .toList(),
  practiceLanguage: json['practiceLanguage'] as String?,
);

Map<String, dynamic> _$PathPlanToJson(_PathPlan instance) => <String, dynamic>{
  'title': instance.title,
  'summary': instance.summary,
  'steps': instance.steps.map((e) => e.toJson()).toList(),
  'practiceLanguage': instance.practiceLanguage,
};

_PlannedStep _$PlannedStepFromJson(Map<String, dynamic> json) => _PlannedStep(
  title: json['title'] as String,
  objective: json['objective'] as String,
);

Map<String, dynamic> _$PlannedStepToJson(_PlannedStep instance) =>
    <String, dynamic>{'title': instance.title, 'objective': instance.objective};
