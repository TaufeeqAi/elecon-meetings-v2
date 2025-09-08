// lib/shared/providers/app_state_provider.dart
import 'package:elecon_meetings/shared/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/storage/local_storage.dart';

// App initialization provider
final appInitializationProvider = FutureProvider<void>((ref) async {
  final localStorage = LocalStorage();
  await localStorage.initialize();

  // Initialize theme
  await ref.read(themeProvider).initialize();

  // Add other initialization here as needed
});

// Loading state provider
final isLoadingProvider = StateProvider<bool>((ref) => false);

// Error state provider
final errorProvider = StateProvider<String?>((ref) => null);

// App lifecycle provider
final appLifecycleProvider =
    StateNotifierProvider<AppLifecycleNotifier, AppLifecycleState>((ref) {
      return AppLifecycleNotifier();
    });

class AppLifecycleNotifier extends StateNotifier<AppLifecycleState> {
  AppLifecycleNotifier() : super(AppLifecycleState.resumed);

  void updateState(AppLifecycleState newState) {
    state = newState;
  }
}
