import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../injection.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/biometric_auth_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/refresh_token_usecase.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state_notifier.dart';

// Providers for use cases
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  // Get the AuthRepository from GetIt (dependency injection)
  return getIt<AuthRepository>();
});

final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(ref.watch(authRepositoryProvider));
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.watch(authRepositoryProvider));
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  return LogoutUseCase(ref.watch(authRepositoryProvider));
});

final biometricAuthUseCaseProvider = Provider<BiometricAuthUseCase>((ref) {
  return BiometricAuthUseCase(ref.watch(authRepositoryProvider));
});

final checkBiometricAvailabilityUseCaseProvider =
    Provider<CheckBiometricAvailabilityUseCase>((ref) {
  return CheckBiometricAvailabilityUseCase(ref.watch(authRepositoryProvider));
});

final resetPasswordUseCaseProvider = Provider<ResetPasswordUseCase>((ref) {
  return ResetPasswordUseCase(ref.watch(authRepositoryProvider));
});

final refreshTokenUseCaseProvider = Provider<RefreshTokenUseCase>((ref) {
  return RefreshTokenUseCase(ref.watch(authRepositoryProvider));
});

// Auth State
class AuthState {
  final UserEntity? user;
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;
  final bool biometricAvailable;
  final bool biometricEnabled;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.error,
    this.biometricAvailable = false,
    this.biometricEnabled = false,
  });

  AuthState copyWith({
    UserEntity? user,
    bool? isLoading,
    bool? isAuthenticated,
    String? error,
    bool? biometricAvailable,
    bool? biometricEnabled,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      error: error,
      biometricAvailable: biometricAvailable ?? this.biometricAvailable,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    );
  }
}

// Providers
final authStateNotifierProvider =
    StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  return AuthStateNotifier(
    loginUseCase: ref.watch(loginUseCaseProvider),
    registerUseCase: ref.watch(registerUseCaseProvider),
    logoutUseCase: ref.watch(logoutUseCaseProvider),
    biometricAuthUseCase: ref.watch(biometricAuthUseCaseProvider),
    checkBiometricAvailabilityUseCase: ref.watch(
      checkBiometricAvailabilityUseCaseProvider,
    ),
    resetPasswordUseCase: ref.watch(resetPasswordUseCaseProvider),
    refreshTokenUseCase: ref.watch(refreshTokenUseCaseProvider),
  );
});

// Convenience providers
final authStateProvider = Provider<AuthState>((ref) {
  return ref.watch(authStateNotifierProvider);
});

final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authStateNotifierProvider).user;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authStateNotifierProvider).isAuthenticated;
});

final isLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authStateNotifierProvider).isLoading;
});
