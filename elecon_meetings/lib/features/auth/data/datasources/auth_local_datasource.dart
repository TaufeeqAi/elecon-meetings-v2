import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:elecon_meetings/core/storage/secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/user_dto.dart';

abstract class AuthLocalDataSource {
  Future<bool> authenticateWithBiometrics();
  Future<bool> checkBiometricAvailability();
  Future<void> saveAccessToken(String token);
  Future<void> saveRefreshToken(String token);
  Future<void> saveUser(UserDto user);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<UserDto?> getUser();
  Future<void> clearAll();
}

@Injectable(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorage secureStorage;
  final LocalAuthentication auth;

  AuthLocalDataSourceImpl({
    required this.secureStorage,
    required this.auth,
  });

  static const _userKey = 'user_data';

  @override
  Future<bool> authenticateWithBiometrics() async {
    // Skip biometric authentication on web platform
    if (kIsWeb) {
      return true; // Auto-approve on web
    }

    final canAuthenticate = await checkBiometricAvailability();
    if (!canAuthenticate) return false;

    return await auth.authenticate(
      localizedReason: 'Please authenticate to proceed',
      options: const AuthenticationOptions(
        stickyAuth: true,
      ),
    );
  }

  @override
  Future<bool> checkBiometricAvailability() async {
    // Biometrics not available on web
    if (kIsWeb) {
      return false;
    }
    
    return await auth.canCheckBiometrics;
  }

  @override
  Future<void> saveAccessToken(String token) async {
    await secureStorage.saveAccessToken(token);
  }

  @override
  Future<void> saveRefreshToken(String token) async {
    await secureStorage.saveRefreshToken(token);
  }

  @override
  Future<void> saveUser(UserDto user) async {
    await secureStorage.write(_userKey, jsonEncode(user.toJson()));
  }

  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.getRefreshToken();
  }

  @override
  Future<UserDto?> getUser() async {
    final userJson = await secureStorage.read(_userKey);
    if (userJson == null) return null;
    return UserDto.fromJson(jsonDecode(userJson));
  }

  @override
  Future<void> clearAll() async {
    await secureStorage.clearAll();
  }
}
