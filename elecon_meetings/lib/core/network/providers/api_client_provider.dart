// lib/core/network/providers/api_client_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  // Initialize the singleton instance
  final apiClient = ApiClient();
  // You would typically initialize the auth interceptor here
  // For now, we'll just return the instance
  return apiClient;
});