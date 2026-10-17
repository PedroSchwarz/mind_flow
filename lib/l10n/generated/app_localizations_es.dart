// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'AI App';

  @override
  String get homeTitle => 'Pregunta lo que quieras';

  @override
  String get questionLabel => 'Pregunta';

  @override
  String get questionHint => '¿Cuál es tu pregunta?';

  @override
  String get answerPlaceholder => 'Tu respuesta aparecerá aquí';

  @override
  String get generateAnswerTooltip => 'Generar respuesta';
}
