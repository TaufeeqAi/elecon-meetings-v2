// lib/core/router/route_names.dart
class RouteNames {
  RouteNames._();

  // Auth routes
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main app routes
  static const String dashboard = '/dashboard';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // Meeting routes
  static const String meetings = '/meetings';
  static const String meetingDetails = '/meetings/:id';
  static const String createMeeting = '/meetings/create';
  static const String uploadRecording = '/meetings/upload';

  // Analytics routes
  static const String analytics = '/analytics';
  static const String reports = '/reports';

  // Chat routes
  static const String chat = '/chat';

  // Error routes
  static const String notFound = '/404';
  static const String error = '/error';
}
