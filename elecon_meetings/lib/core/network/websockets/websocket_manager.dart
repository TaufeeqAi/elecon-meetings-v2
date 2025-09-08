// lib/core/network/websocket/websocket_manager.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:injectable/injectable.dart';

import 'websocket_client.dart';
import '../../storage/secure_storage.dart';
import '../../storage/secure_storage_provider.dart';

final websocketManagerProvider = Provider((ref) {
  final secureStorage = ref.read(secureStorageProvider);
  return WebSocketManager(secureStorage);
});

@Injectable()
class WebSocketManager {
  final WebSocketClient _client = WebSocketClient();
  final SecureStorage _secureStorage;

  WebSocketManager(this._secureStorage) {
    _initialize();
  }

  StreamSubscription? _stateSubscription;
  StreamSubscription? _messageSubscription;

  // Event handlers
  final Map<String, List<Function(dynamic)>> _eventHandlers = {};

  void _initialize() {
    // Listen to connection state changes
    _stateSubscription = _client.stateStream.listen((state) {
      if (kDebugMode) {
        debugPrint('WebSocket state changed: $state');
      }
    });

    // Listen to incoming messages
    _messageSubscription = _client.messageStream.listen((message) {
      _handleMessage(message);
    });
  }

  // Connection management
  Future<void> connect() async {
    try {
      final token = await _secureStorage.getAccessToken();
      await _client.connect(token: token);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error connecting WebSocket: $e');
      }
      rethrow;
    }
  }

  Future<void> disconnect() async {
    await _client.disconnect();
  }

  // Message handling
  void sendMessage(String type, dynamic data) {
    _client.sendMessage({
      'type': type,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  void _handleMessage(dynamic message) {
    if (message is Map<String, dynamic>) {
      final type = message['type'] as String?;
      final data = message['data'];

      if (type != null) {
        _notifyHandlers(type, data);
      }
    }
  }

  // Event handling
  void addEventListener(String eventType, Function(dynamic) handler) {
    _eventHandlers.putIfAbsent(eventType, () => []).add(handler);
  }

  void removeEventListener(String eventType, Function(dynamic) handler) {
    _eventHandlers[eventType]?.remove(handler);
  }

  void _notifyHandlers(String eventType, dynamic data) {
    final handlers = _eventHandlers[eventType];
    if (handlers != null) {
      for (final handler in handlers) {
        try {
          handler(data);
        } catch (e) {
          if (kDebugMode) {
            debugPrint('Error in event handler for $eventType: $e');
          }
        }
      }
    }
  }

  // Getters
  WebSocketState get state => _client.state;
  Stream<WebSocketState> get stateStream => _client.stateStream;
  bool get isConnected => _client.isConnected;

  // Dispose
  void dispose() {
    _stateSubscription?.cancel();
    _messageSubscription?.cancel();
    _client.dispose();
    _eventHandlers.clear();
  }
}
