import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_provider_architecture/core/api/interceptors/auth_interceptor.dart';
import 'package:flutter_provider_architecture/core/api/interceptors/connectivity_interceptor.dart';
import 'package:flutter_provider_architecture/core/api/interceptors/retry_interceptor.dart';
import 'package:flutter_provider_architecture/core/api/network_exceptions.dart';
import 'package:flutter_provider_architecture/core/config/app_config.dart';
import 'package:flutter_provider_architecture/core/constants/app_constants.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

/// Production-grade Dio-based HTTP client.
///
/// Features:
/// - Generic type-safe requests with response mapping
/// - Interceptor chain (auth, retry, connectivity, logging)
/// - Multipart file uploads and download support
/// - Automatic mapping to domain [NetworkException] objects
class ApiClient {
  /// Constructor for ApiClient. Can receive an optional [Dio] instance.
  ApiClient({Dio? dio}) : _dio = dio ?? Dio() {
    _configureDio();
  }

  final Dio _dio;

  /// Access the underlying Dio instance.
  Dio get dio => _dio;

  /// Configure Dio with base options and interceptors.
  void _configureDio() {
    _dio.options = BaseOptions(
      baseUrl: AppConfig.instance.baseUrl,
      connectTimeout: AppConstants.connectionTimeout,
      receiveTimeout: AppConstants.receiveTimeout,
      sendTimeout: kIsWeb ? null : AppConstants.sendTimeout,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      validateStatus: (status) => status != null && status < 500,
    );

    // Bypass certificate validation in dev/staging environments for self-signed or proxy certificates
    if (!kIsWeb && !AppConfig.instance.isProd) {
      if (_dio.httpClientAdapter is IOHttpClientAdapter) {
        (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
          final client = HttpClient();
          client.badCertificateCallback =
              (X509Certificate cert, String host, int port) => true;
          return client;
        };
      }
    }

    // Order matters: connectivity → auth → retry → logging
    _dio.interceptors.addAll([
      ConnectivityInterceptor(),
      AuthInterceptor(),
      RetryInterceptor(dio: _dio),
      if (AppConfig.instance.enableLogging)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          compact: true,
          maxWidth: 100,
        ),
    ]);
  }

  // ══════════════════════════════════════════════
  //  HTTP METHODS WITH AUTOMATIC EXCEPTION MAPPING
  // ══════════════════════════════════════════════

  /// GET request.
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  /// POST request.
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  /// PUT request.
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  /// PATCH request.
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  /// DELETE request.
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  // ══════════════════════════════════════════════
  //  FILE OPERATIONS
  // ══════════════════════════════════════════════

  /// Upload file(s) via multipart form data.
  Future<Response<T>> upload<T>(
    String path, {
    required FormData formData,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        options: Options(
          headers: {HttpHeaders.contentTypeHeader: 'multipart/form-data'},
        ),
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  /// Download a file to [savePath].
  Future<Response> download(
    String urlPath,
    String savePath, {
    CancelToken? cancelToken,
    void Function(int, int)? onReceiveProgress,
  }) async {
    try {
      return await _dio.download(
        urlPath,
        savePath,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      throw NetworkExceptionHandler.handle(e);
    }
  }

  // ══════════════════════════════════════════════
  //  TYPED REQUEST HELPERS
  // ══════════════════════════════════════════════

  /// Execute a GET request and parse the response using [fromJson].
  Future<T> getAndParse<T>(
    String path, {
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    final response = await get<Map<String, dynamic>>(
      path,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    );
    return _parseResponse(response, fromJson);
  }

  /// Execute a POST request and parse the response using [fromJson].
  Future<T> postAndParse<T>(
    String path, {
    required T Function(Map<String, dynamic>) fromJson,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    final response = await post<Map<String, dynamic>>(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
    );
    return _parseResponse(response, fromJson);
  }

  /// Parse a Dio response with the given [fromJson] factory.
  T _parseResponse<T>(
    Response<Map<String, dynamic>> response,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final data = response.data;
    if (data == null) {
      throw const UnexpectedNetworkException(
        message: 'Empty response from server.',
      );
    }
    return fromJson(data);
  }
}
