import 'package:flutter_provider_architecture/core/api/api_client.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';

/// Repository interface interfacing with the classic books catalog.
abstract class BookRepository {
  /// Fetch live books from the public Wolne Lektury catalog.
  Future<List<BookModel>> fetchBooks();

  /// Fetch full description and fragment content for a single book using its [slug].
  Future<BookDetailModel> fetchBookDetails(String slug);
}

/// Concrete implementation of [BookRepository] using Wolne Lektury API.
class BookRepositoryImpl implements BookRepository {
  /// Constructor.
  BookRepositoryImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<BookModel>> fetchBooks() async {
    try {
      AppLogger.info('Fetching live featured books from Wolne Lektury API via Repository...');
      final response = await _apiClient.dio.get<List<dynamic>>(
        'https://wolnelektury.pl/api/books/',
      );

      final data = response.data;
      if (response.statusCode == 200 && data != null) {
        final booksList = data.take(15).map((item) {
          final map = item as Map<String, dynamic>;
          return BookModel.fromJson(map);
        }).toList();

        AppLogger.info('Successfully fetched ${booksList.length} books in Repository.');
        return booksList;
      } else {
        AppLogger.warning('Failed to fetch books in Repository: Status ${response.statusCode}');
        return [];
      }
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error fetching books from API inside Repository: $e',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  @override
  Future<BookDetailModel> fetchBookDetails(String slug) async {
    try {
      AppLogger.info('Fetching book details for slug via Repository: $slug...');
      final response = await _apiClient.dio.get<Map<String, dynamic>>(
        'https://wolnelektury.pl/api/books/$slug/',
      );

      final data = response.data;
      if (response.statusCode == 200 && data != null) {
        final details = BookDetailModel.fromJson(data);
        AppLogger.info('Successfully retrieved details in Repository for book: ${details.toJson()}');
        return details;
      } else {
        throw Exception('Failed to fetch book details in Repository for slug $slug. Status: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error fetching book details in Repository for slug $slug: $e',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
