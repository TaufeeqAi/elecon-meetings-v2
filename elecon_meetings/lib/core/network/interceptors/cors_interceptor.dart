import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class CorsInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add CORS headers for web requests
    options.headers.addAll({
      'Access-Control-Allow-Origin': '*', // For development only
      'Access-Control-Allow-Credentials': true,
      'Access-Control-Allow-Methods': 'POST, GET, OPTIONS, PUT, DELETE, PATCH',
      'Access-Control-Allow-Headers': 'Origin, Content-Type, X-Auth-Token, Authorization',
    });
    
    if (kDebugMode) {
      debugPrint('CORS headers added to request');
      debugPrint('Request URL: ${options.uri}');
      debugPrint('Request method: ${options.method}');
      debugPrint('Request headers: ${options.headers}');
    }
    
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('Response received with status: ${response.statusCode}');
      debugPrint('Response headers: ${response.headers.map}');
    }
    
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('Error occurred in CORS interceptor: ${err.message}');
      debugPrint('Error type: ${err.type}');
      debugPrint('Error request URL: ${err.requestOptions?.uri}');
      debugPrint('Error request method: ${err.requestOptions?.method}');
      
      // Check for CORS-related errors
      if (err.error?.toString().contains('XMLHttpRequest') == true) {
        debugPrint('=== CORS ERROR DETECTED ===');
        debugPrint('This is likely a CORS issue. The backend is not configured to accept requests from this origin.');
        debugPrint('To fix this, add the following to your FastAPI backend:');
        debugPrint('');
        debugPrint('from fastapi.middleware.cors import CORSMiddleware');
        debugPrint('');
        debugPrint('app.add_middleware(');
        debugPrint('    CORSMiddleware,');
        debugPrint('    allow_origins=["*"],  # For development only');
        debugPrint('    allow_credentials=True,');
        debugPrint('    allow_methods=["*"],');
        debugPrint('    allow_headers=["*"],');
        debugPrint(')');
        debugPrint('');
        debugPrint('For production, replace "*" with your actual frontend URL.');
        debugPrint('===========================');
      }
    }
    
    super.onError(err, handler);
  }
}