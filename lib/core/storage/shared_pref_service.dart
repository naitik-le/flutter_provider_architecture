import 'package:shared_preferences/shared_preferences.dart';

/// Abstract shared preference service interface for dependency inversion.
abstract class SharedPrefService {
  /// Save a string value.
  Future<void> setString(String key, String value);

  /// Get a stored string value.
  Future<String?> getString(String key);

  /// Save a boolean value.
  Future<void> setBool(String key, bool value);

  /// Get a stored boolean value.
  Future<bool?> getBool(String key);

  /// Save an integer value.
  Future<void> setInt(String key, int value);

  /// Get a stored integer value.
  Future<int?> getInt(String key);

  /// Save a double value.
  Future<void> setDouble(String key, double value);

  /// Get a stored double value.
  Future<double?> getDouble(String key);

  /// Save a list of string values.
  Future<void> setStringList(String key, List<String> value);

  /// Get a stored list of string values.
  Future<List<String>?> getStringList(String key);

  /// Remove a stored value by key.
  Future<bool> remove(String key);

  /// Clear all stored values.
  Future<bool> clear();

  /// Check if a stored key exists.
  Future<bool> containsKey(String key);
}

/// SharedPreferences-based implementation of [SharedPrefService].
class SharedPrefServiceImpl implements SharedPrefService {
  /// Constructor receiving SharedPreferences instance.
  SharedPrefServiceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<void> setString(String key, String value) async =>
      await _prefs.setString(key, value);

  @override
  Future<String?> getString(String key) async => _prefs.getString(key);

  @override
  Future<void> setBool(String key, bool value) async =>
      await _prefs.setBool(key, value);

  @override
  Future<bool?> getBool(String key) async => _prefs.getBool(key);

  @override
  Future<void> setInt(String key, int value) async =>
      await _prefs.setInt(key, value);

  @override
  Future<int?> getInt(String key) async => _prefs.getInt(key);

  @override
  Future<void> setDouble(String key, double value) async =>
      await _prefs.setDouble(key, value);

  @override
  Future<double?> getDouble(String key) async => _prefs.getDouble(key);

  @override
  Future<void> setStringList(String key, List<String> value) async =>
      await _prefs.setStringList(key, value);

  @override
  Future<List<String>?> getStringList(String key) async =>
      _prefs.getStringList(key);

  @override
  Future<bool> remove(String key) async => await _prefs.remove(key);

  @override
  Future<bool> clear() async => await _prefs.clear();

  @override
  Future<bool> containsKey(String key) async => _prefs.containsKey(key);
}
