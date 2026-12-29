import 'package:firebase_performance/firebase_performance.dart';
import 'package:flutter/foundation.dart';

/// Lightweight Firebase Performance Monitoring wrapper for tracking
/// startup time and key Firestore read/write latencies (p50/p90/p95).
///
/// Safe on Web, Android, and test environments — all calls swallow platform
/// unavailability errors so telemetry never disrupts user flows.
class PerformanceService {
  PerformanceService._();

  static final FirebasePerformance _perf = FirebasePerformance.instance;
  static Trace? _startupTrace;
  static bool _enabled = false;

  /// Enables performance collection and starts the cold-start trace.
  static Future<void> initializeAndStartAppTrace() async {
    try {
      await _perf.setPerformanceCollectionEnabled(!kDebugMode);
      _enabled = !kDebugMode;
      _startupTrace = _perf.newTrace('app_cold_start');
      await _startupTrace?.start();
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[Performance] init note: $e');
      }
    }
  }

  /// Stops the cold-start trace after initial deferred services hydrate.
  static Future<void> stopAppStartTrace({String? tenantId}) async {
    try {
      final trace = _startupTrace;
      _startupTrace = null;
      if (trace == null) return;
      if (tenantId != null && tenantId.isNotEmpty) {
        trace.putAttribute('tenant_id', tenantId);
      }
      await trace.stop();
    } catch (_) {}
  }

  /// Wraps an async operation (e.g. a Firestore query or mutation) in a named
  /// Firebase Performance [Trace] so p95 latency shows in Firebase Console.
  static Future<T> traceAsync<T>(
    String name,
    Future<T> Function() action, {
    Map<String, String>? attributes,
    int? itemCount,
  }) async {
    if (!_enabled) return action();
    Trace? trace;
    try {
      trace = _perf.newTrace(name);
      if (attributes != null) {
        attributes.forEach((k, v) {
          trace?.putAttribute(k, v);
        });
      }
      await trace.start();
    } catch (_) {
      trace = null;
    }

    try {
      final result = await action();
      if (trace != null && itemCount != null) {
        trace.setMetric('item_count', itemCount);
      }
      return result;
    } finally {
      try {
        await trace?.stop();
      } catch (_) {}
    }
  }
}
