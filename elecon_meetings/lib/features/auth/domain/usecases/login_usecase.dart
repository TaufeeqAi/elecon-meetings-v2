import 'package:dartz/dartz.dart';
import 'package:elecon_meetings/core/error/failures.dart';
import 'package:elecon_meetings/core/usecases/usecase.dart';
import 'package:injectable/injectable.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginUseCase implements UseCase<UserEntity, LoginParams> {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  @override
  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
    return await _repository.login(
      email: params.email,
      password: params.password,
      rememberMe: params.rememberMe,
      deviceId: params.deviceId,
      deviceName: params.deviceName,
    );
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
