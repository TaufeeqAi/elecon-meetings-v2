// lib/core/network/websocket/websocket_client.dart
import 'dart:async';
import 'dart:convert';


import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

import '../../config/app_config.dart';
import '../../error/exceptions.dart';

enum WebSocketState { disconnected, connecting, connected, reconnecting, error }

class WebSocketClient {
  static final WebSocketClient _instance = WebSocketClient._internal();
  factory WebSocketClient() => _instance;
  WebSocketClient._internal();

  WebSocketChannel? _channel;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;
  StreamSubscription? _subscription;

  final _stateController = StreamController<WebSocketState>.broadcast();
  final _messageController = StreamController<dynamic>.broadcast();

  WebSocketState _currentState = WebSocketState.disconnected;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;
  static const Duration _heartbeatInterval = Duration(seconds: 30);
  static const Duration _reconnectInterval = Duration(seconds: 5);

  // Getters
  WebSocketState get state => _currentState;
  Stream<WebSocketState> get stateStream => _stateController.stream;
  Stream<dynamic> get messageStream => _messageController.stream;
  bool get isConnected => _currentState == WebSocketState.connected;

  // Connect to WebSocket
  Future<void> connect({String? token}) async {
    if (_currentState == WebSocketState.connected ||
        _currentState == WebSocketState.connecting) {
      return;
    }

    try {
      _setState(WebSocketState.connecting);

      final uri = Uri.parse(AppConfig.wsUrl);
      final headers = <String, dynamic>{};

      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      _channel = WebSocketChannel.connect(uri, protocols: ['echo-protocol']);

      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: _onError,
        onDone: _onDisconnected,
      );

      _setState(WebSocketState.connected);
      _resetReconnectAttempts();
      _startHeartbeat();

      if (kDebugMode) {
        debugPrint('✅ WebSocket connected to: ${uri.toString()}');
      }
    } catch (e) {
      _setState(WebSocketState.error);
      if (kDebugMode) {
        debugPrint('❌ WebSocket connection error: $e');
      }
      _scheduleReconnect();
    }
  }

  // Disconnect from WebSocket
  Future<void> disconnect() async {
    _stopHeartbeat();
    _stopReconnectTimer();

    await _subscription?.cancel();
    await _channel?.sink.close(status.goingAway);

    _channel = null;
    _subscription = null;

    _setState(WebSocketState.disconnected);

    if (kDebugMode) {
      debugPrint('🔌 WebSocket disconnected');
    }
  }

  // Send message
  void sendMessage(dynamic message) {
    if (!isConnected) {
      throw WebSocketException('WebSocket is not connected');
    }

    try {
      final jsonMessage = jsonEncode(message);
      _channel!.sink.add(jsonMessage);

      if (kDebugMode) {
        debugPrint('📤 WebSocket message sent: $jsonMessage');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Error sending WebSocket message: $e');
      }
      throw WebSocketException('Failed to send message: $e');
    }
  }

  // Send ping message
  void sendPing() {
    if (isConnected) {
      sendMessage({
        'type': 'ping',
        'timestamp': DateTime.now().toIso8601String(),
      });
    }
  }

  // Message handler
  void _onMessage(dynamic message) {
    try {
      final decodedMessage = jsonDecode(message as String);

      if (kDebugMode) {
        debugPrint('📥 WebSocket message received: $decodedMessage');
      }

      // Handle system messages
      if (decodedMessage is Map<String, dynamic>) {
        final messageType = decodedMessage['type'] as String?;

        switch (messageType) {
          case 'pong':
            // Handle pong response
            break;
          case 'error':
            final error =
                decodedMessage['message'] as String? ?? 'Unknown error';
            _messageController.addError(WebSocketException(error));
            return;
          default:
            // Forward to message stream
            break;
        }
      }

      _messageController.add(decodedMessage);
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ Error parsing WebSocket message: $e');
      }
      _messageController.addError(
        WebSocketException('Failed to parse message: $e'),
      );
    }
  }

  // Error handler
  void _onError(dynamic error) {
    if (kDebugMode) {
      debugPrint('❌ WebSocket error: $error');
    }

    _setState(WebSocketState.error);
    _messageController.addError(WebSocketException('WebSocket error: $error'));
    _scheduleReconnect();
  }

  // Disconnection handler
  void _onDisconnected() {
    if (kDebugMode) {
      debugPrint('🔌 WebSocket disconnected');
    }

    _setState(WebSocketState.disconnected);
    _stopHeartbeat();
    _scheduleReconnect();
  }

  // State management
  void _setState(WebSocketState newState) {
    if (_currentState != newState) {
      _currentState = newState;
      _stateController.add(newState);
    }
  }

  // Heartbeat management
  void _startHeartbeat() {
    _stopHeartbeat();
    _heartbeatTimer = Timer.periodic(_heartbeatInterval, (_) {
      sendPing();
    });
  }

  void _stopHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
  }

  // Reconnection management
  void _scheduleReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      if (kDebugMode) {
        debugPrint('❌ Max reconnect attempts reached');
      }
      return;
    }

    _stopReconnectTimer();
    _setState(WebSocketState.reconnecting);

    final delay = Duration(
      seconds: _reconnectInterval.inSeconds * (_reconnectAttempts + 1),
    );

    if (kDebugMode) {
      debugPrint(
        '🔄 Scheduling reconnect in ${delay.inSeconds} seconds (attempt ${_reconnectAttempts + 1}/$_maxReconnectAttempts)',
      );
    }

    _reconnectTimer = Timer(delay, () {
      _reconnectAttempts++;
      connect();
    });
  }

  void _stopReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  void _resetReconnectAttempts() {
    _reconnectAttempts = 0;
  }

  // Cleanup
  void dispose() {
    disconnect();
    _stateController.close();
    _messageController.close();
  }
}
