// lib/core/storage/secure_storage_provider.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'secure_storage.dart';

// Provider for SecureStorage
final secureStorageProvider = Provider<SecureStorage>((ref) {
  final storage = FlutterSecureStorage();
  return SecureStorageImpl(storage);
});