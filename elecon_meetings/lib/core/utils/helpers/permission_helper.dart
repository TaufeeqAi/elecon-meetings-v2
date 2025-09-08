// lib/core/utils/helpers/permission_helper.dart
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class PermissionHelper {
  PermissionHelper._();

  // Request single permission
  static Future<bool> requestPermission(Permission permission) async {
    if (kIsWeb) {
      return true; // Web doesn't need explicit permissions for most cases
    }

    try {
      final status = await permission.request();
      return status.isGranted;
    } catch (e) {
      debugPrint('Error requesting permission: $e');
      return false;
    }
  }

  // Request multiple permissions
  static Future<Map<Permission, PermissionStatus>> requestPermissions(
    List<Permission> permissions,
  ) async {
    if (kIsWeb) {
      // Return granted status for all permissions on web
      return {for (var p in permissions) p: PermissionStatus.granted};
    }

    try {
      return await permissions.request();
    } catch (e) {
      debugPrint('Error requesting permissions: $e');
      return {for (var p in permissions) p: PermissionStatus.denied};
    }
  }

  // Check permission status
  static Future<PermissionStatus> checkPermission(Permission permission) async {
    if (kIsWeb) return PermissionStatus.granted;

    try {
      return await permission.status;
    } catch (e) {
      debugPrint('Error checking permission: $e');
      return PermissionStatus.denied;
    }
  }

  // Check if permission is granted
  static Future<bool> isPermissionGranted(Permission permission) async {
    final status = await checkPermission(permission);
    return status.isGranted;
  }

  // Open app settings
  static Future<bool> openAppSettings() async {
    if (kIsWeb) return false;

    try {
      return await openAppSettings();
    } catch (e) {
      debugPrint('Error opening app settings: $e');
      return false;
    }
  }

  // Common permission requests
  static Future<bool> requestCameraPermission() async {
    return await requestPermission(Permission.camera);
  }

  static Future<bool> requestMicrophonePermission() async {
    return await requestPermission(Permission.microphone);
  }

  static Future<bool> requestStoragePermission() async {
    return await requestPermission(Permission.storage);
  }

  static Future<bool> requestLocationPermission() async {
    return await requestPermission(Permission.location);
  }

  static Future<bool> requestNotificationPermission() async {
    return await requestPermission(Permission.notification);
  }

  // Request media permissions (camera + microphone)
  static Future<bool> requestMediaPermissions() async {
    final permissions = await requestPermissions([
      Permission.camera,
      Permission.microphone,
    ]);

    return permissions.values.every((status) => status.isGranted);
  }

  // Request file access permissions
  static Future<bool> requestFilePermissions() async {
    if (kIsWeb) return true;

    final permissions = await requestPermissions([
      Permission.storage,
      Permission.manageExternalStorage,
    ]);

    return permissions[Permission.storage]?.isGranted ?? false;
  }
}
