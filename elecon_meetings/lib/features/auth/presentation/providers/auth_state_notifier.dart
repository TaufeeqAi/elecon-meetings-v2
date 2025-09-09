import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/biometric_auth_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/refresh_token_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../providers/auth_provider.dart'; // Make sure this import is correct

/// Manages the authentication state of the application.
class AuthStateNotifier extends StateNotifier<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final BiometricAuthUseCase _biometricAuthUseCase;
  final CheckBiometricAvailabilityUseCase _checkBiometricAvailabilityUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;
  final RefreshTokenUseCase _refreshTokenUseCase;

  AuthStateNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required BiometricAuthUseCase biometricAuthUseCase,
    required CheckBiometricAvailabilityUseCase
        checkBiometricAvailabilityUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
    required RefreshTokenUseCase refreshTokenUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _logoutUseCase = logoutUseCase,
        _biometricAuthUseCase = biometricAuthUseCase,
        _checkBiometricAvailabilityUseCase = checkBiometricAvailabilityUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        _refreshTokenUseCase = refreshTokenUseCase,
        super(const AuthState());

  /// Initializes the authentication state.
  /// Checks for biometric availability and attempts to load a cached user.
  Future<void> initialize() async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Initializing authentication state');
    }
    
    await _checkBiometricAvailability();
    // TODO: Implement logic to load a user from a secure storage solution
    // final cachedUser = await localDataSource.getCachedUser();
    // if (cachedUser != null) {
    //   state = state.copyWith(user: cachedUser, isAuthenticated: true);
    // }
  }

  /// Logs in a user with email and password.
  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = false,
    String? deviceId,
    String? deviceName,
  }) async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting login for email: $email');
    }
    
    state = state.copyWith(isLoading: true, error: null);

    final params = LoginParams(
      email: email,
      password: password,
      rememberMe: rememberMe,
      deviceId: deviceId,
      deviceName: deviceName,
    );

    final result = await _loginUseCase(params);
    
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Login use case completed');
    }

    _updateStateFromAuthResult(result);
  }

  /// Registers a new user.
  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String organizationName,
    required String username,
    String role = 'attendee',
    String? phoneNumber,
    String? departmentId,
  }) async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting registration for email: $email');
    }
    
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
      username: username,
      confirmPassword: password, // Using password as confirm password for now
    );

    final result = await _registerUseCase(params);
    
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Register use case completed');
    }

    _updateStateFromAuthResult(result);
  }

  /// Logs out the current user.
  Future<void> logout() async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting logout');
    }
    
    state = state.copyWith(isLoading: true, error: null);
    final result = await _logoutUseCase(NoParams());

    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Logout failed with failure: $failure');
        }
        state = state.copyWith(
            isLoading: false, error: _mapFailureToMessage(failure));
      },
      (_) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Logout successful');
        }
        state = const AuthState();
      },
    );
  }

  /// Performs biometric authentication.
  Future<void> authenticateWithBiometrics() async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting biometric authentication');
    }
    
    if (!state.biometricAvailable || !state.biometricEnabled) {
      final errorMsg = 'Biometric authentication not available or not enabled';
      if (kDebugMode) {
        debugPrint('AuthStateNotifier: $errorMsg');
      }
      state = state.copyWith(
        error: errorMsg,
      );
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    final result = await _biometricAuthUseCase(NoParams());
    
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Biometric auth use case completed');
    }

    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Biometric auth failed with failure: $failure');
        }
        state = state.copyWith(
            isLoading: false, error: _mapFailureToMessage(failure));
      },
      (success) {
        if (success) {
          if (kDebugMode) {
            debugPrint('AuthStateNotifier: Biometric auth successful');
          }
          // TODO: Load user data from secure storage after successful biometric auth
          // This ensures the user object is available in the state
          state = state.copyWith(
            isLoading: false,
            isAuthenticated: success,
            error: null,
          );
        } else {
          final errorMsg = 'Biometric authentication failed';
          if (kDebugMode) {
            debugPrint('AuthStateNotifier: $errorMsg');
          }
          state = state.copyWith(
            isLoading: false,
            error: errorMsg,
          );
        }
      },
    );
  }

  /// Checks if the device has biometric capability.
  Future<void> _checkBiometricAvailability() async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Checking biometric availability');
    }
    
    final result = await _checkBiometricAvailabilityUseCase(NoParams());
    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Biometric check failed: ${_mapFailureToMessage(failure)}');
        }
        state = state.copyWith(biometricAvailable: false);
      },
      (available) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Biometric availability: $available');
        }
        state = state.copyWith(biometricAvailable: available);
      },
    );
  }

  /// Refreshes the access token using the refresh token.
  Future<void> refreshToken() async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting token refresh');
    }
    
    final result = await _refreshTokenUseCase(NoParams());
    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Token refresh failed: ${_mapFailureToMessage(failure)}');
        }
        state = state.copyWith(
          error: _mapFailureToMessage(failure),
        );
      },
      (newToken) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Token refreshed successfully. New token: $newToken');
        }
        // State update might not be needed here as a new token does not change the user object
      },
    );
  }

  /// Sends a password reset email.
  Future<void> resetPassword(String email) async {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Attempting password reset for email: $email');
    }
    
    state = state.copyWith(isLoading: true, error: null);
    final result = await _resetPasswordUseCase(email);
    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Password reset failed: ${_mapFailureToMessage(failure)}');
        }
        state = state.copyWith(
          isLoading: false,
          error: _mapFailureToMessage(failure),
        );
      },
      (_) {
        final successMsg = 'Password reset link sent to $email.';
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: $successMsg');
        }
        state = state.copyWith(
          isLoading: false,
          error: successMsg,
        );
      },
    );
  }

  /// Clears the current error message from the state.
  void clearError() {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Clearing error message');
    }
    state = state.copyWith(error: null);
  }

  /// Sets the authentication state directly (for testing purposes)
  void setAuthenticated(UserEntity user) {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Setting authenticated state for user: ${user.email}');
    }
    state = state.copyWith(
      isAuthenticated: true,
      user: user,
      isLoading: false,
      error: null,
    );
  }

  /// Sets the authentication state to unauthenticated (for testing purposes)
  void setUnauthenticated() {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Setting unauthenticated state');
    }
    state = const AuthState();
  }

  /// Toggles the local biometric enabled setting.
  void setBiometricEnabled(bool enabled) {
    if (kDebugMode) {
      debugPrint('AuthStateNotifier: Setting biometric enabled to: $enabled');
    }
    state = state.copyWith(biometricEnabled: enabled);
  }

  /// Helper function to update the state based on the result of a login or register use case.
  void _updateStateFromAuthResult(Either<Failure, UserEntity> result) {
    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Authentication failed with failure: $failure');
        }
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: false,
          error: _mapFailureToMessage(failure),
        );
      },
      (user) {
        if (kDebugMode) {
          debugPrint('AuthStateNotifier: Authentication successful for user: ${user.email}');
        }
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
          error: null,
        );
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is CacheFailure) {
      return failure.message;
    } else if (failure is AuthFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred.';
    }
  }
}
