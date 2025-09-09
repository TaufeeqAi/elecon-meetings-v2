// lib/core/config/environment.dart
import 'package:flutter/foundation.dart';

enum EnvironmentType { development, staging, production }

class Environment {
  Environment._();

  static late EnvironmentType _currentEnvironment;
  static late Map<String, dynamic> _config;

  static EnvironmentType get currentEnvironment => _currentEnvironment;
  static Map<String, dynamic> get config => _config;

  static Future<void> initialize() async {
    _currentEnvironment = _getEnvironmentType();
    _config = _getConfigForEnvironment(_currentEnvironment);

    if (kDebugMode) {
      debugPrint('Environment initialized: $_currentEnvironment');
      debugPrint('Config: $_config');
      debugPrint('API Base URL: ${apiBaseUrl}');
      debugPrint('WebSocket URL: ${wsBaseUrl}');
    }
  }

  static EnvironmentType _getEnvironmentType() {
    // Check for environment variables or build configuration
    const String env = String.fromEnvironment('ENV', defaultValue: '');

    switch (env) {
      case 'staging':
        return EnvironmentType.staging;
      case 'production':
        return EnvironmentType.production;
      default:
        return kDebugMode
            ? EnvironmentType.development
            : EnvironmentType.production;
    }
  }

  static Map<String, dynamic> _getConfigForEnvironment(EnvironmentType env) {
    switch (env) {
      case EnvironmentType.development:
        return _developmentConfig;
      case EnvironmentType.staging:
        return _stagingConfig;
      case EnvironmentType.production:
        return _productionConfig;
    }
  }

  // Development Configuration
  static const Map<String, dynamic> _developmentConfig = {
    // Use the local FastAPI server URL for development
    'apiBaseUrl': 'http://localhost:8000/api/v1',
    'wsBaseUrl': 'ws://localhost:8000/ws/api/v1',
    'enableLogging': true,
    'enableDebugMode': true,
    'enableAnalytics': false,
    'enableCrashReporting': false,
    'apiTimeout': 30000, // 30 seconds
    'retryAttempts': 3,
    'cacheSize': 50 * 1024 * 1024, // 50MB
    'maxUploadSize': 100 * 1024 * 1024, // 100MB
    'features': {
      'voiceCommands': true,
      'darkMode': true,
      'biometricAuth': true,
      'offlineMode': true,
      'advancedAnalytics': true,
    },
  };

  // Staging Configuration
  static const Map<String, dynamic> _stagingConfig = {
    'apiBaseUrl': 'https://staging-api.elecon.com/v1',
    'wsBaseUrl': 'wss://staging-ws.elecon.com',
    'enableLogging': true,
    'enableDebugMode': false,
    'enableAnalytics': true,
    'enableCrashReporting': true,
    'apiTimeout': 30000,
    'retryAttempts': 3,
    'cacheSize': 100 * 1024 * 1024, // 100MB
    'maxUploadSize': 200 * 1024 * 1024, // 200MB
    'features': {
      'voiceCommands': true,
      'darkMode': true,
      'biometricAuth': true,
      'offlineMode': true,
      'advancedAnalytics': true,
    },
  };

  // Production Configuration
  static const Map<String, dynamic> _productionConfig = {
    'apiBaseUrl': 'https://api.elecon.com/v1',
    'wsBaseUrl': 'wss://ws.elecon.com',
    'enableLogging': false,
    'enableDebugMode': false,
    'enableAnalytics': true,
    'enableCrashReporting': true,
    'apiTimeout': 30000,
    'retryAttempts': 3,
    'cacheSize': 200 * 1024 * 1024, // 200MB
    'maxUploadSize': 500 * 1024 * 1024, // 500MB
    'features': {
      'voiceCommands': true,
      'darkMode': true,
      'biometricAuth': true,
      'offlineMode': true,
      'advancedAnalytics': true,
    },
  };

  // Helper methods to access config values
  static String get apiBaseUrl {
    final url = _config['apiBaseUrl'] as String;
    if (kDebugMode) {
      debugPrint('Getting API Base URL: $url');
    }
    return url;
  }
  
  static String get wsBaseUrl {
    final url = _config['wsBaseUrl'] as String;
    if (kDebugMode) {
      debugPrint('Getting WebSocket URL: $url');
    }
    return url;
  }
  
  static bool get enableLogging => _config['enableLogging'] as bool;
  static bool get enableDebugMode => _config['enableDebugMode'] as bool;
  static bool get enableAnalytics => _config['enableAnalytics'] as bool;
  static bool get enableCrashReporting =>
      _config['enableCrashReporting'] as bool;
  static int get apiTimeout => _config['apiTimeout'] as int;
  static int get retryAttempts => _config['retryAttempts'] as int;
  static int get cacheSize => _config['cacheSize'] as int;
  static int get maxUploadSize => _config['maxUploadSize'] as int;
  static Map<String, dynamic> get features =>
      _config['features'] as Map<String, dynamic>;

  static bool isFeatureEnabled(String feature) {
    final enabled = features[feature] == true;
    if (kDebugMode) {
      debugPrint('Checking if feature $feature is enabled: $enabled');
    }
    return enabled;
  }
}
