import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import 'package:flutter/services.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
    bool rememberMe = false,
    String? deviceId,
    String? deviceName,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Attempting login for email: $email');
      }

      // Generate a device ID if not provided
      final finalDeviceId = deviceId ?? _generateDeviceId();
      final finalDeviceName = deviceName ?? _getDeviceName();

      final loginRequest = LoginRequest(
        email: email,
        password: password,
        rememberMe: rememberMe,
        deviceId: finalDeviceId,
        deviceName: finalDeviceName,
      );
      final loginResponse = await remoteDataSource.login(loginRequest);

      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Login successful, saving tokens locally');
      }

      // Save tokens and user data locally
      await localDataSource.saveAccessToken(loginResponse.accessToken);
      await localDataSource.saveRefreshToken(loginResponse.refreshToken);
      await localDataSource.saveUser(loginResponse.user);

      final userEntity = loginResponse.user.toEntity();

      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Login process completed successfully');
      }

      return Right(userEntity);
    } on ServerException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Login failed with server exception: ${e.message}');
      }
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Login failed with cache exception: ${e.message}');
      }
      return Left(CacheFailure(message: e.message));
    }
  }

  /// Generates a unique device ID
  String _generateDeviceId() {
    // In a real app, you might use a more sophisticated method to generate a unique ID
    // For now, we'll use a simple timestamp-based ID
    return 'device_${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Gets a device name
  String _getDeviceName() {
    // In a real app, you might get the actual device name
    // For now, we'll use a generic name
    return 'Web Browser';
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String organizationName,
    String role = 'attendee',
    String? phoneNumber,
    String? departmentId,
    String? username,
    String? confirmPassword,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Attempting registration for email: $email');
      }

      // Use email as username if not provided
      final finalUsername = username ?? email;

      // Use password as confirm password if not provided
      final finalConfirmPassword = confirmPassword ?? password;
      
      // Combine first and last name for full name
      final fullName = '$firstName $lastName';

      final registerRequest = RegisterRequest(
        email: email,
        password: password,
        fullName: fullName,
        organizationName: organizationName,
        role: role,
        phoneNumber: phoneNumber,
        departmentId: departmentId,
        username: finalUsername,
        confirmPassword: finalConfirmPassword,
      );
      final userDto = await remoteDataSource.register(registerRequest);

      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Registration successful');
      }

      final userEntity = userDto.toEntity();
      return Right(userEntity);
    } on ServerException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Registration failed with server exception: ${e.message}');
      }
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Registration failed with cache exception: ${e.message}');
      }
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Attempting logout');
      }

      await remoteDataSource.logout();

      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Logout successful, clearing local storage');
      }

      // Clear local storage
      await localDataSource.clearAll();
      return const Right(null);
    } on ServerException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Logout failed with server exception: ${e.message}');
      }
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> biometricAuth() async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Attempting biometric authentication');
      }

      final result = await localDataSource.authenticateWithBiometrics();

      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Biometric authentication result: $result');
      }

      return Right(result);
    } on PlatformException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Biometric authentication failed with platform exception: ${e.message}');
      }

      return Left(PlatformFailure(
          message: e.message ?? 'An unknown platform error occurred'));
    }
  }

  @override
  Future<Either<Failure, bool>> checkBiometricAvailability() async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Checking biometric availability');
      }

      final result = await localDataSource.checkBiometricAvailability();

      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Biometric availability result: $result');
      }

      return Right(result);
    } on PlatformException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Biometric availability check failed with platform exception: ${e.message}');
      }

      return Left(PlatformFailure(
          message: e.message ?? 'An unknown platform error occurred'));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    try {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Attempting password reset for email: $email');
      }

      await remoteDataSource.resetPassword(email);

      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Password reset request successful');
      }

      return const Right(null);
    } on ServerException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Password reset failed with server exception: ${e.message}');
      }

      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> refreshToken() async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRepositoryImpl: Attempting token refresh');
      }

      final refreshToken = await localDataSource.getRefreshToken();
      if (refreshToken == null) {
        if (kDebugMode) {
          debugPrint('AuthRepositoryImpl: No refresh token found');
        }

        return Left(CacheFailure(message: 'No refresh token found.'));
      }

      final loginResponse = await remoteDataSource.refreshToken(refreshToken);

      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Token refresh successful, saving new tokens');
      }

      // Save new tokens locally
      await localDataSource.saveAccessToken(loginResponse.accessToken);
      await localDataSource.saveRefreshToken(loginResponse.refreshToken);
      await localDataSource.saveUser(loginResponse.user);

      return Right(loginResponse.accessToken);
    } on ServerException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Token refresh failed with server exception: ${e.message}');
      }

      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      if (kDebugMode) {
        debugPrint(
            'AuthRepositoryImpl: Token refresh failed with cache exception: ${e.message}');
      }

      return Left(CacheFailure(message: e.message));
    }
  }
}
