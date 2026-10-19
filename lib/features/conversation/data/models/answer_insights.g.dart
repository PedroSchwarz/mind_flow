// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_insights.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AnswerInsights _$AnswerInsightsFromJson(Map<String, dynamic> json) =>
    _AnswerInsights(
      takeaways: (json['takeaways'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      followUps: (json['followUps'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      diagram: const LessonDiagramConverter().fromJson(
        json['diagram'] as Map<String, dynamic>?,
      ),
    );

Map<String, dynamic> _$AnswerInsightsToJson(_AnswerInsights instance) =>
    <String, dynamic>{
      'takeaways': instance.takeaways,
      'followUps': instance.followUps,
      'diagram': const LessonDiagramConverter().toJson(instance.diagram),
    };
