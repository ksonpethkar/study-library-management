import 'package:flutter/foundation.dart';

/// Lightweight in-memory Firestore read/write telemetry monitor
/// to keep the app safely within Spark free-tier quotas.
class FirestoreReadMonitor {
  FirestoreReadMonitor._();

  static int _sessionReads = 0;
  static int _sessionWrites = 0;
  static final Map<String, int> _byScreen = <String, int>{};

  static int get sessionReads => _sessionReads;
  static int get sessionWrites => _sessionWrites;
  static Map<String, int> get breakdownByScreen => Map.unmodifiable(_byScreen);

  static void recordRead({required String source, int count = 1}) {
    if (count <= 0) return;
    _sessionReads += count;
    _byScreen[source] = (_byScreen[source] ?? 0) + count;
    if (kDebugMode && _sessionReads % 250 == 0) {
      debugPrint('[FirestoreReadMonitor] Session reads reached $_sessionReads (latest: $source)');
    }
  }

  static void recordWrite({int count = 1}) {
    if (count <= 0) return;
    _sessionWrites += count;
  }

  static void reset() {
    _sessionReads = 0;
    _sessionWrites = 0;
    _byScreen.clear();
  }
}
