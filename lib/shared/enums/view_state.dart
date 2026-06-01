/// View states for UI rendering.
enum ViewState {
  /// Initial/default state.
  idle,

  /// Data is being fetched/processed.
  loading,

  /// Operation completed successfully.
  success,

  /// An error occurred.
  error,

  /// Data fetched but empty.
  empty,
}
