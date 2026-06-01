import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/app.dart';
import 'package:flutter_provider_architecture/core/config/app_config.dart';
import 'package:flutter_provider_architecture/core/dependency_injection/injection.dart';
import 'package:flutter_provider_architecture/core/localization/app_languages.dart';
import 'package:flutter_provider_architecture/core/theme/app_text_styles.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';

/// Production environment entry point.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Initialize Localization ──
  await EasyLocalization.ensureInitialized();

  // ── Initialize App Config ──
  AppConfig.init(
    environment: Environment.prod,
    appName: 'Flutter Arch',
    baseUrl: 'https://reqres.in/api',
    apiKey: 'reqres_2d6ae74eba434b03839c422d65eff92a',
  );

  AppLogger.info('🚀 Starting app in PRODUCTION mode');

  // ── Initialize Typography ──
  AppTextStyles.init();

  // ── Setup Dependencies ──
  await setupDependencies();

  // ── Run App with EasyLocalization ──
  runApp(
    EasyLocalization(
      supportedLocales: AppLanguages.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: AppLanguages.defaultLocale,
      child: const App(),
    ),
  );
}
