import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/user_dto.dart';
import '../../../../core/error/exceptions.dart'; // Import custom exceptions
import '../../../../core/network/api_client.dart';
import '../../../../core/network/network_test.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(LoginRequest loginRequest);
  Future<UserDto> register(RegisterRequest registerRequest);
  Future<void> logout();
  Future<void> resetPassword(String email);
  Future<LoginResponse> refreshToken(String refreshToken);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl({required this.apiClient});

  Dio get _dio => apiClient.dio;

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Attempting login');
        debugPrint('Login request data: ${loginRequest.toJson()}');
        debugPrint('Dio base URL: ${_dio.options.baseUrl}');
      }
      
      final response = await _dio.post(
        '/auth/login',
        data: loginRequest.toJson(),
      );
      
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Login successful');
        debugPrint('Login response data: ${response.data}');
      }
      
      return LoginResponse.fromJson(response.data!);
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Login failed with error: ${e.message}');
        if (e.response != null) {
          debugPrint('Response status code: ${e.response?.statusCode}');
          debugPrint('Response data: ${e.response?.data}');
        }
      }
      rethrow; // Our ApiClient already handles specific Dio exceptions
    }
  }

  @override
  Future<UserDto> register(RegisterRequest registerRequest) async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Attempting registration');
        debugPrint('Register request data: ${registerRequest.toJson()}');
        debugPrint('Dio base URL: ${_dio.options.baseUrl}');
        
        // Diagnose network issues before making the request
        await NetworkTest.diagnoseNetworkIssue(_dio.options.baseUrl);
      }
      
      final response = await _dio.post(
        '/auth/register',
        data: registerRequest.toJson(),
      );
      
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Registration successful');
        debugPrint('Registration response data: ${response.data}');
      }
      
      // Extract user data from the response
      final responseData = response.data as Map<String, dynamic>;
      final userData = responseData['data'] as Map<String, dynamic>;
      
      // Create a UserDto from the user data
      return UserDto(
        id: userData['user_id'] as String,
        email: userData['email'] as String,
        username: userData['username'] as String,
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Registration failed with error: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        if (e.response != null) {
          debugPrint('Response status code: ${e.response?.statusCode}');
          debugPrint('Response data: ${e.response?.data}');
        }
      }
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Attempting logout');
        debugPrint('Dio base URL: ${_dio.options.baseUrl}');
      }
      
      await _dio.post('/auth/logout');
      
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Logout successful');
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Logout failed with error: ${e.message}');
      }
      rethrow;
    }
  }

  @override
  Future<void> resetPassword(String email) async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Attempting password reset for email: $email');
        debugPrint('Dio base URL: ${_dio.options.baseUrl}');
      }
      
      await _dio.post(
        '/auth/reset-password',
        data: {'email': email},
      );
      
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Password reset request successful');
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Password reset failed with error: ${e.message}');
      }
      rethrow;
    }
  }

  @override
  Future<LoginResponse> refreshToken(String refreshToken) async {
    try {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Attempting token refresh');
        debugPrint('Dio base URL: ${_dio.options.baseUrl}');
      }
      
      final response = await _dio.post(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
      );
      
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Token refresh successful');
        debugPrint('Refresh response data: ${response.data}');
      }
      
      return LoginResponse.fromJson(response.data!);
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('AuthRemoteDataSource: Token refresh failed with error: ${e.message}');
      }
      rethrow;
    }
  }
}
