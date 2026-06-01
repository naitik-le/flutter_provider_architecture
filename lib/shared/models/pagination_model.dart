import 'package:equatable/equatable.dart';

/// Generic model representing pagination metadata.
class PaginationModel extends Equatable {
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final int totalItems;

  const PaginationModel({
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.totalItems,
  });

  /// Check if next page is available.
  bool get hasNextPage => currentPage < totalPages;

  /// Check if previous page is available.
  bool get hasPrevious => currentPage > 1;

  /// Map raw JSON to PaginationModel.
  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json['currentPage'] as int? ?? 1,
      totalPages: json['totalPages'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? 10,
      totalItems: json['totalItems'] as int? ?? 0,
    );
  }

  /// Convert PaginationModel instance to JSON map.
  Map<String, dynamic> toJson() {
    return {
      'currentPage': currentPage,
      'totalPages': totalPages,
      'pageSize': pageSize,
      'totalItems': totalItems,
    };
  }

  @override
  List<Object?> get props => [currentPage, totalPages, pageSize, totalItems];
}
