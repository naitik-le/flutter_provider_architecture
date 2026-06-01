import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Reusable utility helper for device specifications, host OS, and keyboard actions.
class DeviceHelper {
  DeviceHelper._();

  /// Hide device software keyboard.
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Get active screen width.
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get active screen height.
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Verify if platform is Web.
  static bool get isWeb => kIsWeb;

  /// Verify if platform is Android.
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  /// Verify if platform is iOS.
  static bool get isIOS => !kIsWeb && Platform.isIOS;

  /// Fetch unique device hardware identification code.
  static Future<String> getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      return 'WEB_CLIENT';
    }
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? 'UNKNOWN_IOS';
    }
    return 'UNKNOWN_DEVICE';
  }

  /// Fetch package version specifications (app version and build number).
  static Future<PackageInfo> getAppInfo() async {
    return PackageInfo.fromPlatform();
  }
}
