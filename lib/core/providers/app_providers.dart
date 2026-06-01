import 'package:flutter_provider_architecture/core/dependency_injection/injection.dart';
import 'package:flutter_provider_architecture/core/localization/language_provider.dart';
import 'package:flutter_provider_architecture/core/providers/connectivity_provider.dart';
import 'package:flutter_provider_architecture/core/providers/theme_provider.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/audio_player_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/book_detail_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/dashboard_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

/// Centralized provider registration.
///
/// Instead of a massive list in main.dart, this class
/// organizes all providers in one maintainable location.
class AppProviders {
  AppProviders._();

  /// All app-level providers.
  static List<SingleChildWidget> get providers => [
        // ── Core ──
        ...coreProviders,

        // ── Feature ──
        ...featureProviders,
      ];

  /// Core infrastructure providers.
  static List<SingleChildWidget> get coreProviders => [
        ChangeNotifierProvider<ThemeProvider>.value(
          value: getIt<ThemeProvider>(),
        ),
        ChangeNotifierProvider<ConnectivityProvider>.value(
          value: getIt<ConnectivityProvider>(),
        ),
        ChangeNotifierProvider<LanguageProvider>.value(
          value: getIt<LanguageProvider>(),
        ),
      ];

  /// Feature module providers.
  static List<SingleChildWidget> get featureProviders => [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => getIt<AuthProvider>(),
        ),
        ChangeNotifierProvider<DashboardProvider>(
          create: (_) => getIt<DashboardProvider>(),
        ),
        ChangeNotifierProvider<BookDetailProvider>(
          create: (_) => getIt<BookDetailProvider>(),
        ),
        ChangeNotifierProvider<AudioPlayerProvider>(
          create: (_) => getIt<AudioPlayerProvider>(),
        ),
      ];
}
