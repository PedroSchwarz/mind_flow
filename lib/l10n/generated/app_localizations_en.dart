// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AI App';

  @override
  String get homeTitle => 'Ask anything';

  @override
  String get questionLabel => 'Question';

  @override
  String get questionHint => 'What\'s your question?';

  @override
  String get answerPlaceholder => 'Your answer will be here';

  @override
  String get generateAnswerTooltip => 'Generate answer';
}
