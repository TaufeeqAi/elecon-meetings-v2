import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter/foundation.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
    if (kDebugMode) {
      debugPrint('LoginUseCase: Executing login use case for email: ${params.email}');
    }
    
    final result = await _repository.login(
      email: params.email,
      password: params.password,
      rememberMe: params.rememberMe,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
    );
    
    if (kDebugMode) {
      result.fold(
        (failure) => debugPrint('LoginUseCase: Login failed with failure: $failure'),
        (user) => debugPrint('LoginUseCase: Login successful for user: ${user.email}'),
      );
    }
    
    return result;
  }
}

class LoginParams {
  final String email;
  final String password;
  final bool rememberMe;
  final String? deviceId;
  final String? deviceName;

  const LoginParams({
    required this.email,
    required this.password,
    this.rememberMe = false,
    this.deviceId,
    this.deviceName,
  });
}
