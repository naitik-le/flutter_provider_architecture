import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_provider_architecture/core/api/network_exceptions.dart';
import 'package:flutter_provider_architecture/core/dependency_injection/injection.dart';
import 'package:flutter_provider_architecture/core/providers/connectivity_provider.dart';

/// Interceptor that checks network connectivity before making requests.
///
/// Throws a [ConnectionException] early if the device is offline,
/// avoiding unnecessary Dio timeout waits.
class ConnectivityInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      getIt<ConnectivityProvider>().setConnected(false);
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: const ConnectionException(
            message: 'No internet connection. Please check your network.',
          ),
        ),
      );
      return;
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final responseStr = response.data?.toString().toLowerCase() ?? '';
    final hasHtml = responseStr.contains('<html') ||
        responseStr.contains('<!doctype html') ||
        responseStr.contains('<!doctype html');

    bool isCaptivePortal = false;
    if (response.statusCode == 200 && hasHtml) {
      final hasPortalKeywords = responseStr.contains('portal') ||
          responseStr.contains('wifi') ||
          responseStr.contains('hotspot') ||
          responseStr.contains('login') ||
          responseStr.contains('gateway') ||
          responseStr.contains('httpclient') ||
          responseStr.contains('redirect') ||
          responseStr.contains('172.16.') ||
          responseStr.contains('192.168.') ||
          responseStr.contains('10.');
      if (hasPortalKeywords) {
        isCaptivePortal = true;
      }
    }

    if (isCaptivePortal) {
      // Captive portal detected! Mark connection status as disconnected.
      getIt<ConnectivityProvider>().setConnected(false);
    } else {
      // Real API response received! Mark connection status as connected.
      getIt<ConnectivityProvider>().setConnected(true);
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final errStr = err.error?.toString() ?? '';
    final errMessage = err.message ?? '';
    final errFull = err.toString();

    // 1. Genuine network timeouts, SSL failures, or socket errors are always offline events.
    final isOfflineEvent = err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.badCertificate ||
        errStr.contains('HandshakeException') ||
        errStr.contains('CERTIFICATE_VERIFY_FAILED') ||
        errMessage.contains('HandshakeException') ||
        errFull.contains('HandshakeException') ||
        err.error is SocketException;

    // 2. Type-cast or HTML errors on a successful HTTP status code (Captive Portal bypasses).
    final isTypeCast = errStr.contains('subtype') ||
        errStr.contains('type cast') ||
        errMessage.contains('subtype') ||
        errMessage.contains('type cast') ||
        errFull.contains('subtype') ||
        errFull.contains('type cast');

    final response = err.response;
    bool isCaptivePortal = false;

    if (response != null) {
      final responseStr = response.data?.toString().toLowerCase() ?? '';
      final hasHtml = responseStr.contains('<html') ||
          responseStr.contains('<!doctype html') ||
          responseStr.contains('<!doctype html');

      if (response.statusCode == 200 && hasHtml) {
        final hasPortalKeywords = responseStr.contains('portal') ||
            responseStr.contains('wifi') ||
            responseStr.contains('hotspot') ||
            responseStr.contains('login') ||
            responseStr.contains('gateway') ||
            responseStr.contains('httpclient') ||
            responseStr.contains('redirect') ||
            responseStr.contains('172.16.') ||
            responseStr.contains('192.168.') ||
            responseStr.contains('10.');
        if (hasPortalKeywords) {
          isCaptivePortal = true;
        }
      }
    }

    if (!kIsWeb &&
        (isOfflineEvent ||
            isCaptivePortal ||
            (isTypeCast && response?.statusCode == 200))) {
      getIt<ConnectivityProvider>().setConnected(false);
    }

    handler.next(err);
  }
}
