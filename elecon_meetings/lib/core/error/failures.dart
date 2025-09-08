// lib/core/error/failures.dart
import 'package:equatable/equatable.dart';

import 'exceptions.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? code;

  const Failure({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message, super.code});
}

class ValidationFailure extends Failure {
  final Map<String, String>? fieldErrors;

  const ValidationFailure({
    required super.message,
    super.code,
    this.fieldErrors,
  });

  @override
  List<Object?> get props => [message, code, fieldErrors];
}

class AuthFailure extends Failure {
  final AuthExceptionType type;

  const AuthFailure({required super.message, super.code, required this.type});

  @override
  List<Object?> get props => [message, code, type];
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}

class PlatformFailure extends Failure {
  const PlatformFailure({required super.message, super.code});
}
