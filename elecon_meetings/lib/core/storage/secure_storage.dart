// lib/core/storage/secure_storage.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

abstract class SecureStorage {
  Future<void> saveAccessToken(String token);
  Future<String?> getAccessToken();
  Future<void> saveRefreshToken(String token);
  Future<String?> getRefreshToken();
  Future<void> saveUserId(String userId);
  Future<String?> getUserId();
  Future<void> saveBiometricToken(String token);
  Future<String?> getBiometricToken();
  Future<void> clearTokens();
  Future<void> clearAll();
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> delete(String key);
}

@Injectable(as: SecureStorage)
class SecureStorageImpl implements SecureStorage {
  final FlutterSecureStorage _storage;

  SecureStorageImpl(this._storage);

  // Token storage
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  static const String _biometricTokenKey = 'biometric_token';

  @override
  Future<void> saveAccessToken(String token) async {
    try {
      await _storage.write(key: _accessTokenKey, value: token);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving access token: $e');
      }
      rethrow;
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      return await _storage.read(key: _accessTokenKey);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reading access token: $e');
      }
      return null;
    }
  }

  @override
  Future<void> saveRefreshToken(String token) async {
    try {
      await _storage.write(key: _refreshTokenKey, value: token);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving refresh token: $e');
      }
      rethrow;
    }
  }

  @override
  Future<String?> getRefreshToken() async {
    try {
      return await _storage.read(key: _refreshTokenKey);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reading refresh token: $e');
      }
      return null;
    }
  }

  @override
  Future<void> saveUserId(String userId) async {
    try {
      await _storage.write(key: _userIdKey, value: userId);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving user ID: $e');
      }
      rethrow;
    }
  }

  @override
  Future<String?> getUserId() async {
    try {
      return await _storage.read(key: _userIdKey);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reading user ID: $e');
      }
      return null;
    }
  }

  @override
  Future<void> saveBiometricToken(String token) async {
    try {
      await _storage.write(key: _biometricTokenKey, value: token);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error saving biometric token: $e');
      }
      rethrow;
    }
  }

  @override
  Future<String?> getBiometricToken() async {
    try {
      return await _storage.read(key: _biometricTokenKey);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reading biometric token: $e');
      }
      return null;
    }
  }

  @override
  Future<void> clearTokens() async {
    try {
      await _storage.delete(key: _accessTokenKey);
      await _storage.delete(key: _refreshTokenKey);
      await _storage.delete(key: _biometricTokenKey);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error clearing tokens: $e');
      }
      rethrow;
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error clearing all secure storage: $e');
      }
      rethrow;
    }
  }

  // Generic methods for custom data
  @override
  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error writing to secure storage: $e');
      }
      rethrow;
    }
  }

  @override
  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reading from secure storage: $e');
      }
      return null;
    }
  }

  @override
  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error deleting from secure storage: $e');
      }
      rethrow;
    }
  }
}
