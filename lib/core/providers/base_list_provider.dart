import 'package:flutter_provider_architecture/core/constants/app_constants.dart';
import 'package:flutter_provider_architecture/core/providers/base_provider.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';

/// Base provider for paginated list operations.
///
/// Provides out-of-the-box support for:
/// - Pagination with load-more
/// - Pull-to-refresh
/// - Search with debounce
/// - Filtering
/// - Empty state detection
///
/// Example:
/// ```dart
/// class UserListProvider extends BaseListProvider<User> {
///   final UserRepository _repo;
///
///   @override
///   Future<List<User>> fetchItems(int page, int pageSize) async {
///     return await _repo.getUsers(page: page, pageSize: pageSize);
///   }
/// }
/// ```
abstract class BaseListProvider<T> extends BaseProvider {
  List<T> _items = [];
  int _currentPage = 1;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  String _searchQuery = '';
  Map<String, dynamic> _filters = {};

  /// The current list of items.
  List<T> get items => _items;

  /// Current page number.
  @override
  int get currentPage => _currentPage;

  /// Whether more pages are available.
  @override
  bool get hasMore => _hasMore;

  /// Whether currently loading the next page.
  bool get isLoadingMore => _isLoadingMore;

  /// Current search query.
  @override
  String get searchQuery => _searchQuery;

  /// Current active filters.
  Map<String, dynamic> get filters => _filters;

  /// Page size for pagination.
  int get pageSize => AppConstants.defaultPageSize;

  // ══════════════════════════════════════════════
  //  ABSTRACT METHOD — IMPLEMENT IN SUBCLASS
  // ══════════════════════════════════════════════

  /// Fetch items for the given [page] and [pageSize].
  /// Override in subclass with actual API call.
  Future<List<T>> fetchItems(int page, int pageSize);

  // ══════════════════════════════════════════════
  //  PUBLIC METHODS
  // ══════════════════════════════════════════════

  /// Initial load (page 1). Shows full loading state.
  Future<void> loadItems() async {
    _currentPage = 1;
    _hasMore = true;

    await runAsync(() async {
      final result = await fetchItems(_currentPage, pageSize);
      _items = result;

      if (result.length < pageSize) _hasMore = false;
      if (result.isEmpty) setState(ViewState.empty);

      return result;
    });
  }

  /// Load next page. Shows "loading more" indicator.
  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore || isLoading) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      _currentPage++;
      final result = await fetchItems(_currentPage, pageSize);

      _items.addAll(result);
      if (result.length < pageSize) _hasMore = false;
    } catch (e) {
      _currentPage--; // Revert page on failure.
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  /// Refresh list (pull-to-refresh). Resets to page 1.
  Future<void> refresh() async {
    _currentPage = 1;
    _hasMore = true;
    _isLoadingMore = false;

    final result = await runSilent(() async {
      final items = await fetchItems(_currentPage, pageSize);
      _items = items;

      if (items.length < pageSize) _hasMore = false;
      if (items.isEmpty) setState(ViewState.empty);

      return items;
    });

    if (result != null) {
      setState(result.isEmpty ? ViewState.empty : ViewState.success);
    }
  }

  /// Update search query and reload.
  Future<void> search(String query) async {
    _searchQuery = query;
    await loadItems();
  }

  /// Update filters and reload.
  Future<void> applyFilters(Map<String, dynamic> newFilters) async {
    _filters = newFilters;
    await loadItems();
  }

  /// Clear all filters and reload.
  Future<void> clearFilters() async {
    _filters = {};
    _searchQuery = '';
    await loadItems();
  }

  /// Remove an item from the list locally.
  void removeItem(T item) {
    _items.remove(item);
    if (_items.isEmpty) setState(ViewState.empty);
    notifyListeners();
  }

  /// Remove an item at index from the list locally.
  void removeItemAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      if (_items.isEmpty) setState(ViewState.empty);
      notifyListeners();
    }
  }

  /// Add an item to the beginning of the list.
  void prependItem(T item) {
    _items.insert(0, item);
    if (isEmpty) setState(ViewState.success);
    notifyListeners();
  }

  /// Add an item to the end of the list.
  void appendItem(T item) {
    _items.add(item);
    if (isEmpty) setState(ViewState.success);
    notifyListeners();
  }

  /// Update an item in the list.
  void updateItem(int index, T item) {
    if (index >= 0 && index < _items.length) {
      _items[index] = item;
      notifyListeners();
    }
  }

  /// Clear all items and reset.
  void clearItems() {
    _items = [];
    _currentPage = 1;
    _hasMore = true;
    _isLoadingMore = false;
    setState(ViewState.idle);
  }
}
