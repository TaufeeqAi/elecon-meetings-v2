// lib/shared/providers/connectivity_provider.dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/network/network_info.dart';

// Connectivity provider
final connectivityProvider = StreamProvider<List<ConnectivityResult>>((ref) {
  return Connectivity().onConnectivityChanged;
});

// Network info provider
final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfoImpl(Connectivity());
});

// Is connected provider
final isConnectedProvider = FutureProvider<bool>((ref) async {
  final networkInfo = ref.read(networkInfoProvider);
  return await networkInfo.isConnected;
});

// Connection status notifier
final connectionStatusProvider =
    NotifierProvider<ConnectionStatusNotifier, ConnectionStatus>(ConnectionStatusNotifier.new);

enum ConnectionStatus { unknown, connected, disconnected }

class ConnectionStatusNotifier extends Notifier<ConnectionStatus> {

  @override
  ConnectionStatus build() {
    _initialize();
    return ConnectionStatus.unknown; // Initial state, will be updated by initialize
  }

  void _initialize() {
    // Listen to connectivity changes
    ref.listen<AsyncValue<List<ConnectivityResult>>>(connectivityProvider, (
      previous,
      next,
    ) {
      next.when(
        data: (result) {
          final isConnected = result.contains(ConnectivityResult.mobile) ||
              result.contains(ConnectivityResult.wifi) ||
              result.contains(ConnectivityResult.ethernet) ||
              result.contains(ConnectivityResult.vpn) ||
              result.contains(ConnectivityResult.bluetooth) ||
              result.contains(ConnectivityResult.other);
          state = isConnected ? ConnectionStatus.connected : ConnectionStatus.disconnected;
        },
        error: (error, stack) {
          state = ConnectionStatus.unknown;
        },
        loading: () {
          // Keep current state during loading
        },
      );
    });
  }
}
