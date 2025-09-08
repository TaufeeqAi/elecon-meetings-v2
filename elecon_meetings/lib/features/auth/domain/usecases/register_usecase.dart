// lib/features/auth/domain/usecases/register_usecase.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase implements UseCase<UserEntity, RegisterParams> {
  final AuthRepository _repository;

  const RegisterUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(RegisterParams params) async {
    return await _repository.register(
      email: params.email,
      password: params.password,
      firstName: params.firstName,
      lastName: params.lastName,
      organizationName: params.organizationName,
      role: params.role,
      phoneNumber: params.phoneNumber,
      departmentId: params.departmentId,
    );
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

  const RegisterParams({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.organizationName,
    this.role = 'attendee',
    this.phoneNumber,
    this.departmentId,
  });
}
