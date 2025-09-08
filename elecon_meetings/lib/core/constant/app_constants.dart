// lib/core/constants/app_constants.dart
import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // App Information
  static const String appName = 'Elecon Meetings';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'AI-powered meeting summarizer';

  // Company Information
  static const String companyName = 'Elecon';
  static const String companyWebsite = 'https://elecon.com';

  // API Configuration
  static const Duration defaultTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // File Upload
  static const int maxFileSize = 100 * 1024 * 1024; // 100MB
  static const List<String> supportedAudioFormats = [
    'mp3',
    'wav',
    'm4a',
    'aac',
    'ogg',
    'flac',
  ];

  // Localization
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'),
    Locale('es', 'ES'),
    Locale('fr', 'FR'),
    Locale('de', 'DE'),
  ];

  // Storage Keys
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  static const String onboardingKey = 'onboarding_completed';
  static const String userPreferencesKey = 'user_preferences';

  // Animation Durations
  static const Duration fastAnimation = Duration(milliseconds: 150);
  static const Duration normalAnimation = Duration(milliseconds: 300);
  static const Duration slowAnimation = Duration(milliseconds: 500);

  // Breakpoints
  static const double mobileBreakpoint = 480;
  static const double tabletBreakpoint = 768;
  static const double desktopBreakpoint = 1024;
  static const double largeDesktopBreakpoint = 1440;
}
