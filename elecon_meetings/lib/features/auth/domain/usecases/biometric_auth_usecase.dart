// lib/features/auth/domain/usecases/biometric_auth_usecase.dart

import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

class BiometricAuthUseCase implements UseCase<bool, NoParams> {
  final AuthRepository _repository;

  const BiometricAuthUseCase(this._repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return await _repository.biometricAuth();
  }
}

class CheckBiometricAvailabilityUseCase implements UseCase<bool, NoParams> {
  final AuthRepository _repository;

  const CheckBiometricAvailabilityUseCase(this._repository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return await _repository.checkBiometricAvailability();
  }
}
