import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../config/app_config.dart';
import '../error/exceptions.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/cors_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

@lazySingleton
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  late final Dio _dio;
  late final AuthInterceptor _authInterceptor;

  Dio get dio => _dio;

  void initialize(AuthInterceptor authInterceptor) {
    _authInterceptor = authInterceptor;
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: AppConfig.timeout,
        receiveTimeout: AppConfig.timeout,
        sendTimeout: AppConfig.timeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        responseType: ResponseType.json,
        validateStatus: (status) => status != null && status < 500,
      ),
    );

    if (kDebugMode) {
      debugPrint('API Client initialized with base URL: ${AppConfig.baseUrl}');
    }

    _setupInterceptors();
  }

  void _setupInterceptors() {
    // Clear existing interceptors
    _dio.interceptors.clear();

    // Add interceptors in order
    _dio.interceptors.addAll([
      CorsInterceptor(), // Add CORS interceptor first
      _authInterceptor,
      RetryInterceptor(),
      LoggingInterceptor(),
      if (AppConfig.enableLogging && kDebugMode)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
    ]);
    
    if (kDebugMode) {
      debugPrint('API Client interceptors setup completed');
    }
  }

  // Generic GET method
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Making GET request to: $path');
        debugPrint('Full URL: ${_dio.options.baseUrl}$path');
      }
      
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      
      if (kDebugMode) {
        debugPrint('GET request successful. Status code: ${response.statusCode}');
      }
      
      return response;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('GET request failed: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        if (e.response != null) {
          debugPrint('Response status code: ${e.response?.statusCode}');
          debugPrint('Response data: ${e.response?.data}');
        }
      }
      throw _handleDioError(e);
    }
  }

  // Generic POST method
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Making POST request to: $path');
        debugPrint('Full URL: ${_dio.options.baseUrl}$path');
        debugPrint('Request data: $data');
      }
      
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      
      if (kDebugMode) {
        debugPrint('POST request successful. Status code: ${response.statusCode}');
      }
      
      return response;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('POST request failed: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        if (e.response != null) {
          debugPrint('Response status code: ${e.response?.statusCode}');
          debugPrint('Response data: ${e.response?.data}');
        }
        // Check for CORS-related errors
        if (e.error?.toString().contains('XMLHttpRequest') == true) {
          debugPrint('This might be a CORS issue. Check your backend CORS configuration.');
          debugPrint('Try adding the following to your FastAPI backend:');
          debugPrint('app.add_middleware(');
          debugPrint('    CORSMiddleware,');
          debugPrint('    allow_origins=["*"],');
          debugPrint('    allow_credentials=True,');
          debugPrint('    allow_methods=["*"],');
          debugPrint('    allow_headers=["*"],');
          debugPrint(')');
        }
      }
      throw _handleDioError(e);
    }
  }

  // Generic PUT method
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Making PUT request to: $path');
        debugPrint('Full URL: ${_dio.options.baseUrl}$path');
      }
      
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      
      if (kDebugMode) {
        debugPrint('PUT request successful. Status code: ${response.statusCode}');
      }
      
      return response;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('PUT request failed: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        // Check for CORS-related errors
        if (e.error?.toString().contains('XMLHttpRequest') == true) {
          debugPrint('This might be a CORS issue. Check your backend CORS configuration.');
          debugPrint('Try adding the following to your FastAPI backend:');
          debugPrint('app.add_middleware(');
          debugPrint('    CORSMiddleware,');
          debugPrint('    allow_origins=["*"],');
          debugPrint('    allow_credentials=True,');
          debugPrint('    allow_methods=["*"],');
          debugPrint('    allow_headers=["*"],');
          debugPrint(')');
        }
      }
      throw _handleDioError(e);
    }
  }

  // Generic DELETE method
  Future<Response<T>> delete<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Making DELETE request to: $path');
        debugPrint('Full URL: ${_dio.options.baseUrl}$path');
      }
      
      final response = await _dio.delete<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      
      if (kDebugMode) {
        debugPrint('DELETE request successful. Status code: ${response.statusCode}');
      }
      
      return response;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('DELETE request failed: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        // Check for CORS-related errors
        if (e.error?.toString().contains('XMLHttpRequest') == true) {
          debugPrint('This might be a CORS issue. Check your backend CORS configuration.');
          debugPrint('Try adding the following to your FastAPI backend:');
          debugPrint('app.add_middleware(');
          debugPrint('    CORSMiddleware,');
          debugPrint('    allow_origins=["*"],');
          debugPrint('    allow_credentials=True,');
          debugPrint('    allow_methods=["*"],');
          debugPrint('    allow_headers=["*"],');
          debugPrint(')');
        }
      }
      throw _handleDioError(e);
    }
  }

  // Generic PATCH method
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('Making PATCH request to: $path');
        debugPrint('Full URL: ${_dio.options.baseUrl}$path');
      }
      
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      
      if (kDebugMode) {
        debugPrint('PATCH request successful. Status code: ${response.statusCode}');
      }
      
      return response;
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint('PATCH request failed: ${e.message}');
        debugPrint('Request URL: ${e.requestOptions.uri}');
        // Check for CORS-related errors
        if (e.error?.toString().contains('XMLHttpRequest') == true) {
          debugPrint('This might be a CORS issue. Check your backend CORS configuration.');
          debugPrint('Try adding the following to your FastAPI backend:');
          debugPrint('app.add_middleware(');
          debugPrint('    CORSMiddleware,');
          debugPrint('    allow_origins=["*"],');
          debugPrint('    allow_credentials=True,');
          debugPrint('    allow_methods=["*"],');
          debugPrint('    allow_headers=["*"],');
          debugPrint(')');
        }
      }
      throw _handleDioError(e);
    }
  }

  // Handle Dio errors
  Exception _handleDioError(DioException error) {
    final responseData = error.response?.data;
    String errorMessage = 'Something went wrong';

    // Check if the response body contains a specific error message from the backend
    if (responseData is Map<String, dynamic> &&
        responseData.containsKey('detail')) {
      errorMessage = responseData['detail'].toString();
    }

    if (kDebugMode) {
      debugPrint('Handling Dio error: ${error.type}');
      debugPrint('Error message: $errorMessage');
      if (error.response != null) {
        debugPrint('Response status code: ${error.response?.statusCode}');
        debugPrint('Response data: ${error.response?.data}');
      }
      // Check for CORS-related errors
      if (error.error?.toString().contains('XMLHttpRequest') == true) {
        debugPrint('This might be a CORS issue. Check your backend CORS configuration.');
        debugPrint('Try adding the following to your FastAPI backend:');
        debugPrint('app.add_middleware(');
        debugPrint('    CORSMiddleware,');
        debugPrint('    allow_origins=["*"],');
        debugPrint('    allow_credentials=True,');
        debugPrint('    allow_methods=["*"],');
        debugPrint('    allow_headers=["*"],');
        debugPrint(')');
        errorMessage = 'Network error: CORS issue or backend not accessible. Check console for details.';
      }
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timed out. Please try again.',
          statusCode: 0,
          type: ApiExceptionType.timeout,
        );
      case DioExceptionType.badResponse:
        return ServerException(
          message: errorMessage,
          statusCode: error.response?.statusCode ?? 500,
        );
      case DioExceptionType.cancel:
        return ApiException(
          message: 'Request was cancelled.',
          statusCode: 0,
          type: ApiExceptionType.cancel,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'Network error. Check your internet connection and backend server.',
          statusCode: 0,
          type: ApiExceptionType.network,
        );
      case DioExceptionType.unknown:
        return ApiException(
          message: errorMessage,
          statusCode: 0,
          type: ApiExceptionType.unknown,
        );
    }
  }
}
