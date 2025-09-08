// lib/features/auth/presentation/providers/auth_state_notifier.dart

import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/biometric_auth_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../../../core/usecases/usecase.dart';
import 'auth_provider.dart';

class AuthStateNotifier extends StateNotifier<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final BiometricAuthUseCase _biometricAuthUseCase;
  final CheckBiometricAvailabilityUseCase _checkBiometricAvailabilityUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  AuthStateNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required BiometricAuthUseCase biometricAuthUseCase,
    required CheckBiometricAvailabilityUseCase
    checkBiometricAvailabilityUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
  }) : _loginUseCase = loginUseCase,
       _registerUseCase = registerUseCase,
       _logoutUseCase = logoutUseCase,
       _biometricAuthUseCase = biometricAuthUseCase,
       _checkBiometricAvailabilityUseCase = checkBiometricAvailabilityUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       super(const AuthState());

  // Initialize auth state
  Future<void> initialize() async {
    await _checkBiometricAvailability();
    // Check if user is already authenticated
    // This would typically load from secure storage
  }

  // Login with email and password
  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = false,
    String? deviceId,
    String? deviceName,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final params = LoginParams(
      email: email,
      password: password,
      deviceId: deviceId,
      deviceName: deviceName,
    );

    final result = await _loginUseCase(params);

    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message,
        isAuthenticated: false,
      ),
      (user) => state = state.copyWith(
        isLoading: false,
        user: user,
        isAuthenticated: true,
        error: null,
      ),
    );
  }

  // Register new user
  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String organizationName,
    String role = 'attendee',
    String? phoneNumber,
    String? departmentId,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final params = RegisterParams(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      organizationName: organizationName,
      role: role,
      phoneNumber: phoneNumber,
      departmentId: departmentId,
    );

    final result = await _registerUseCase(params);

    result.fold(
      (failure) => state = state.copyWith(
        isLoading: false,
        error: failure.message,
        isAuthenticated: false,
      ),
      (user) => state = state.copyWith(
        isLoading: false,
        user: user,
        isAuthenticated: true,
        error: null,
      ),
    );
  }

  // Logout
  Future<void> logout() async {
    state = state.copyWith(isLoading: true);

    final result = await _logoutUseCase(NoParams());

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, error: failure.message),
      (_) => state = const AuthState(),
    );
  }

  // Biometric authentication
  Future<void> authenticateWithBiometrics() async {
    if (!state.biometricAvailable || !state.biometricEnabled) {
      state = state.copyWith(
        error: 'Biometric authentication not available or not enabled',
      );
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    final result = await _biometricAuthUseCase(NoParams());

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, error: failure.message),
      (success) {
        if (success) {
          // Load user data from secure storage after successful biometric auth
          _loadUserFromStorage();
        } else {
          state = state.copyWith(
            isLoading: false,
            error: 'Biometric authentication failed',
          );
        }
      },
    );
  }

  // Check biometric availability
  Future<void> _checkBiometricAvailability() async {
    final result = await _checkBiometricAvailabilityUseCase(NoParams());
    result.fold(
      (failure) => state = state.copyWith(biometricAvailable: false),
      (available) => state = state.copyWith(biometricAvailable: available),
    );
  }

  // Load user from storage (placeholder - implement based on your storage solution)
  Future<void> _loadUserFromStorage() async {
    // Implementation would load user data from secure storage
    // and update the state accordingly
  }

  // Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  // Enable/disable biometric authentication
  void setBiometricEnabled(bool enabled) {
    state = state.copyWith(biometricEnabled: enabled);
  }

  // Reset password
  Future<void> resetPassword(String email) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _resetPasswordUseCase(email);

    result.fold(
      (failure) =>
          state = state.copyWith(isLoading: false, error: failure.message),
      (_) => state = state.copyWith(isLoading: false, error: null),
    );
  }
}