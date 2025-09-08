// lib/core/router/guards/auth_guard.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../storage/secure_storage_provider.dart';
import '../route_names.dart';

class AuthGuard {
  static Future<String?> redirect(
    BuildContext context,
    GoRouterState state,
    Ref ref,
  ) async {
    final secureStorage = ref.read(secureStorageProvider);
    final accessToken = await secureStorage.getAccessToken();

    final isLoggedIn = accessToken != null && accessToken.isNotEmpty;
    final isAuthRoute = _isAuthRoute(state.uri.path);

    // If user is not logged in and trying to access protected route
    if (!isLoggedIn && !isAuthRoute) {
      return RouteNames.login;
    }

    // If user is logged in and trying to access auth route
    if (isLoggedIn && isAuthRoute) {
      return RouteNames.dashboard;
    }

    return null; // No redirect needed
  }

  static bool _isAuthRoute(String location) {
    const authRoutes = [
      RouteNames.splash,
      RouteNames.onboarding,
      RouteNames.login,
      RouteNames.register,
      RouteNames.forgotPassword,
    ];

    return authRoutes.contains(location) || location.startsWith('/auth');
  }
}
