// lib/core/error/exceptions.dart
import 'package:dio/dio.dart';

enum ApiExceptionType {
  network,
  timeout,
  unauthorized,
  client,
  server,
  cancel,
  unknown,
}

class ApiException implements Exception {
  final String message;
  final int statusCode;
  final ApiExceptionType type;
  final dynamic data;

  const ApiException({
    required this.message,
    required this.statusCode,
    required this.type,
    this.data,
  });

  @override
  String toString() {
    return 'ApiException(message: $message, statusCode: $statusCode, type: $type)';
  }

  bool get isNetworkError => type == ApiExceptionType.network;
  bool get isTimeoutError => type == ApiExceptionType.timeout;
  bool get isUnauthorized => type == ApiExceptionType.unauthorized;
  bool get isClientError => type == ApiExceptionType.client;
  bool get isServerError => type == ApiExceptionType.server;
  bool get isCancellation => type == ApiExceptionType.cancel;
}

class CacheException implements Exception {
  final String message;
  final String? key;

  const CacheException({required this.message, this.key});

  @override
  String toString() {
    return 'CacheException(message: $message, key: $key)';
  }
}

class StorageException implements Exception {
  final String message;
  final String? operation;

  const StorageException({required this.message, this.operation});

  @override
  String toString() {
    return 'StorageException(message: $message, operation: $operation)';
  }
}

class WebSocketException implements Exception {
  final String message;
  final int? code;

  const WebSocketException(this.message, {this.code});

  @override
  String toString() {
    return 'WebSocketException(message: $message, code: $code)';
  }
}

class ValidationException implements Exception {
  final String message;
  final String? field;
  final Map<String, String>? errors;

  const ValidationException({required this.message, this.field, this.errors});

  @override
  String toString() {
    return 'ValidationException(message: $message, field: $field, errors: $errors)';
  }
}

class AuthException implements Exception {
  final String message;
  final AuthExceptionType type;

  const AuthException({required this.message, required this.type});

  @override
  String toString() {
    return 'AuthException(message: $message, type: $type)';
  }
}

enum AuthExceptionType {
  invalidCredentials,
  tokenExpired,
  biometricNotAvailable,
  biometricNotEnabled,
  userNotFound,
  accountLocked,
  unknown,
}

class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({required this.message, this.statusCode});

  factory ServerException.fromDioError(DioException dioError) {
    return ServerException(
      message: dioError.message ?? 'An unexpected error occurred',
      statusCode: dioError.response?.statusCode,
    );
  }
}

class NetworkException implements Exception {
  final String message;
  final String? errorCode;

  const NetworkException(this.message, {this.errorCode});

  factory NetworkException.fromDioError(dynamic dioError) {
    // Assuming Dio package - adjust based on actual HTTP client
    switch (dioError.type?.toString()) {
      case 'connectionTimeout':
      case 'sendTimeout':
      case 'receiveTimeout':
        return const NetworkException('Connection timeout');
      case 'cancel':
        return const NetworkException('Request was cancelled');
      default:
        return NetworkException(
          dioError.message ?? 'Network error occurred',
          errorCode: dioError.response?.statusCode?.toString(),
        );
    }
  }
  @override
  String toString() => 'NetworkException: $message';
}
