import 'package:injectable/injectable.dart';
import 'package:dio/dio.dart';
import '../models/login_request.dart';
import '../models/login_response.dart';
import '../models/register_request.dart';
import '../models/user_dto.dart';

abstract class AuthRemoteDataSource {
  Future<LoginResponse> login(LoginRequest loginRequest);
  Future<UserDto> register(RegisterRequest registerRequest);
  Future<void> logout();
  Future<void> resetPassword(String email);
  Future<String> refreshToken();
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 500)); // Simulate network delay
    
    // Return mock data
    return LoginResponse(
      accessToken: 'mock_access_token_12345',
      refreshToken: 'mock_refresh_token_67890',
      expiresIn: 3600, // 1 hour
      tokenType: 'Bearer',
      user: UserDto(
        id: '1',
        email: loginRequest.email,
        firstName: 'John',
        lastName: 'Doe',
        organizationName: 'Elecon Corp',
        role: 'attendee',
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<UserDto> register(RegisterRequest registerRequest) async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 500)); // Simulate network delay
    
    // Return mock data
    return UserDto(
      id: '2',
      email: registerRequest.email,
      firstName: registerRequest.firstName,
      lastName: registerRequest.lastName,
      organizationName: registerRequest.organizationName,
      role: registerRequest.role,
      phoneNumber: registerRequest.phoneNumber,
      departmentId: registerRequest.departmentId,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<void> logout() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 300)); // Simulate network delay
    // No actual implementation needed for mock
  }

  @override
  Future<void> resetPassword(String email) async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 300)); // Simulate network delay
    // No actual implementation needed for mock
  }

  @override
  Future<String> refreshToken() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 300)); // Simulate network delay
    
    // Return mock refresh token
    return 'mock_refreshed_access_token_54321';
  }
}