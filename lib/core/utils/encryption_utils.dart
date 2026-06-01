import 'dart:convert';
import 'package:uuid/uuid.dart';

/// Reusable utility helper for token validations, base64 operations, and UUID tokens.
class EncryptionUtils {
  EncryptionUtils._();

  static const _uuid = Uuid();

  /// Generate a unique version 4 UUID.
  static String generateUUID() => _uuid.v4();

  /// Safely decode JWT payload token and check if expired.
  ///
  /// Returns `true` if expired or invalid, `false` otherwise.
  static bool isTokenExpired(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return true; // Invalid JWT structure

      // Decode payload (index 1)
      final payloadPart = parts[1];
      final normalized = base64Url.normalize(payloadPart);
      final respStr = utf8.decode(base64Url.decode(normalized));
      final Map<String, dynamic> payload = json.decode(respStr);

      if (!payload.containsKey('exp')) return false; // No expiry, assume valid

      final exp = payload['exp'] as int;
      final expiryTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);

      return DateTime.now().isAfter(expiryTime);
    } catch (_) {
      return true; // Assume expired on parsing exceptions
    }
  }
}
