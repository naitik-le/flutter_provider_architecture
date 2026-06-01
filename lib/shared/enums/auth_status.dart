/// Authentication status of the user.
enum AuthStatus {
  /// Initial state — not yet determined.
  unknown,

  /// User is authenticated.
  authenticated,

  /// User is not authenticated.
  unauthenticated,

  /// Authentication is in progress.
  authenticating,

  /// First-time user (needs onboarding).
  firstTime,
}
