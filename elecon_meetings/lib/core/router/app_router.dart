// lib/core/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'route_names.dart';
import 'guards/auth_guard.dart';

// Import real page implementations
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';

// Providers
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) => AuthGuard.redirect(context, state, ref),
    routes: [
      // Splash Route
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: SplashPage()),
      ),

      // Onboarding Route
      GoRoute(
        path: RouteNames.onboarding,
        name: 'onboarding',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: OnboardingPage()),
      ),

      // Auth Routes
      GoRoute(
        path: RouteNames.login,
        name: 'login',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: LoginPage()),
      ),

      GoRoute(
        path: RouteNames.register,
        name: 'register',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: RegisterPage()),
      ),

      GoRoute(
        path: RouteNames.forgotPassword,
        name: 'forgotPassword',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const ForgotPasswordPage()),
      ),

      // Main App Routes with Shell
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: RouteNames.dashboard,
            name: 'dashboard',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const DashboardPage(),
            ),
          ),

          GoRoute(
            path: RouteNames.meetings,
            name: 'meetings',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const MeetingsListPage(),
            ),
            routes: [
              GoRoute(
                path: 'create',
                name: 'createMeeting',
                pageBuilder: (context, state) => MaterialPage(
                  key: state.pageKey,
                  child: const CreateMeetingPage(),
                ),
              ),

              GoRoute(
                path: 'upload',
                name: 'uploadRecording',
                pageBuilder: (context, state) => MaterialPage(
                  key: state.pageKey,
                  child: const UploadRecordingPage(),
                ),
              ),

              GoRoute(
                path: ':id',
                name: 'meetingDetails',
                pageBuilder: (context, state) => MaterialPage(
                  key: state.pageKey,
                  child: MeetingDetailsPage(
                    meetingId: state.pathParameters['id']!,
                  ),
                ),
              ),
            ],
          ),

          GoRoute(
            path: RouteNames.analytics,
            name: 'analytics',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AnalyticsPage(),
            ),
          ),

          GoRoute(
            path: RouteNames.reports,
            name: 'reports',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ReportsPage(),
            ),
          ),

          GoRoute(
            path: RouteNames.chat,
            name: 'chat',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ChatPage()),
          ),

          GoRoute(
            path: RouteNames.profile,
            name: 'profile',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProfilePage(),
            ),
          ),

          GoRoute(
            path: RouteNames.settings,
            name: 'settings',
            pageBuilder: (context, state) =>
                MaterialPage(key: state.pageKey, child: const SettingsPage()),
          ),
        ],
      ),

      // Error Routes
      GoRoute(
        path: RouteNames.notFound,
        name: 'notFound',
        pageBuilder: (context, state) =>
            MaterialPage(key: state.pageKey, child: const NotFoundPage()),
      ),

      GoRoute(
        path: RouteNames.error,
        name: 'error',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: ErrorPage(error: state.extra as String?),
        ),
      ),
    ],

    // Error handling
    errorBuilder: (context, state) => ErrorPage(error: state.error?.toString()),
  );
});


class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Forgot Password Page - Phase 2')),
    );
  }
}

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      // Navigation will be implemented in Phase 3
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Dashboard Page - Phase 3')),
    );
  }
}

class MeetingsListPage extends StatelessWidget {
  const MeetingsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Meetings List Page - Phase 4')),
    );
  }
}

class CreateMeetingPage extends StatelessWidget {
  const CreateMeetingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Create Meeting Page - Phase 4')),
    );
  }
}

class UploadRecordingPage extends StatelessWidget {
  const UploadRecordingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Upload Recording Page - Phase 4')),
    );
  }
}

class MeetingDetailsPage extends StatelessWidget {
  final String meetingId;

  const MeetingDetailsPage({super.key, required this.meetingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Meeting Details Page - Phase 4\nMeeting ID: $meetingId'),
      ),
    );
  }
}

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Analytics Page - Phase 5')),
    );
  }
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Reports Page - Phase 5')));
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Chat Page - Phase 6')));
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Profile Page - Phase 2')));
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Settings Page - Phase 7')));
  }
}

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '404',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Page not found'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(RouteNames.dashboard),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}

class ErrorPage extends StatelessWidget {
  final String? error;

  const ErrorPage({super.key, this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (error != null) ...[
              const SizedBox(height: 8),
              Text(
                error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(RouteNames.dashboard),
              child: const Text('Go to Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}
