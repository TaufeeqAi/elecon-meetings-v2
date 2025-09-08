// lib/core/storage/local_storage.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class LocalStorage {
  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();

  SharedPreferences? _prefs;

  Future<void> initialize() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _preferences {
    if (_prefs == null) {
      throw Exception('LocalStorage not initialized. Call initialize() first.');
    }
    return _prefs!;
  }

  // String operations
  Future<bool> setString(String key, String value) async {
    try {
      return await _preferences.setString(key, value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting string: $e');
      }
      return false;
    }
  }

  String? getString(String key, {String? defaultValue}) {
    try {
      return _preferences.getString(key) ?? defaultValue;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting string: $e');
      }
      return defaultValue;
    }
  }

  // Integer operations
  Future<bool> setInt(String key, int value) async {
    try {
      return await _preferences.setInt(key, value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting int: $e');
      }
      return false;
    }
  }

  int? getInt(String key, {int? defaultValue}) {
    try {
      return _preferences.getInt(key) ?? defaultValue;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting int: $e');
      }
      return defaultValue;
    }
  }

  // Boolean operations
  Future<bool> setBool(String key, bool value) async {
    try {
      return await _preferences.setBool(key, value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting bool: $e');
      }
      return false;
    }
  }

  bool? getBool(String key, {bool? defaultValue}) {
    try {
      return _preferences.getBool(key) ?? defaultValue;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting bool: $e');
      }
      return defaultValue;
    }
  }

  // Double operations
  Future<bool> setDouble(String key, double value) async {
    try {
      return await _preferences.setDouble(key, value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting double: $e');
      }
      return false;
    }
  }

  double? getDouble(String key, {double? defaultValue}) {
    try {
      return _preferences.getDouble(key) ?? defaultValue;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting double: $e');
      }
      return defaultValue;
    }
  }

  // String list operations
  Future<bool> setStringList(String key, List<String> value) async {
    try {
      return await _preferences.setStringList(key, value);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting string list: $e');
      }
      return false;
    }
  }

  List<String>? getStringList(String key, {List<String>? defaultValue}) {
    try {
      return _preferences.getStringList(key) ?? defaultValue;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting string list: $e');
      }
      return defaultValue;
    }
  }

  // JSON operations
  Future<bool> setObject(String key, Map<String, dynamic> object) async {
    try {
      final jsonString = jsonEncode(object);
      return await setString(key, jsonString);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting object: $e');
      }
      return false;
    }
  }

  Map<String, dynamic>? getObject(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString != null) {
        return jsonDecode(jsonString) as Map<String, dynamic>;
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting object: $e');
      }
    }
    return null;
  }

  Future<bool> setObjectList(
    String key,
    List<Map<String, dynamic>> objects,
  ) async {
    try {
      final jsonString = jsonEncode(objects);
      return await setString(key, jsonString);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error setting object list: $e');
      }
      return false;
    }
  }

  List<Map<String, dynamic>>? getObjectList(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString != null) {
        final List<dynamic> decoded = jsonDecode(jsonString) as List<dynamic>;
        return decoded.cast<Map<String, dynamic>>();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting object list: $e');
      }
    }
    return null;
  }

  // Remove operations
  Future<bool> remove(String key) async {
    try {
      return await _preferences.remove(key);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error removing key: $e');
      }
      return false;
    }
  }

  Future<bool> clear() async {
    try {
      return await _preferences.clear();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error clearing preferences: $e');
      }
      return false;
    }
  }

  // Check operations
  bool containsKey(String key) {
    try {
      return _preferences.containsKey(key);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error checking key: $e');
      }
      return false;
    }
  }

  Set<String> getKeys() {
    try {
      return _preferences.getKeys();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting keys: $e');
      }
      return <String>{};
    }
  }

  // Reload preferences
  Future<void> reload() async {
    try {
      await _preferences.reload();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error reloading preferences: $e');
      }
    }
  }
}
