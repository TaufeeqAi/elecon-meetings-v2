// lib/core/network/interceptors/retry_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../config/app_config.dart';

class RetryInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (_shouldRetry(err)) {
      final retryAttempts =
          err.requestOptions.extra['retry_attempts'] as int? ?? 0;

      if (retryAttempts < AppConfig.retryAttempts) {
        err.requestOptions.extra['retry_attempts'] = retryAttempts + 1;

        if (kDebugMode) {
          debugPrint(
            '🔄 Retrying request (${retryAttempts + 1}/${AppConfig.retryAttempts}): ${err.requestOptions.path}',
          );
        }

        // Wait before retrying with exponential backoff
        await Future.delayed(
          Duration(milliseconds: 1000 * (retryAttempts + 1)),
        );

        try {
          final dio = Dio();
          final response = await dio.fetch(err.requestOptions);
          handler.resolve(response);
          return;
        } catch (e) {
          // If retry fails, continue with original error
        }
      }
    }

    handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    // Retry on network errors and certain HTTP status codes
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError ||
        (err.response?.statusCode != null && err.response!.statusCode! >= 500);
  }
}
