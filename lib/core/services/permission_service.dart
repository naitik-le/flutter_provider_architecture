import 'package:permission_handler/permission_handler.dart';

/// Service to check and request runtime permissions.
class PermissionService {
  /// Check if a specific permission is granted.
  Future<bool> isGranted(Permission permission) async {
    return permission.isGranted;
  }

  /// Check if a specific permission is permanently denied.
  Future<bool> isPermanentlyDenied(Permission permission) async {
    return permission.isPermanentlyDenied;
  }

  /// Request a specific permission.
  Future<PermissionStatus> requestPermission(Permission permission) async {
    return permission.request();
  }

  /// Request multiple permissions.
  Future<Map<Permission, PermissionStatus>> requestPermissions(
    List<Permission> permissions,
  ) async {
    return permissions.request();
  }

  /// Open application settings page.
  Future<bool> openSettings() async {
    return openAppSettings();
  }

  /// Handle permission flow: checks permission, requests if not granted.
  ///
  /// Returns `true` if granted, `false` otherwise.
  Future<bool> handlePermission(Permission permission) async {
    final status = await permission.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isPermanentlyDenied) {
      // User must open settings
      return false;
    }

    final result = await permission.request();
    return result.isGranted;
  }
}
