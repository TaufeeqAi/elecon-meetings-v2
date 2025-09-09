import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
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
      final loginRequest = LoginRequest(
        email: email,
        password: password,
        deviceId: deviceId,
        deviceName: deviceName,
      );
      final loginResponse = await remoteDataSource.login(loginRequest);

      // Save tokens and user data locally
      await localDataSource.saveAccessToken(loginResponse.accessToken);
      await localDataSource.saveRefreshToken(loginResponse.refreshToken);
      await localDataSource.saveUser(loginResponse.user);

      final userEntity = loginResponse.user.toEntity();

      return Right(userEntity);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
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
  }) async {
    try {
      final registerRequest = RegisterRequest(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        organizationName: organizationName,
        role: role,
        phoneNumber: phoneNumber,
        departmentId: departmentId,
      );
      final userDto = await remoteDataSource.register(registerRequest);
      final userEntity = userDto.toEntity();
      return Right(userEntity);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      // Clear local storage
      await localDataSource.clearAll();
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> biometricAuth() async {
    try {
      final result = await localDataSource.authenticateWithBiometrics();
      return Right(result);
    } on PlatformException catch (e) {
      return Left(PlatformFailure(
          message: e.message ?? 'An unknown platform error occurred'));
    }
  }

  @override
  Future<Either<Failure, bool>> checkBiometricAvailability() async {
    try {
      final result = await localDataSource.checkBiometricAvailability();
      return Right(result);
    } on PlatformException catch (e) {
      return Left(PlatformFailure(
          message: e.message ?? 'An unknown platform error occurred'));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(String email) async {
    try {
      await remoteDataSource.resetPassword(email);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> refreshToken() async {
    try {
      final refreshToken = await localDataSource.getRefreshToken();
      if (refreshToken == null) {
        return Left(CacheFailure(message: 'No refresh token found.'));
      }
      final loginResponse = await remoteDataSource.refreshToken(refreshToken);
      // Save new tokens locally
      await localDataSource.saveAccessToken(loginResponse.accessToken);
      await localDataSource.saveRefreshToken(loginResponse.refreshToken);
      await localDataSource.saveUser(loginResponse.user);
      return Right(loginResponse.accessToken);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    }
  }
}
