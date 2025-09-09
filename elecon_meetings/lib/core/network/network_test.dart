import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class NetworkTest {
  static Future<bool> testConnection(String baseUrl) async {
    try {
      if (kDebugMode) {
        debugPrint('Testing connection to: $baseUrl');
      }
      
      final uri = Uri.parse(baseUrl);
      final response = await http.get(uri).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          if (kDebugMode) {
            debugPrint('Connection test timed out');
          }
          throw Exception('Connection timeout');
        },
      );
      
      if (kDebugMode) {
        debugPrint('Connection test successful. Status code: ${response.statusCode}');
      }
      
      return response.statusCode == 200;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Connection test failed: $e');
      }
      return false;
    }
  }
  
  static Future<void> diagnoseNetworkIssue(String baseUrl) async {
    if (kDebugMode) {
      debugPrint('=== Network Diagnostics ===');
      debugPrint('Base URL: $baseUrl');
      
      // Test basic connectivity
      final canConnect = await testConnection(baseUrl);
      debugPrint('Basic connectivity test: ${canConnect ? 'PASS' : 'FAIL'}');
      
      // Test specific endpoint
      final registerEndpoint = '$baseUrl/auth/register';
      final canConnectToRegister = await testConnection(registerEndpoint);
      debugPrint('Register endpoint test: ${canConnectToRegister ? 'PASS' : 'FAIL'}');
      
      debugPrint('=== End Diagnostics ===');
    }
  }
}