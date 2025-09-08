// lib/features/auth/domain/usecases/refresh_token_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/auth_repository.dart';

@injectable
class RefreshTokenUseCase implements UseCase<String, NoParams> {
  final AuthRepository _repository;

  const RefreshTokenUseCase(this._repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await _repository.refreshToken();
  }
}
