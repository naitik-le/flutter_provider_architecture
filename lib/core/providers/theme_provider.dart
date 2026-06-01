import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/constants/storage_keys.dart';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';

/// Provider for theme mode switching with persistence.
class ThemeProvider extends ChangeNotifier {
  /// Constructor.
  ThemeProvider(this._storage) {
    _loadTheme();
  }

  final SharedPrefService _storage;

  ThemeMode _themeMode = ThemeMode.system;

  /// Current theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Whether dark mode is active.
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Whether system theme is active.
  bool get isSystemTheme => _themeMode == ThemeMode.system;

  /// Load persisted theme preference.
  Future<void> _loadTheme() async {
    final stored = await _storage.getString(StorageKeys.themeMode);
    if (stored != null) {
      _themeMode = ThemeMode.values.firstWhere(
        (e) => e.name == stored,
        orElse: () => ThemeMode.system,
      );
      notifyListeners();
    }
  }

  /// Set theme mode and persist.
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _storage.setString(StorageKeys.themeMode, mode.name);
    notifyListeners();
  }

  /// Toggle between light and dark.
  Future<void> toggleTheme() async {
    await setThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);
  }
}
