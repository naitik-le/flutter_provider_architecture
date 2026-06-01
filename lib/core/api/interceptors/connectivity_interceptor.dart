import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_provider_architecture/core/api/network_exceptions.dart';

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
}
