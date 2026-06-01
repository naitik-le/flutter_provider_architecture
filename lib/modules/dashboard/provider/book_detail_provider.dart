import 'package:flutter_provider_architecture/core/providers/base_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/repository/book_repository.dart';

/// Provider handling state and data loading for a single book's details.
class BookDetailProvider extends BaseProvider {
  /// Constructor.
  BookDetailProvider({required BookRepository bookRepository}) : _bookRepository = bookRepository;

  final BookRepository _bookRepository;

  BookDetailModel? _bookDetails;

  /// Retrieved details of the active masterpiece.
  BookDetailModel? get bookDetails => _bookDetails;

  /// Fetch full metadata and fragments for a single book using its [slug].
  Future<void> fetchBookDetails(String slug) async {
    _bookDetails = null; // Clear previous details before fetching
    await runAsync(() async {
      final details = await _bookRepository.fetchBookDetails(slug);
      _bookDetails = details;
      return details;
    });
  }
}
