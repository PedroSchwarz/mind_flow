// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pronunciation_feedback.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PronunciationFeedback _$PronunciationFeedbackFromJson(
  Map<String, dynamic> json,
) => _PronunciationFeedback(
  heard: json['heard'] as String,
  rating: $enumDecode(_$PronunciationRatingEnumMap, json['rating']),
  tips: (json['tips'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$PronunciationFeedbackToJson(
  _PronunciationFeedback instance,
) => <String, dynamic>{
  'heard': instance.heard,
  'rating': _$PronunciationRatingEnumMap[instance.rating]!,
  'tips': instance.tips,
};

const _$PronunciationRatingEnumMap = {
  PronunciationRating.good: 'good',
  PronunciationRating.close: 'close',
  PronunciationRating.tryAgain: 'tryAgain',
};
