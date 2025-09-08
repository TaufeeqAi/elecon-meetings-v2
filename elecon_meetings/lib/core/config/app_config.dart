// lib/core/config/app_config.dart
import 'package:flutter/foundation.dart';
import 'environment.dart';

class AppConfig {
  AppConfig._();

  // API Configuration
  static String get baseUrl => Environment.apiBaseUrl;
  static String get wsUrl => Environment.wsBaseUrl;
  static Duration get timeout => Duration(milliseconds: Environment.apiTimeout);
  static int get retryAttempts => Environment.retryAttempts;

  // Storage Configuration
  static int get cacheSize => Environment.cacheSize;
  static int get maxUploadSize => Environment.maxUploadSize;

  // Debug Configuration
  static bool get isDebug => kDebugMode || Environment.enableDebugMode;
  static bool get enableLogging => Environment.enableLogging;
  static bool get enableAnalytics => Environment.enableAnalytics;
  static bool get enableCrashReporting => Environment.enableCrashReporting;

  // Feature Flags
  static bool get enableVoiceCommands =>
      Environment.isFeatureEnabled('voiceCommands');
  static bool get enableDarkMode => Environment.isFeatureEnabled('darkMode');
  static bool get enableBiometricAuth =>
      Environment.isFeatureEnabled('biometricAuth');
  static bool get enableOfflineMode =>
      Environment.isFeatureEnabled('offlineMode');
  static bool get enableAdvancedAnalytics =>
      Environment.isFeatureEnabled('advancedAnalytics');

  // Security Configuration
  static const List<String> certificatePins = [
    // Add certificate pins for production
  ];

  // Logging levels
  static const Map<String, int> logLevels = {
    'verbose': 0,
    'debug': 1,
    'info': 2,
    'warning': 3,
    'error': 4,
    'wtf': 5,
  };

  static int get currentLogLevel =>
      isDebug ? logLevels['debug']! : logLevels['warning']!;
}
