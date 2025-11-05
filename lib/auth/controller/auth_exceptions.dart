/// A base class for authentication-related exceptions.
///
/// This class can be extended to create more specific exception types.
class AuthException implements Exception {
  /// The error message associated with the exception.
  final String message;

  /// Creates a new [AuthException] instance.
  AuthException(this.message);

  @override
  String toString() => 'AuthException: $message';
}

/// An exception that is thrown when a sign-in operation fails.
class SignInFailure extends AuthException {
  /// Creates a new [SignInFailure] instance.
  SignInFailure(super.message);
}

/// An exception that is thrown when a sign-out operation fails.
class SignOutFailure extends AuthException {
  /// Creates a new [SignOutFailure] instance.
  SignOutFailure(super.message);
}
