import 'package:injectable/injectable.dart';
import 'package:elecon_meetings/core/storage/secure_storage.dart';

abstract class AuthLocalDataSource {
  Future<bool> authenticateWithBiometrics();
  Future<bool> checkBiometricAvailability();
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
}

@Injectable(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorage secureStorage;
  String? _mockToken; // For mock implementation

  AuthLocalDataSourceImpl({required this.secureStorage});

  @override
  Future<bool> authenticateWithBiometrics() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 300)); // Simulate processing delay
    // For mock, let's assume biometric authentication is available and successful
    return true;
  }

  @override
  Future<bool> checkBiometricAvailability() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 200)); // Simulate processing delay
    // For mock, let's assume biometric authentication is available
    return true;
  }

  @override
  Future<void> saveToken(String token) async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 100)); // Simulate storage delay
    _mockToken = token;
    // In a real implementation, you would save to secure storage:
    // await secureStorage.saveAccessToken(token);
  }

  @override
  Future<String?> getToken() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 100)); // Simulate retrieval delay
    return _mockToken;
    // In a real implementation, you would retrieve from secure storage:
    // return await secureStorage.getAccessToken();
  }

  @override
  Future<void> deleteToken() async {
    // Mock implementation for testing
    await Future.delayed(Duration(milliseconds: 100)); // Simulate deletion delay
    _mockToken = null;
    // In a real implementation, you would delete from secure storage:
    // await secureStorage.clearTokens();
  }
}