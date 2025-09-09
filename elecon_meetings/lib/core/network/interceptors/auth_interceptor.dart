import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:elecon_meetings/core/config/app_config.dart';

import '../../storage/secure_storage.dart';

@injectable
class AuthInterceptor extends Interceptor {
  final SecureStorage _secureStorage;
  late final Dio _tokenDio;

  AuthInterceptor(this._secureStorage) {
    // Dedicated Dio instance for refresh token requests (prevents infinite loops)
    _tokenDio = Dio(BaseOptions(
      baseUrl: AppConfig.baseUrl,
      connectTimeout: AppConfig.timeout,
      receiveTimeout: AppConfig.timeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
  }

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
      options.headers['X-Request-ID'] =
          DateTime.now().microsecondsSinceEpoch.toString();

      // 🔎 Debug log
      if (kDebugMode) {
        debugPrint(
            "➡️ [REQUEST] ${options.method} ${options.baseUrl}${options.path}");
        debugPrint("Headers: ${options.headers}");
        if (options.data != null) {
          debugPrint("Body: ${options.data}");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Auth interceptor error: $e');
      }
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
          "⬅️ [RESPONSE] ${response.statusCode} ${response.requestOptions.method} "
          "${response.requestOptions.baseUrl}${response.requestOptions.path}");
      debugPrint("Response data: ${response.data}");
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      debugPrint("‼️ [ERROR] ${err.response?.statusCode} "
          "${err.requestOptions.method} ${err.requestOptions.baseUrl}${err.requestOptions.path}");
      debugPrint("Error message: ${err.message}");
      debugPrint("Response: ${err.response?.data}");
    }

    // Handle 401 unauthorized → try refresh token
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = await _secureStorage.getRefreshToken();
        final isRefreshPath = err.requestOptions.path.contains('/auth/refresh');

        if (refreshToken != null && refreshToken.isNotEmpty && !isRefreshPath) {
          debugPrint('401 Unauthorized, attempting to refresh token...');

          final newToken = await _refreshToken(refreshToken);

          if (newToken != null) {
            // Retry original request with new token
            final clonedRequest =
                await _retryRequest(err.requestOptions, newToken);
            handler.resolve(clonedRequest);
            return;
          }
        }

        // If refresh failed or no token → clear tokens (logout)
        await _secureStorage.clearTokens();
      } catch (e) {
        if (kDebugMode) {
          debugPrint('Token refresh failed: $e');
        }
      }
    }

    handler.next(err);
  }

  Future<String?> _refreshToken(String refreshToken) async {
    try {
      final response = await _tokenDio.post(
        '/api/v1/auth/refresh',
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        final newAccessToken = response.data['access_token'] as String?;
        final newRefreshToken = response.data['refresh_token'] as String?;

        if (newAccessToken != null) {
          await _secureStorage.saveAccessToken(newAccessToken);
          if (newRefreshToken != null) {
            await _secureStorage.saveRefreshToken(newRefreshToken);
          }

          if (kDebugMode) {
            debugPrint("🔄 Token refreshed successfully");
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

  Future<Response<dynamic>> _retryRequest(
      RequestOptions requestOptions, String newToken) async {
    final newOptions = requestOptions.copyWith(
      headers: {
        ...requestOptions.headers,
        'Authorization': 'Bearer $newToken',
      },
    );

    if (kDebugMode) {
      debugPrint(
          "🔁 Retrying request: ${newOptions.method} ${newOptions.baseUrl}${newOptions.path}");
    }

    return await _tokenDio.fetch(newOptions);
  }
}
