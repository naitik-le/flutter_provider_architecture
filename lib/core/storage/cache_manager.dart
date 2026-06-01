import 'dart:convert';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';

/// TTL-based cache manager for API response caching.
///
/// Stores cached values with an expiry timestamp. Expired entries
/// are automatically cleaned up on read.
class CacheManager {
  /// Constructor.
  CacheManager(this._storage);

  final SharedPrefService _storage;

  static const String _cachePrefix = 'cache_';
  static const String _expirySuffix = '_expiry';

  /// Cache [data] under [key] with a given [duration].
  Future<void> put(
    String key, {
    required dynamic data,
    required Duration duration,
  }) async {
    final cacheKey = '$_cachePrefix$key';
    final expiryKey = '$cacheKey$_expirySuffix';

    final jsonData = jsonEncode(data);
    final expiryTime =
        DateTime.now().add(duration).millisecondsSinceEpoch.toString();

    await _storage.setString(cacheKey, jsonData);
    await _storage.setString(expiryKey, expiryTime);
  }

  /// Retrieve cached data for [key]. Returns `null` if expired or missing.
  Future<T?> get<T>(String key) async {
    final cacheKey = '$_cachePrefix$key';
    final expiryKey = '$cacheKey$_expirySuffix';

    final expiryStr = await _storage.getString(expiryKey);
    if (expiryStr == null) return null;

    final expiryTime = int.tryParse(expiryStr) ?? 0;
    if (DateTime.now().millisecondsSinceEpoch > expiryTime) {
      // Cache expired — clean up.
      await remove(key);
      return null;
    }

    final jsonData = await _storage.getString(cacheKey);
    if (jsonData == null) return null;

    return jsonDecode(jsonData) as T?;
  }

  /// Check if a valid (non-expired) cache entry exists for [key].
  Future<bool> has(String key) async {
    final result = await get(key);
    return result != null;
  }

  /// Remove cache entry for [key].
  Future<void> remove(String key) async {
    final cacheKey = '$_cachePrefix$key';
    final expiryKey = '$cacheKey$_expirySuffix';

    await _storage.remove(cacheKey);
    await _storage.remove(expiryKey);
  }

  /// Clear all cache entries.
  Future<void> clearAll() async {
    await _storage.clear();
  }
}
