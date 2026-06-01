import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstract secure storage service interface for sensitive data.
abstract class SecureStorageService {
  /// Write a value securely by key.
  Future<void> write(String key, String value);

  /// Read a securely stored value by key.
  Future<String?> read(String key);

  /// Delete a securely stored value by key.
  Future<void> delete(String key);

  /// Delete all securely stored values.
  Future<void> deleteAll();

  /// Check if a securely stored key exists.
  Future<bool> containsKey(String key);

  /// Read all securely stored key-value pairs.
  Future<Map<String, String>> readAll();
}

/// FlutterSecureStorage-based implementation.
class FlutterSecureStorageService implements SecureStorageService {
  /// Default constructor.
  FlutterSecureStorageService()
      : _storage = const FlutterSecureStorage(
          aOptions: AndroidOptions(encryptedSharedPreferences: true),
          iOptions:
              IOSOptions(accessibility: KeychainAccessibility.first_unlock),
        );

  final FlutterSecureStorage _storage;

  @override
  Future<void> write(String key, String value) async =>
      await _storage.write(key: key, value: value);

  @override
  Future<String?> read(String key) async => await _storage.read(key: key);

  @override
  Future<void> delete(String key) async => await _storage.delete(key: key);

  @override
  Future<void> deleteAll() async => await _storage.deleteAll();

  @override
  Future<bool> containsKey(String key) async =>
      await _storage.containsKey(key: key);

  @override
  Future<Map<String, String>> readAll() async => await _storage.readAll();
}
