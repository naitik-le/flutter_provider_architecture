import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/errors/failure.dart';
import 'package:flutter_provider_architecture/core/errors/error_handler.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';

/// Base provider class implementing clean and reusable state mechanisms.
///
/// Features built-in:
/// - Generic API state handling ([ViewState])
/// - Loading states & error states handling
/// - Generic pagination tracking
/// - Generic search query & debouncing hooks
/// - Pull-to-refresh handling
class BaseProvider extends ChangeNotifier {
  ViewState _state = ViewState.idle;
  String? _errorMessage;
  Failure? _failure;

  // ── Pagination State ──
  int _currentPage = 1;
  int _totalPages = 1;
  int _totalItems = 0;
  bool _hasMore = false;
  bool _isFetchingMore = false;

  // ── Search State ──
  String _searchQuery = '';
  Timer? _searchDebounceTimer;

  // ── Refresh State ──
  bool _isRefreshing = false;

  // ══════════════════════════════════════════════
  //  GETTERS
  // ══════════════════════════════════════════════

  /// Current API view state.
  ViewState get state => _state;

  /// Error message if state is [ViewState.error].
  String? get errorMessage => _errorMessage;

  /// Typed failure object if state is [ViewState.error].
  Failure? get failure => _failure;

  /// Helper to check if state is idle.
  bool get isIdle => _state == ViewState.idle;

  /// Helper to check if state is loading.
  bool get isLoading => _state == ViewState.loading;

  /// Helper to check if state is successful.
  bool get isSuccess => _state == ViewState.success;

  /// Helper to check if state is error.
  bool get isError => _state == ViewState.error;

  /// Helper to check if state is empty.
  bool get isEmpty => _state == ViewState.empty;

  // ── Pagination Getters ──

  /// Current loaded page number.
  int get currentPage => _currentPage;

  /// Total available pages on the server.
  int get totalPages => _totalPages;

  /// Total items overall on the server.
  int get totalItems => _totalItems;

  /// Whether there are more items to be fetched.
  bool get hasMore => _hasMore;

  /// True when requesting the next page of a paginated list.
  bool get isFetchingMore => _isFetchingMore;

  // ── Search Getters ──

  /// Current search filter query.
  String get searchQuery => _searchQuery;

  // ── Refresh Getters ──

  /// True when executing a pull-to-refresh action.
  bool get isRefreshing => _isRefreshing;

  // ══════════════════════════════════════════════
  //  STATE TRANSITIONS
  // ══════════════════════════════════════════════

  /// Sets a new [ViewState] and notifies listeners.
  void setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

  /// Sets an error state with an optional [Failure].
  void setError(String message, {Failure? failure}) {
    _errorMessage = message;
    _failure = failure ?? UnknownFailure(message: message);
    setState(ViewState.error);
  }

  /// Clears the current error state and resets to idle.
  void clearError() {
    _errorMessage = null;
    _failure = null;
    setState(ViewState.idle);
  }

  // ── Pagination Helpers ──

  /// Updates pagination values and calculates if more pages exist.
  void updatePagination({
    required int currentPage,
    required int totalPages,
    required int totalItems,
  }) {
    _currentPage = currentPage;
    _totalPages = totalPages;
    _totalItems = totalItems;
    _hasMore = currentPage < totalPages;
    notifyListeners();
  }

  /// Sets loading state for the next page fetch action.
  void setFetchingMore(bool value) {
    _isFetchingMore = value;
    notifyListeners();
  }

  /// Resets pagination page counters back to page 1.
  void resetPagination() {
    _currentPage = 1;
    _totalPages = 1;
    _totalItems = 0;
    _hasMore = false;
    _isFetchingMore = false;
  }

  // ── Search & Debouncing Helpers ──

  /// Sets search query and fires a debounced callback after [duration].
  void setSearchQuery(
    String query, {
    required VoidCallback onSearch,
    Duration duration = const Duration(milliseconds: 500),
  }) {
    _searchQuery = query;
    notifyListeners();

    _searchDebounceTimer?.cancel();
    _searchDebounceTimer = Timer(duration, onSearch);
  }

  // ── Pull To Refresh Helpers ──

  /// Sets pulling-to-refresh indicator status.
  void setRefreshing(bool value) {
    _isRefreshing = value;
    notifyListeners();
  }

  // ══════════════════════════════════════════════
  //  ASYNC WRAPPER
  // ══════════════════════════════════════════════

  /// Runs an asynchronous operation with standardized state and loading handles.
  ///
  /// Sets state to [ViewState.loading] (if [showLoading] is true),
  /// performs the [operation], then transitions to [ViewState.success] or [ViewState.error].
  Future<T?> runAsync<T>(
    Future<T> Function() operation, {
    bool showLoading = true,
    void Function(T result)? onSuccess,
    void Function(Failure failure)? onError,
  }) async {
    if (showLoading) setState(ViewState.loading);

    try {
      final result = await operation();
      setState(ViewState.success);
      onSuccess?.call(result);
      return result;
    } catch (e) {
      final failure = ErrorHandler.handle(e);
      setError(failure.message, failure: failure);
      onError?.call(failure);
      return null;
    }
  }

  /// Executes an operation silently without transitioning the main [ViewState] to loading.
  ///
  /// Ideal for background actions or automated database synchronization tasks.
  Future<T?> runSilent<T>(Future<T> Function() operation) async {
    try {
      final result = await operation();
      return result;
    } catch (e) {
      final failure = ErrorHandler.handle(e);
      setError(failure.message, failure: failure);
      return null;
    }
  }

  @override
  void dispose() {
    _searchDebounceTimer?.cancel();
    super.dispose();
  }
}
