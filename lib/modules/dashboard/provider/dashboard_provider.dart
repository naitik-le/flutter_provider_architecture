import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/providers/base_provider.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/models/book_model.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/repository/book_repository.dart';

/// Dashboard provider handling statistics and classic books catalog loading.
class DashboardProvider extends BaseProvider {
  /// Constructor.
  DashboardProvider({required BookRepository bookRepository})
      : _bookRepository = bookRepository;

  final BookRepository _bookRepository;

  Map<String, dynamic>? _dashboardData;

  List<BookModel> _recentActivities = List.generate(
    5,
    (index) => BookModel(
      title: 'Book Title Placeholder $index',
      author: 'Author Name Placeholder',
      slug: 'placeholder-$index',
      genre: 'Genre Placeholder',
      epoch: 'Epoch Placeholder',
      kind: 'Kind Placeholder',
      simpleThumb: null,
      coverColor: null,
      href: '',
      hasAudio: false,
    ),
  );

  List<Map<String, dynamic>> _statistics = [
    {
      'title': 'Placeholder Stat 1',
      'value': '0,000',
      'icon': Icons.people_outline,
      'growth': '+0%',
      'color': Colors.grey,
    },
    {
      'title': 'Placeholder Stat 2',
      'value': '00',
      'icon': Icons.shopping_bag_outlined,
      'growth': '+0%',
      'color': Colors.grey,
    },
    {
      'title': 'Placeholder Stat 3',
      'value': '₹0.00L',
      'icon': Icons.currency_rupee,
      'growth': '+0%',
      'color': Colors.grey,
    },
    {
      'title': 'Placeholder Stat 4',
      'value': '000',
      'icon': Icons.inventory_2_outlined,
      'growth': '+0%',
      'color': Colors.grey,
    },
  ];

  // ── Getters ──

  /// Overall dashboard stats data.
  Map<String, dynamic>? get dashboardData => _dashboardData;

  /// Featured/recent activities (book models).
  List<BookModel> get recentActivities => _recentActivities;

  /// Custom list tiles of metrics.
  List<Map<String, dynamic>> get statistics => _statistics;

  /// Fetch dashboard data.
  Future<void> fetchDashboard() async {
    await runAsync(() async {
      List<BookModel> fetchedBooks = [];
      try {
        fetchedBooks = await _bookRepository.fetchBooks();
      } catch (e) {
        AppLogger.warning(
          'Network books fetch failed: $e. Using local demo activities...',
        );
      }

      _dashboardData = {
        'total_users': 1248,
        'active_orders': 42,
        'revenue': 125000,
        'growth': 12.5,
      };

      _statistics = [
        {
          'title': 'Total Users',
          'value': '1,248',
          'icon': Icons.people_outline,
          'growth': '+12%',
          'color': Colors.blue,
        },
        {
          'title': 'Active Orders',
          'value': '42',
          'icon': Icons.shopping_bag_outlined,
          'growth': '+8%',
          'color': Colors.green,
        },
        {
          'title': 'Revenue',
          'value': '₹1.25L',
          'icon': Icons.currency_rupee,
          'growth': '+15%',
          'color': Colors.purple,
        },
        {
          'title': 'Products',
          'value': '156',
          'icon': Icons.inventory_2_outlined,
          'growth': '+3%',
          'color': Colors.orange,
        },
      ];

      if (fetchedBooks.isNotEmpty) {
        _recentActivities = fetchedBooks;
      } else {
        _recentActivities = List.generate(
          5,
          (index) => BookModel(
            title: 'Mock Classic Book #$index',
            author: 'Anonymous Author',
            slug: 'mock-classic-$index',
            genre: 'Classic',
            epoch: 'Classic',
            kind: 'Classic',
            simpleThumb: null,
            coverColor: null,
            href: '',
            hasAudio: false,
          ),
        );
      }

      // Add 1.5s artificial latency so that the premium Shimmer Skeleton loading is fully visible!
      await Future.delayed(const Duration(milliseconds: 1500));

      return _dashboardData;
    });
  }

  /// Refresh dashboard data by refetching statistics and catalog.
  Future<void> refreshDashboard() async {
    await fetchDashboard();
  }
}
