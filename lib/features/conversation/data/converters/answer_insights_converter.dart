import 'dart:convert';

import 'package:ai_app/features/conversation/data/models/answer_insights.dart';
import 'package:drift/drift.dart';

/// Stores [AnswerInsights] as JSON text.
class AnswerInsightsConverter extends TypeConverter<AnswerInsights, String> {
  const AnswerInsightsConverter();

  @override
  AnswerInsights fromSql(String fromDb) =>
      AnswerInsights.fromJson(jsonDecode(fromDb) as Map<String, dynamic>);

  @override
  String toSql(AnswerInsights value) => jsonEncode(value.toJson());
}
