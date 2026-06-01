import 'package:flutter_provider_architecture/core/api/api_client.dart';
import 'package:flutter_provider_architecture/core/database/app_database.dart';
import 'package:flutter_provider_architecture/core/database/sync/sync_manager.dart';
import 'package:flutter_provider_architecture/core/localization/language_provider.dart';
import 'package:flutter_provider_architecture/core/providers/connectivity_provider.dart';
import 'package:flutter_provider_architecture/core/providers/theme_provider.dart';
import 'package:flutter_provider_architecture/core/services/analytics_service.dart';
import 'package:flutter_provider_architecture/core/services/crash_reporting_service.dart';
import 'package:flutter_provider_architecture/modules/dashboard/data/repository/book_repository.dart';
import 'package:flutter_provider_architecture/core/services/deep_link_service.dart';
import 'package:flutter_provider_architecture/core/services/navigation_service.dart';
import 'package:flutter_provider_architecture/core/services/notification_service.dart';
import 'package:flutter_provider_architecture/core/services/permission_service.dart';
import 'package:flutter_provider_architecture/core/storage/cache_manager.dart';
import 'package:flutter_provider_architecture/core/storage/secure_storage_service.dart';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';
import 'package:flutter_provider_architecture/modules/auth/provider/auth_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/audio_player_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/book_detail_provider.dart';
import 'package:flutter_provider_architecture/modules/dashboard/provider/dashboard_provider.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global service locator.
final GetIt getIt = GetIt.instance;

/// Initialize all dependencies.
///
/// Call this once in `main()` before `runApp()`.
Future<void> setupDependencies() async {
  // ── External ──
  final prefs = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(prefs);

  // ── Storage ──
  getIt.registerLazySingleton<SharedPrefService>(() => SharedPrefServiceImpl(getIt<SharedPreferences>()));
  getIt.registerLazySingleton<SecureStorageService>(() => FlutterSecureStorageService());

  getIt.registerLazySingleton<CacheManager>(() => CacheManager(getIt<SharedPrefService>()));

  // ── Database (Offline) ──
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<SyncManager>(
    () => SyncManager(
      getIt<ApiClient>(),
      getIt<SharedPrefService>(),
      getIt<ConnectivityProvider>(),
    ),
  );

  // ── Network ──
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());
  getIt.registerLazySingleton<BookRepository>(() => BookRepositoryImpl(apiClient: getIt<ApiClient>()));

  // ── Services ──
  getIt.registerLazySingleton<NavigationService>(() => NavigationService());
  getIt.registerLazySingleton<PermissionService>(() => PermissionService());
  getIt.registerLazySingleton<NotificationService>(() => NotificationService());
  getIt.registerLazySingleton<AnalyticsService>(() => ConsoleAnalyticsService());
  getIt.registerLazySingleton<CrashReportingService>(() => ConsoleCrashReportingService());
  getIt.registerLazySingleton<DeepLinkService>(() => DeepLinkService());

  // ── Core Providers ──
  getIt.registerLazySingleton<ThemeProvider>(() => ThemeProvider(getIt<SharedPrefService>()));
  getIt.registerLazySingleton<ConnectivityProvider>(() => ConnectivityProvider());
  getIt.registerLazySingleton<LanguageProvider>(() => LanguageProvider(getIt<SharedPrefService>()));

  // ── Feature Dependencies ──
  _registerAuthDependencies();
  _registerDashboardDependencies();
}

void _registerAuthDependencies() {
  getIt.registerFactory<AuthProvider>(
    () => AuthProvider(
      apiClient: getIt<ApiClient>(),
      secureStorage: getIt<SecureStorageService>(),
      sharedPrefs: getIt<SharedPrefService>(),
    ),
  );
}

void _registerDashboardDependencies() {
  getIt.registerFactory<DashboardProvider>(
    () => DashboardProvider(
      bookRepository: getIt<BookRepository>(),
    ),
  );
  getIt.registerFactory<BookDetailProvider>(
    () => BookDetailProvider(
      bookRepository: getIt<BookRepository>(),
    ),
  );
  getIt.registerLazySingleton<AudioPlayerProvider>(() => AudioPlayerProvider());
}
