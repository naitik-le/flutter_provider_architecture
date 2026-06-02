import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_provider_architecture/core/config/app_config.dart';
import 'package:flutter_provider_architecture/core/constants/storage_keys.dart';
import 'package:flutter_provider_architecture/core/storage/secure_storage_service.dart';
import 'package:get_it/get_it.dart';

/// Interceptor that attaches authentication token to requests.
///
/// Automatically injects the stored access token into the `Authorization`
/// header of every outgoing request except for authentication endpoints.
class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final secureStorage = GetIt.instance<SecureStorageService>();
      final token = await secureStorage.read(StorageKeys.accessToken);

      final isAuthEndpoint = options.path.contains('/login') ||
          options.path.contains('/register') ||
          options.path.contains('/forgot-password') ||
          options.path.contains('/reset-password') ||
          options.path.contains('/verify-otp') ||
          options.path.contains('/auth/');

      // Only attach Authorization token for requests targeting our own API base URL
      final isSelfRequest = options.path.startsWith('/') ||
          options.path.startsWith(options.baseUrl);

      if (isSelfRequest) {
        if (!kIsWeb) {
          options.headers['X-Platform'] =
              Platform.isAndroid ? 'android' : 'ios';
        }
        options.headers['x-api-key'] = AppConfig.instance.apiKey;
      }

      if (token != null &&
          token.isNotEmpty &&
          isSelfRequest &&
          !isAuthEndpoint) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (_) {
      // Continue without token if storage fails.
    }

    handler.next(options);
  }
}
