import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_provider_architecture/core/localization/app_languages.dart';

/// Centralized service handling translations and low-level localization operations.
class LocalizationService {
  LocalizationService._();

  /// Translates a key using [easy_localization].
  ///
  /// Optionally replaces named args (e.g. `{name}`) or handles plurals.
  static String translate(
    String key, {
    List<String>? args,
    Map<String, String>? namedArgs,
    String? gender,
  }) {
    return tr(key, args: args, namedArgs: namedArgs, gender: gender);
  }

  /// Changes the current application locale.
  static Future<void> changeLocale(BuildContext context, Locale locale) async {
    if (AppLanguages.supportedLocales.contains(locale)) {
      await context.setLocale(locale);
    }
  }

  /// Get the current application locale.
  static Locale getCurrentLocale(BuildContext context) {
    return context.locale;
  }
}
