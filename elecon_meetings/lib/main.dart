// lib/main.dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app.dart';
import 'core/config/environment.dart';
import 'injection.dart';
import 'core/network/api_client.dart';
import 'core/network/interceptors/auth_interceptor.dart';

import 'core/error/error_handler.dart';
import 'core/utils/helpers/platform_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependency injection
  configureDependencies();

  // Initialize environment configuration
  await Environment.initialize();

  // Initialize API client with auth interceptor
  final authInterceptor = getIt<AuthInterceptor>();
  getIt<ApiClient>().initialize(authInterceptor);

  // Configure platform-specific settings
  await _configurePlatform();

  // Initialize global error handling
  _initializeErrorHandling();

  // Run the app with proper error boundaries
  runApp(ProviderScope(child: EleconMeetingsApp()));
}

Future<void> _configurePlatform() async {
  // Configure web-specific settings
  if (PlatformHelper.isWeb) {
    usePathUrlStrategy();
  }

  // Configure mobile-specific settings
  if (PlatformHelper.isMobile) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }
}

void _initializeErrorHandling() {
  // Handle Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    if (kDebugMode) {
      FlutterError.presentError(details);
    } else {
      ErrorHandler.logError(
        details.exception,
        details.stack,
        context: 'Flutter Framework Error',
      );
    }
  };

  // Handle async errors
  PlatformDispatcher.instance.onError = (error, stack) {
    if (kDebugMode) {
      debugPrint('Async Error: $error\n$stack');
    } else {
      ErrorHandler.logError(error, stack, context: 'Async Error');
    }
    return true;
  };
}
