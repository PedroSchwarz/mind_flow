import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:schemantic/schemantic.dart';

part 'quiz.freezed.dart';
part 'quiz.g.dart';

/// Multiple-choice questions about a conversation.
@freezed
abstract class Quiz with _$Quiz {
  const factory Quiz({
    required List<QuizQuestion> questions,

    /// For a lesson practicing a language: spoken questions are answered in
    /// it. Set after the model answers; it isn't asked for.
    PracticeLanguage? practiceLanguage,
  }) = _Quiz;

  factory Quiz.fromJson(Map<String, dynamic> json) => _$QuizFromJson(json);

  /// What the model is asked to return: the same shape as `Quiz.fromJson`.
  static final SchemanticType<Quiz> schema = SchemanticType.from(
    jsonSchema: {
      'type': 'object',
      'properties': {
        'questions': {
          'type': 'array',
          'items': {
            'type': 'object',
            'properties': {
              'question': {'type': 'string'},
              'options': {
                'type': 'array',
                'description': 'Four possible answers, one of them correct',
                'items': {'type': 'string'},
              },
              'correctIndex': {
                'type': 'integer',
                'description': 'Index of the correct answer in options',
              },
              'explanation': {
                'type': 'string',
                'description': 'Why that answer is correct, in one sentence',
              },
              'spoken': {
                'type': 'boolean',
                'description':
                    'Answered by saying the correct option aloud instead of '
                    'picking it; only when asked for',
              },
            },
            'required': ['question', 'options', 'correctIndex', 'explanation'],
          },
        },
      },
      'required': ['questions'],
    },
    parse: (json) => Quiz.fromJson(json as Map<String, dynamic>),
  );
}

@freezed
abstract class QuizQuestion with _$QuizQuestion {
  const factory QuizQuestion({
    required String question,
    required List<String> options,
    required int correctIndex,
    required String explanation,

    /// Answered by saying [correctAnswer] aloud; the options stay for when
    /// the learner can't speak.
    // Freezed passes it on to the generated class.
    // ignore: invalid_annotation_target
    @JsonKey(name: 'spoken') @Default(false) bool isSpoken,
  }) = _QuizQuestion;

  factory QuizQuestion.fromJson(Map<String, dynamic> json) =>
      _$QuizQuestionFromJson(json);

  const QuizQuestion._();

  String get correctAnswer => options[correctIndex];

  /// At least two distinct options and a correct one among them.
  bool get isValid =>
      question.trim().isNotEmpty &&
      options.length >= 2 &&
      options.toSet().length == options.length &&
      correctIndex >= 0 &&
      correctIndex < options.length;
}
