import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

final isConnectedStreamProvider = StreamProvider<bool>((ref) {
  return ref.watch(connectivityProvider).isConnected;
});

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  Stream<bool>? _cachedBroadcastStream;

  /// Broadcast stream of connectivity status. Emits initial state immediately on listen.
  Stream<bool> get isConnected {
    _cachedBroadcastStream ??= (() async* {
      yield await checkConnection();
      yield* _connectivity.onConnectivityChanged.map((List<ConnectivityResult> results) {
        // Return true if any connection type is active (not none)
        return results.any((result) => result != ConnectivityResult.none);
      });
    })().asBroadcastStream();
    return _cachedBroadcastStream!;
  }

  /// Checks the current connection status immediately.
  Future<bool> checkConnection() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((result) => result != ConnectivityResult.none);
    } catch (e) {
      // In case of error (e.g. platform exceptions), default to false
      return false; 
    }
  }
}
