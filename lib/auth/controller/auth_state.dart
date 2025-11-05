/// Represents the different states of authentication.
///
/// This enum can be used to represent the user's authentication status in a
/// more explicit way.
enum AuthStatus {
  /// The authentication status is unknown.
  unknown,

  /// The user is authenticated.
  authenticated,

  /// The user is not authenticated.
  unauthenticated,
}
