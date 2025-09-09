import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/user_dto.dart';
import '../../../../core/error/exceptions.dart'; // Import custom exceptions

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(LoginRequest loginRequest);
  Future<UserDto> register(RegisterRequest registerRequest);
  Future<void> logout();
  Future<void> resetPassword(String email);
  Future<LoginResponse> refreshToken(String refreshToken);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    try {
      final response = await dio.post(
        '/api/v1/auth/login',
        data: loginRequest.toJson(),
      );
      return LoginResponse.fromJson(response.data!);
    } on DioException {
      rethrow; // Our ApiClient already handles specific Dio exceptions
    }
  }

  @override
  Future<UserDto> register(RegisterRequest registerRequest) async {
    try {
      final response = await dio.post(
        'auth/register',
        data: registerRequest.toJson(),
      );
      // Assuming the backend returns the new UserDto on successful registration
      return UserDto.fromJson(response.data!);
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dio.post('/api/v1/auth/logout');
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      await dio.post(
        '/api/v1/auth/reset-password',
        data: {'email': email},
      );
    } on DioException {
      rethrow;
    }
  }

  @override
  Future<LoginResponse> refreshToken(String refreshToken) async {
    try {
      final response = await dio.post(
        '/api/v1/auth/refresh',
        data: {'refresh_token': refreshToken},
      );
      return LoginResponse.fromJson(response.data!);
    } on DioException {
      rethrow;
    }
  }
}
