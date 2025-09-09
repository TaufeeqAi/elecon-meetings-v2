// lib/features/auth/domain/usecases/register_usecase.dart

import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@Injectable()
class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository _repository;

  const RegisterUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(RegisterParams params) async {
    if (kDebugMode) {
      debugPrint('RegisterUseCase: Executing register use case for email: ${params.email}');
    }
    
    final result = await _repository.register(
      email: params.email,
      password: params.password,
      firstName: params.firstName,
      lastName: params.lastName,
      organizationName: params.organizationName,
      role: params.role,
      phoneNumber: params.phoneNumber,
      departmentId: params.departmentId,
      username: params.username,
      confirmPassword: params.confirmPassword,
    );
    
    if (kDebugMode) {
      result.fold(
        (failure) => debugPrint('RegisterUseCase: Registration failed with failure: $failure'),
        (user) => debugPrint('RegisterUseCase: Registration successful for user: ${user.email}'),
      );
    }
    
    return result;
  }
}

class RegisterParams {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String organizationName;
  final String role;
  final String? phoneNumber;
  final String? departmentId;
  final String username;
  final String confirmPassword;

  const RegisterParams({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.organizationName,
    required this.confirmPassword,
    required this.username,
    this.role = 'attendee',
    this.phoneNumber,
    this.departmentId,
  });
  
  String get fullName => '$firstName $lastName';
}
