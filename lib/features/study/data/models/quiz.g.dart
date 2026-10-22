// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Quiz _$QuizFromJson(Map<String, dynamic> json) => _Quiz(
  questions: (json['questions'] as List<dynamic>)
      .map((e) => QuizQuestion.fromJson(e as Map<String, dynamic>))
      .toList(),
  practiceLanguage: $enumDecodeNullable(
    _$PracticeLanguageEnumMap,
    json['practiceLanguage'],
  ),
);

Map<String, dynamic> _$QuizToJson(_Quiz instance) => <String, dynamic>{
  'questions': instance.questions,
  'practiceLanguage': _$PracticeLanguageEnumMap[instance.practiceLanguage],
};

const _$PracticeLanguageEnumMap = {
  PracticeLanguage.english: 'english',
  PracticeLanguage.spanish: 'spanish',
  PracticeLanguage.portuguese: 'portuguese',
  PracticeLanguage.french: 'french',
  PracticeLanguage.german: 'german',
  PracticeLanguage.italian: 'italian',
  PracticeLanguage.dutch: 'dutch',
  PracticeLanguage.polish: 'polish',
  PracticeLanguage.swedish: 'swedish',
  PracticeLanguage.russian: 'russian',
  PracticeLanguage.turkish: 'turkish',
  PracticeLanguage.arabic: 'arabic',
  PracticeLanguage.hindi: 'hindi',
  PracticeLanguage.japanese: 'japanese',
  PracticeLanguage.korean: 'korean',
  PracticeLanguage.chinese: 'chinese',
};

_QuizQuestion _$QuizQuestionFromJson(Map<String, dynamic> json) =>
    _QuizQuestion(
      question: json['question'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      correctIndex: (json['correctIndex'] as num).toInt(),
      explanation: json['explanation'] as String,
      isSpoken: json['spoken'] as bool? ?? false,
    );

Map<String, dynamic> _$QuizQuestionToJson(_QuizQuestion instance) =>
    <String, dynamic>{
      'question': instance.question,
      'options': instance.options,
      'correctIndex': instance.correctIndex,
      'explanation': instance.explanation,
      'spoken': instance.isSpoken,
    };
