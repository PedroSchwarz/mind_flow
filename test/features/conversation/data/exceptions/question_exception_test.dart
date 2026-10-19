import 'package:flutter_test/flutter_test.dart';
import 'package:genkit/genkit.dart';
import 'package:http/http.dart' as http;
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';

void main() {
  group('QuestionException.fromGenkit', () {
    QuestionFailure failureFor(
      StatusCodes status, {
      String message = 'error',
      Object? underlyingException,
    }) {
      return QuestionException.fromGenkit(
        GenkitException(
          message,
          status: status,
          underlyingException: underlyingException,
        ),
      ).failure;
    }

    test('maps auth errors to invalidApiKey', () {
      expect(
        failureFor(StatusCodes.UNAUTHENTICATED),
        QuestionFailure.invalidApiKey,
      );
      expect(
        failureFor(StatusCodes.PERMISSION_DENIED),
        QuestionFailure.invalidApiKey,
      );
    });

    test('maps an invalid argument about the API key to invalidApiKey', () {
      expect(
        failureFor(
          StatusCodes.INVALID_ARGUMENT,
          message: 'Google AI Error: API key not valid.',
        ),
        QuestionFailure.invalidApiKey,
      );
    });

    test('maps other invalid arguments to unknown', () {
      expect(failureFor(StatusCodes.INVALID_ARGUMENT), QuestionFailure.unknown);
    });

    test('maps RESOURCE_EXHAUSTED to quotaExceeded', () {
      expect(
        failureFor(StatusCodes.RESOURCE_EXHAUSTED),
        QuestionFailure.quotaExceeded,
      );
    });

    test('maps server-side errors to unavailable', () {
      for (final StatusCodes status in [
        StatusCodes.UNAVAILABLE,
        StatusCodes.DEADLINE_EXCEEDED,
        StatusCodes.INTERNAL,
      ]) {
        expect(failureFor(status), QuestionFailure.unavailable);
      }
    });

    test('maps a wrapped http.ClientException to network', () {
      expect(
        failureFor(
          StatusCodes.INTERNAL,
          underlyingException: http.ClientException('offline'),
        ),
        QuestionFailure.network,
      );
    });

    test('maps anything else to unknown', () {
      expect(failureFor(StatusCodes.NOT_FOUND), QuestionFailure.unknown);
    });
  });
}
