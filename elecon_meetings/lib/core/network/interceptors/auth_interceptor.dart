// lib/core/network/interceptors/auth_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../storage/secure_storage.dart';

@injectable
class AuthInterceptor extends Interceptor {
  final SecureStorage _secureStorage;

  AuthInterceptor(this._secureStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      // Get access token from secure storage
      final token = await _secureStorage.getAccessToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      // Add request ID for tracking
      options.headers['X-Request-ID'] = _generateRequestId();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Auth interceptor error: $e');
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 unauthorized errors
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = await _secureStorage.getRefreshToken();

        if (refreshToken != null && refreshToken.isNotEmpty) {
          // Attempt to refresh token
          final newToken = await _refreshToken(refreshToken);

          if (newToken != null) {
            // Retry original request with new token
            final clonedRequest = await _retryRequest(err, newToken);
            handler.resolve(clonedRequest);
            return;
          }
        }

        // Clear tokens if refresh failed
        await _secureStorage.clearTokens();
      } catch (e) {
        if (kDebugMode) {
          debugPrint('Token refresh error: $e');
        }
      }
    }

    handler.next(err);
  }

  String _generateRequestId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  Future<String?> _refreshToken(String refreshToken) async {
    try {
      final dio = Dio();
      final response = await dio.post(
        '/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'] as String?;
        final newRefreshToken = response.data['refresh_token'] as String?;

        if (newAccessToken != null) {
          await _secureStorage.saveAccessToken(newAccessToken);
          if (newRefreshToken != null) {
            await _secureStorage.saveRefreshToken(newRefreshToken);
          }
          return newAccessToken;
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Token refresh request failed: $e');
      }
    }
    return null;
  }

  Future<Response> _retryRequest(DioException err, String newToken) async {
    final requestOptions = err.requestOptions;
    requestOptions.headers['Authorization'] = 'Bearer $newToken';

    final dio = Dio();
    return await dio.fetch(requestOptions);
  }
}
