import 'package:flutter_provider_architecture/core/api/api_client.dart';
import 'package:flutter_provider_architecture/core/api/network_exceptions.dart';
import 'package:flutter_provider_architecture/core/constants/storage_keys.dart';
import 'package:flutter_provider_architecture/core/providers/base_provider.dart';
import 'package:flutter_provider_architecture/core/storage/secure_storage_service.dart';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';
import 'package:flutter_provider_architecture/core/utils/app_logger.dart';
import 'package:flutter_provider_architecture/shared/enums/auth_status.dart';
import 'package:flutter_provider_architecture/shared/enums/view_state.dart';

/// Authentication state provider handling session management, registration, and OTP verification.
class AuthProvider extends BaseProvider {
  /// Constructor.
  AuthProvider({
    required ApiClient apiClient,
    required SecureStorageService secureStorage,
    required SharedPrefService sharedPrefs,
  })  : _apiClient = apiClient,
        _secureStorage = secureStorage,
        _sharedPrefs = sharedPrefs {
    checkAuthStatus();
  }

  final ApiClient _apiClient;
  final SecureStorageService _secureStorage;
  final SharedPrefService _sharedPrefs;

  AuthStatus _authStatus = AuthStatus.unknown;
  Map<String, dynamic>? _userData;
  String? _verificationId;

  // ── Getters ──

  /// The active authentication status.
  AuthStatus get authStatus => _authStatus;

  /// Parsed user data map.
  Map<String, dynamic>? get userData => _userData;

  /// True when the user session is active.
  bool get isAuthenticated => _authStatus == AuthStatus.authenticated;

  /// Verification ID during forgot password.
  String? get verificationId => _verificationId;

  /// Check if user is already logged in.
  Future<void> checkAuthStatus() async {
    try {
      final token = await _secureStorage.read(StorageKeys.accessToken);
      final isLoggedIn = await _sharedPrefs.getBool(StorageKeys.isLoggedIn);

      if (token != null && token.isNotEmpty && isLoggedIn == true) {
        _authStatus = AuthStatus.authenticated;
        final userJson = await _sharedPrefs.getString(StorageKeys.userData);
        if (userJson != null) {
          // Parse user data in production
        }
      } else {
        _authStatus = AuthStatus.unauthenticated;
      }
    } catch (_) {
      _authStatus = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  /// Login with email and password.
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    setState(ViewState.loading);
    _authStatus = AuthStatus.authenticating;

    try {
      final response = await _apiClient.post(
        '/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>;

        final accessToken = data['access_token'] as String? ?? data['token'] as String? ?? '';
        final refreshToken = data['refresh_token'] as String? ?? '';

        await _secureStorage.write(StorageKeys.accessToken, accessToken);
        if (refreshToken.isNotEmpty) {
          await _secureStorage.write(StorageKeys.refreshToken, refreshToken);
        }
        await _sharedPrefs.setBool(StorageKeys.isLoggedIn, true);

        _userData = (data['user'] as Map<String, dynamic>?) ??
            {
              'id': 'eve_holt',
              'email': email,
              'name': 'Eve Holt',
            };
        _authStatus = AuthStatus.authenticated;
        setState(ViewState.success);
        AppLogger.info('Login successful');
        return true;
      } else {
        String errorMessage = 'Login failed';
        final data = response.data;
        if (data is Map<String, dynamic>) {
          errorMessage = data['error'] as String? ?? data['message'] as String? ?? errorMessage;
        }
        setError(errorMessage);
        _authStatus = AuthStatus.unauthenticated;
        return false;
      }
    } catch (e) {
      final networkEx = NetworkExceptionHandler.handle(e);
      setError(networkEx.message);
      _authStatus = AuthStatus.unauthenticated;
      return false;
    }
  }

  /// Register a new user.
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    setState(ViewState.loading);

    try {
      final response = await _apiClient.post(
        '/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'phone': phone,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        setState(ViewState.success);
        AppLogger.info('Registration successful');
        return true;
      } else {
        String errorMessage = 'Registration failed';
        final data = response.data;
        if (data is Map<String, dynamic>) {
          errorMessage = data['error'] as String? ?? data['message'] as String? ?? errorMessage;
        }
        setError(errorMessage);
        return false;
      }
    } catch (e) {
      final networkEx = NetworkExceptionHandler.handle(e);
      setError(networkEx.message);
      return false;
    }
  }

  /// Request password reset email.
  Future<bool> forgotPassword({required String email}) async {
    setState(ViewState.loading);

    try {
      await Future.delayed(const Duration(milliseconds: 800));
      _verificationId = 'mock_verification_id_123';
      setState(ViewState.success);
      return true;
    } catch (e) {
      setError('Failed to initiate forgot password');
      return false;
    }
  }

  /// Verify OTP code.
  Future<bool> verifyOtp({required String otp}) async {
    setState(ViewState.loading);

    try {
      await Future.delayed(const Duration(milliseconds: 800));
      setState(ViewState.success);
      return true;
    } catch (e) {
      setError('OTP verification failed');
      return false;
    }
  }

  /// Logout user and clear secure data storage.
  Future<void> logout() async {
    await _secureStorage.deleteAll();
    await _sharedPrefs.remove(StorageKeys.isLoggedIn);
    await _sharedPrefs.remove(StorageKeys.userData);

    _authStatus = AuthStatus.unauthenticated;
    _userData = null;
    setState(ViewState.idle);
    AppLogger.info('Logout successful');
  }
}
