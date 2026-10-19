import 'package:genkit/genkit.dart';
import 'package:http/http.dart' as http;

enum QuestionFailure {
  network,
  invalidApiKey,
  quotaExceeded,
  unavailable,
  blocked,
  emptyAnswer,
  unknown,
}

class QuestionException implements Exception {
  const QuestionException(this.failure, {this.cause});

  factory QuestionException.fromGenkit(GenkitException exception) {
    if (exception.underlyingException is http.ClientException) {
      return QuestionException(QuestionFailure.network, cause: exception);
    }

    final QuestionFailure failure = switch (exception.status) {
      StatusCodes.UNAUTHENTICATED ||
      StatusCodes.PERMISSION_DENIED => QuestionFailure.invalidApiKey,
      // Gemini answers an invalid key with 400 INVALID_ARGUMENT.
      StatusCodes.INVALID_ARGUMENT when exception.message.contains('API key') =>
        QuestionFailure.invalidApiKey,
      StatusCodes.RESOURCE_EXHAUSTED => QuestionFailure.quotaExceeded,
      StatusCodes.UNAVAILABLE ||
      StatusCodes.DEADLINE_EXCEEDED ||
      StatusCodes.INTERNAL => QuestionFailure.unavailable,
      _ => QuestionFailure.unknown,
    };

    return QuestionException(failure, cause: exception);
  }

  final QuestionFailure failure;
  final Object? cause;

  @override
  String toString() => 'QuestionException(${failure.name}): $cause';
}

/// Runs a model call, turning its errors into [QuestionException]s.
Future<T> guardModelCall<T>(Future<T> Function() request) async {
  try {
    return await request();
  } on GenkitException catch (e, st) {
    Error.throwWithStackTrace(QuestionException.fromGenkit(e), st);
  } on http.ClientException catch (e, st) {
    Error.throwWithStackTrace(
      QuestionException(QuestionFailure.network, cause: e),
      st,
    );
  }
}
