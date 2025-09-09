import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
    bool rememberMe = false,
    String? deviceId,
    String? deviceName,
  });

  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String organizationName,
    required String username,
    String role = 'attendee',
    String? phoneNumber,
    String? departmentId,
    String? confirmPassword,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, bool>> biometricAuth();

  Future<Either<Failure, bool>> checkBiometricAvailability();

  Future<Either<Failure, void>> resetPassword(String email);

  Future<Either<Failure, String>> refreshToken();
}
