import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/localization/app_languages.dart';
import 'package:flutter_provider_architecture/core/storage/shared_pref_service.dart';

/// Provider handling localized language selection, caching, and state transitions.
class LanguageProvider extends ChangeNotifier {
  /// Constructor receiving SharedPrefService for persistence.
  LanguageProvider(this._prefs) {
    _loadSavedLanguage();
  }

  final SharedPrefService _prefs;
  Locale _currentLocale = AppLanguages.defaultLocale;

  /// Caching key for storage.
  static const String _languageKey = 'preferred_language_code';

  /// Currently selected application locale.
  Locale get currentLocale => _currentLocale;

  /// Current locale name (e.g. 'English').
  String get currentLanguageName =>
      AppLanguages.languageNames[_currentLocale] ?? 'English';

  /// Load cached language on startup.
  Future<void> _loadSavedLanguage() async {
    final cachedCode = await _prefs.getString(_languageKey);
    if (cachedCode != null) {
      final matchedLocale = AppLanguages.supportedLocales.firstWhere(
        (locale) => locale.languageCode == cachedCode,
        orElse: () => AppLanguages.defaultLocale,
      );
      _currentLocale = matchedLocale;
      notifyListeners();
    }
  }

  /// Changes application language, saves preference locally, and notifies widgets.
  Future<void> changeLanguage(Locale locale) async {
    if (!AppLanguages.supportedLocales.contains(locale)) return;
    _currentLocale = locale;
    await _prefs.setString(_languageKey, locale.languageCode);
    notifyListeners();
  }
}
