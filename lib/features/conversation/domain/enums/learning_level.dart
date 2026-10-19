/// How deep a lesson goes. Quick questions on Home have none.
enum LearningLevel {
  beginner,
  student,
  expert;

  /// Who the model writes for, as a prompt phrase.
  String get audience => switch (this) {
    .beginner =>
      'a beginner: use plain words, explain any term you need, and avoid '
          'jargon',
    .student =>
      'a student with some background: introduce the proper terms and '
          'the reasoning behind them',
    .expert =>
      'an expert: be precise and technical, cover nuances and trade-offs, '
          'and skip the basics',
  };
}
