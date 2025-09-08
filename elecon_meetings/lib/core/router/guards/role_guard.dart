// lib/core/router/guards/role_guard.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../route_names.dart';

enum UserRole { attendee, manager, admin }

class RoleGuard {
  static String? checkRoleAccess(
    BuildContext context,
    GoRouterState state,
    UserRole userRole,
    List<UserRole> requiredRoles,
  ) {
    if (!requiredRoles.contains(userRole)) {
      // User doesn't have required role, redirect to dashboard
      return RouteNames.dashboard;
    }

    return null; // Access granted
  }

  static List<UserRole> getManagerRoles() {
    return [UserRole.manager, UserRole.admin];
  }

  static List<UserRole> getAdminRoles() {
    return [UserRole.admin];
  }

  static List<UserRole> getAllRoles() {
    return [UserRole.attendee, UserRole.manager, UserRole.admin];
  }
}
