// lib/app.dart
import 'package:elecon_meetings/core/constant/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/router/app_router.dart';
import 'shared/providers/theme_provider.dart';
import 'shared/providers/connectivity_provider.dart';
import 'shared/widgets/layouts/safe_area_wrapper.dart';

class EleconMeetingsApp extends HookConsumerWidget {
  const EleconMeetingsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeData = ref.watch(themeDataProvider);
    final isDarkMode = ref.watch(isDarkModeProvider);

    // Initialize connectivity monitoring
    ref.watch(connectivityProvider);

    useEffect(() {
      // Perform app initialization
      Future.microtask(() => _initializeApp(ref));
      return null;
    }, []);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: themeData.lightTheme,
      darkTheme: themeData.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Routing configuration
      routerConfig: router,

      // Localization
      supportedLocales: AppConstants.supportedLocales,

      // Builder for global wrappers
      builder: (context, child) {
        return SafeAreaWrapper(child: child ?? const SizedBox.shrink());
      },
    );
  }

  Future<void> _initializeApp(WidgetRef ref) async {
    try {
      // Initialize app-level providers
      await ref.read(themeProvider).initialize();

      // Additional initialization can be added here
      // e.g., authentication state, user preferences, etc.
    } catch (error, stackTrace) {
      debugPrint('App initialization error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
