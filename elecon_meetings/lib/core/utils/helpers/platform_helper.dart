// lib/core/utils/helpers/platform_helper.dart
import 'dart:io';
import 'package:flutter/foundation.dart';

class PlatformHelper {
  PlatformHelper._();

  // Platform checks
  static bool get isWeb => kIsWeb;
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;
  static bool get isIOS => !kIsWeb && Platform.isIOS;
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;
  static bool get isWindows => !kIsWeb && Platform.isWindows;
  static bool get isLinux => !kIsWeb && Platform.isLinux;
  static bool get isFuchsia => !kIsWeb && Platform.isFuchsia;

  // Device type checks
  static bool get isMobile => isAndroid || isIOS;
  static bool get isDesktop => isMacOS || isWindows || isLinux;

  // Operating system info
  static String get operatingSystem {
    if (kIsWeb) return 'Web';
    return Platform.operatingSystem;
  }

  static String get operatingSystemVersion {
    if (kIsWeb) return 'Unknown';
    return Platform.operatingSystemVersion;
  }

  // Environment info
  static String get localeName {
    if (kIsWeb) return 'en_US'; // Default for web
    return Platform.localeName;
  }

  static int get numberOfProcessors {
    if (kIsWeb) return 1; // Default for web
    return Platform.numberOfProcessors;
  }

  // File system support
  static bool get supportsFileSystem => !kIsWeb;

  // Network connectivity (basic check)
  static Future<bool> get hasInternetConnection async {
    if (kIsWeb) return true; // Assume web has connection

    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}
