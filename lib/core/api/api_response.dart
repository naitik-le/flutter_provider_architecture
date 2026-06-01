/// Generic API response wrapper.
///
/// Standardizes how the app handles API responses regardless
/// of the backend's response structure.
class ApiResponse<T> {
  /// Creates a standard [ApiResponse].
  const ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.statusCode,
    this.errors,
  });

  /// Indicates if the response was successful.
  final bool success;

  /// The response payload.
  final T? data;

  /// Accompanying message from the API.
  final String? message;

  /// HTTP status code.
  final int? statusCode;

  /// Errors returned by the API (if any).
  final Map<String, dynamic>? errors;

  /// Create from a standard JSON response.
  factory ApiResponse.fromJson(
    Map<String, dynamic> json, {
    T Function(dynamic)? fromJsonT,
  }) {
    return ApiResponse<T>(
      success: json['success'] as bool? ?? json['status'] == true || json['data'] != null,
      data: fromJsonT != null && json['data'] != null ? fromJsonT(json['data']) : json['data'] as T?,
      message: json['message'] as String?,
      statusCode: json['status_code'] as int?,
      errors: json['errors'] as Map<String, dynamic>?,
    );
  }

  /// Create a success response.
  factory ApiResponse.success({T? data, String? message}) {
    return ApiResponse<T>(success: true, data: data, message: message);
  }

  /// Create an error response.
  factory ApiResponse.error({
    String? message,
    int? statusCode,
    Map<String, dynamic>? errors,
  }) {
    return ApiResponse<T>(
      success: false,
      message: message,
      statusCode: statusCode,
      errors: errors,
    );
  }

  @override
  String toString() => 'ApiResponse(success: $success, message: $message, data: $data)';
}

/// Paginated API response wrapper.
class PaginatedResponse<T> {
  /// Creates a standard [PaginatedResponse].
  const PaginatedResponse({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
  });

  /// The items in the current page.
  final List<T> items;

  /// The current page number.
  final int currentPage;

  /// The total pages available.
  final int totalPages;

  /// The total number of items available.
  final int totalItems;

  /// Indicates if more pages are available.
  final bool hasMore;

  /// Creates a [PaginatedResponse] from JSON.
  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json, {
    required T Function(Map<String, dynamic>) fromJsonT,
  }) {
    final dataList = json['data'] as List? ?? json['items'] as List? ?? [];
    final meta = json['meta'] as Map<String, dynamic>? ?? json['pagination'] as Map<String, dynamic>? ?? json;

    final currentPage = meta['current_page'] as int? ?? meta['page'] as int? ?? 1;
    final totalPages = meta['total_pages'] as int? ?? meta['last_page'] as int? ?? 1;
    final totalItems = meta['total'] as int? ?? meta['total_items'] as int? ?? 0;

    return PaginatedResponse<T>(
      items: dataList.map((item) => fromJsonT(item as Map<String, dynamic>)).toList(),
      currentPage: currentPage,
      totalPages: totalPages,
      totalItems: totalItems,
      hasMore: currentPage < totalPages,
    );
  }

  /// Create an empty paginated response.
  factory PaginatedResponse.empty() => const PaginatedResponse(
        items: [],
        currentPage: 1,
        totalPages: 1,
        totalItems: 0,
        hasMore: false,
      );
}
