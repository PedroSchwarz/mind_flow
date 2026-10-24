enum SignInFailure {
  /// No connection to the sign-in service.
  network,

  /// The method isn't set up for this app, or the service refused it.
  unavailable,
  unknown,
}

class SignInException implements Exception {
  const SignInException(this.failure, {this.cause});

  final SignInFailure failure;
  final Object? cause;

  @override
  String toString() => 'SignInException(${failure.name}): $cause';
}
