import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/l10n/l10n.dart';

extension QuestionFailureMessage on QuestionFailure {
  String message(AppLocalizations l10n) {
    return switch (this) {
      .network => l10n.errorNetwork,
      .invalidApiKey => l10n.errorInvalidApiKey,
      .quotaExceeded => l10n.errorQuotaExceeded,
      .unavailable => l10n.errorUnavailable,
      .blocked => l10n.errorBlocked,
      .emptyAnswer => l10n.errorEmptyAnswer,
      .unknown => l10n.errorUnknown,
    };
  }
}
