// lib/core/error/error_handler.dart
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

import 'exceptions.dart';
import 'failures.dart';

class ErrorHandler {
  static final Logger _logger = Logger('ErrorHandler');

  static void initialize() {
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) {
      if (kDebugMode) {
        debugPrint('${record.level.name}: ${record.time}: ${record.message}');
      }
      // In production, send logs to crash reporting service
    });
  }

  static void logError(
    dynamic error,
    StackTrace? stackTrace, {
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    final message = _buildErrorMessage(error, context, additionalData);

    if (kDebugMode) {
      debugPrint('❌ Error: $message');
      if (stackTrace != null) {
        debugPrintStack(stackTrace: stackTrace);
      }
    }

    _logger.severe(message, error, stackTrace);

    // In production, send to crash reporting service
    // FirebaseCrashlytics.instance.recordError(error, stackTrace);
  }

  static void logWarning(
    String message, {
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    final fullMessage = _buildMessage(message, context, additionalData);

    if (kDebugMode) {
      debugPrint('⚠️ Warning: $fullMessage');
    }

    _logger.warning(fullMessage);
  }

  static void logInfo(
    String message, {
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    final fullMessage = _buildMessage(message, context, additionalData);

    if (kDebugMode) {
      debugPrint('ℹ️ Info: $fullMessage');
    }

    _logger.info(fullMessage);
  }

  static String _buildErrorMessage(
    dynamic error,
    String? context,
    Map<String, dynamic>? additionalData,
  ) {
    final buffer = StringBuffer();

    if (context != null) {
      buffer.write('[$context] ');
    }

    buffer.write(error.toString());

    if (additionalData != null && additionalData.isNotEmpty) {
      buffer.write(' | Data: $additionalData');
    }

    return buffer.toString();
  }

  static String _buildMessage(
    String message,
    String? context,
    Map<String, dynamic>? additionalData,
  ) {
    final buffer = StringBuffer();

    if (context != null) {
      buffer.write('[$context] ');
    }

    buffer.write(message);

    if (additionalData != null && additionalData.isNotEmpty) {
      buffer.write(' | Data: $additionalData');
    }

    return buffer.toString();
  }

  static Failure mapExceptionToFailure(Exception exception) {
    if (exception is ApiException) {
      switch (exception.type) {
        case ApiExceptionType.network:
        case ApiExceptionType.timeout:
          return NetworkFailure(
            message: exception.message,
            code: exception.statusCode,
          );
        case ApiExceptionType.server:
          return ServerFailure(
            message: exception.message,
            code: exception.statusCode,
          );
        case ApiExceptionType.unauthorized:
          return AuthFailure(
            message: exception.message,
            code: exception.statusCode,
            type: AuthExceptionType.tokenExpired,
          );
        default:
          return UnknownFailure(
            message: exception.message,
            code: exception.statusCode,
          );
      }
    } else if (exception is ValidationException) {
      return ValidationFailure(
        message: exception.message,
        fieldErrors: exception.errors,
      );
    } else if (exception is AuthException) {
      return AuthFailure(message: exception.message, type: exception.type);
    } else if (exception is CacheException || exception is StorageException) {
      return CacheFailure(message: exception.toString());
    } else {
      return UnknownFailure(message: exception.toString());
    }
  }
}
