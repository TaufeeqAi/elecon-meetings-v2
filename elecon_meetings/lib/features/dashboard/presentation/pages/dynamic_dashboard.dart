// lib/features/dashboard/presentation/pages/dynamic_dashboard.dart

import 'package:elecon_meetings/features/dashboard/presentation/pages/manager_dashboard.dart';
import 'package:elecon_meetings/features/dashboard/presentation/pages/attendee_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/domain/entities/user_entity.dart';

class DynamicDashboard extends ConsumerWidget {
  const DynamicDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      // If user is not available, redirect to login
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go('/login');
        }
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Redirect based on user role
    if (user.isManager || user.isAdmin) {
      return const AttendeeDashboard();
    } else {
      return const ManagerDashboard();
    }
  }
}
