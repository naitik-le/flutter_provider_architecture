import 'package:flutter/material.dart';

/// Defines languages supported by the application.
class AppLanguages {
  AppLanguages._();

  /// Default application locale (English).
  static const Locale defaultLocale = Locale('en', 'US');

  /// List of all supported locales.
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'), // English
    Locale('hi', 'IN'), // Hindi
    Locale('gu', 'IN'), // Gujarati
  ];

  /// Mapping from Locales to human-readable names.
  static final Map<Locale, String> languageNames = {
    const Locale('en', 'US'): 'English',
    const Locale('hi', 'IN'): 'हिन्दी (Hindi)',
    const Locale('gu', 'IN'): 'ગુજરાતી (Gujarati)',
  };

  /// Returns the language code representing the locale (e.g. 'en', 'hi').
  static String getLanguageCode(Locale locale) => locale.languageCode;
}
