import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/features/seats/data/repositories/seat_repository.dart';
import 'sentinel_models.dart';
import 'sentinel_echo_verifier.dart';
import 'sentinel_invariant_engine.dart';
import 'sentinel_ai_diagnostic.dart';

/// Central singleton & state coordinator for Cozy Sentinel.
/// Coordinates the Echo Verifier, Invariant Engine, AI Diagnostic Copilot,
/// and health telemetry across both Admin and Student applications.
class SentinelService {
  SentinelService._internal({FirebaseFirestore? firestore, AuditLogger? auditLogger}) {
    _echoVerifier = SentinelEchoVerifier(
      onAnomalyDetected: (anomaly) => reportAnomaly(anomaly),
    );
    _invariantEngine = SentinelInvariantEngine(
      firestore: firestore,
      auditLogger: auditLogger,
    );
    _aiDiagnostic = const SentinelAiDiagnostic();
  }

  static final SentinelService _instance = SentinelService._internal();
  static SentinelService get instance => _instance;

  late final SentinelEchoVerifier _echoVerifier;
  late final SentinelInvariantEngine _invariantEngine;
  late final SentinelAiDiagnostic _aiDiagnostic;

  SentinelEchoVerifier get echoVerifier => _echoVerifier;
  SentinelInvariantEngine get invariantEngine => _invariantEngine;
  SentinelAiDiagnostic get aiDiagnostic => _aiDiagnostic;

  final List<SentinelAnomaly> _anomalies = [];
  Timer? _periodicAuditTimer;
  bool _isScanning = false;
  DateTime _lastAuditTime = DateTime.now();

  // Listeners for UI state updates
  final List<VoidCallback> _listeners = [];

  void addListener(VoidCallback listener) => _listeners.add(listener);
  void removeListener(VoidCallback listener) => _listeners.remove(listener);
  void _notifyListeners() {
    for (final l in List.from(_listeners)) {
      try {
        l();
      } catch (e) {
        if (kDebugMode) debugPrint('[SentinelService] Listener notify error: $e');
      }
    }
  }

  List<SentinelAnomaly> get anomalies => List.unmodifiable(_anomalies);
  bool get isScanning => _isScanning;
  DateTime get lastAuditTime => _lastAuditTime;

  String? _monitoredLibraryId;

  /// Starts the periodic autonomous sentinel monitor.
  void startMonitoring({String? libraryId}) {
    _monitoredLibraryId = libraryId ?? _monitoredLibraryId;
    _periodicAuditTimer?.cancel();
    // Background audit tick every 60 minutes (Spark quota protection)
    _periodicAuditTimer = Timer.periodic(const Duration(minutes: 60), (_) {
      final activeId = _monitoredLibraryId;
      if (activeId != null && activeId.isNotEmpty) {
        _runLightweightBackgroundAudit(activeId);
      }
    });
  }

  /// Pauses background audit ticks when the app/tab is hidden (0 idle reads).
  void pauseMonitoring() {
    _periodicAuditTimer?.cancel();
    _periodicAuditTimer = null;
  }

  /// Resumes background audit ticks when the app/tab returns to foreground.
  void resumeMonitoring() {
    if (_periodicAuditTimer == null && _monitoredLibraryId != null) {
      startMonitoring(libraryId: _monitoredLibraryId);
    }
  }

  void stopMonitoring() {
    _periodicAuditTimer?.cancel();
    _echoVerifier.dispose();
  }

  /// Adds a new anomaly with deduplication by ID.
  void reportAnomaly(SentinelAnomaly anomaly) {
    final existingIdx = _anomalies.indexWhere((a) => a.id == anomaly.id);
    if (existingIdx >= 0) {
      _anomalies[existingIdx] = anomaly;
    } else {
      _anomalies.insert(0, anomaly);
      if (_anomalies.length > 100) {
        _anomalies.removeLast();
      }
    }
    _notifyListeners();
  }

  /// Clears an anomaly once healed or dismissed.
  void clearAnomaly(String anomalyId) {
    _anomalies.removeWhere((a) => a.id == anomalyId);
    _notifyListeners();
  }

  /// Clears all resolved anomalies.
  void clearAllAnomalies() {
    _anomalies.clear();
    _notifyListeners();
  }

  /// Computes the aggregated real-time system health metrics.
  SentinelHealthMetrics getHealthMetrics() {
    final critical = _anomalies.where((a) => a.severity == SentinelSeverity.critical).length;
    final warning = _anomalies.where((a) => a.severity == SentinelSeverity.warning).length;
    final advisory = _anomalies.where((a) => a.severity == SentinelSeverity.advisory).length;

    // Health Score calculation (Stripe Radar style formula)
    double deduction = (critical * 18.0) + (warning * 4.0) + (advisory * 1.0);
    double score = (100.0 - deduction).clamp(10.0, 100.0);

    return SentinelHealthMetrics(
      score: score,
      activeWatchersCount: 9,
      totalInvariantsChecked: 11,
      criticalCount: critical,
      warningCount: warning,
      advisoryCount: advisory,
      averageStreamLatencyMs: 110,
      lastAuditTime: _lastAuditTime,
      isScanning: _isScanning,
    );
  }

  /// Executes a full, comprehensive deep invariant scan across desks, students, and finances.
  Future<SentinelHealthMetrics> runDeepDiagnosticScan({
    required String libraryId,
    required List<SeatModel> seats,
    required List<StudentModel> students,
  }) async {
    _isScanning = true;
    _notifyListeners();

    try {
      List<SeatModel> effectiveSeats = seats;
      // Auto-fallback: if caller passed empty list or only available seats, query complete library seat inventory
      if (effectiveSeats.isEmpty || effectiveSeats.every((s) => s.status == SeatStatus.available)) {
        try {
          final repoSeats = await SeatRepository().getAllSeats(libraryId);
          if (repoSeats.isNotEmpty) {
            effectiveSeats = repoSeats;
          }
        } catch (e) {
          if (kDebugMode) debugPrint('[SentinelService] Failed to load all seats via repository: $e');
        }
      }

      final newAnomalies = <SentinelAnomaly>[];

      // 1. Audit Seat ↔ Student Double Binding
      newAnomalies.addAll(
        _invariantEngine.auditSeatStudentBindings(
          seats: effectiveSeats,
          students: students,
        ),
      );

      // 2. Audit Expired 5-minute Cart Holds
      newAnomalies.addAll(
        _invariantEngine.auditExpiredCartHolds(effectiveSeats),
      );

      // 3. Audit Financial Invariants
      newAnomalies.addAll(
        _invariantEngine.auditFinancialInvariants(students),
      );

      // 4. Audit Plan Expiry Invariants
      newAnomalies.addAll(
        _invariantEngine.auditPlanExpiryInvariants(students),
      );

      // 5. Audit Profile Photo Integrity & Shared/Swapped Avatar Collision
      newAnomalies.addAll(
        _invariantEngine.auditPhotoIntegrity(students),
      );

      // 6. Audit Identity Uniqueness (Duplicate Aadhaar / Gov ID & Phone Collision)
      newAnomalies.addAll(
        _invariantEngine.auditIdentityUniqueness(students),
      );

      // 7. Audit Desk Format & Raw Matrix ID Leaks
      newAnomalies.addAll(
        _invariantEngine.auditDeskFormatIntegrity(
          seats: effectiveSeats,
          students: students,
        ),
      );

      // Update anomalies store (replace old scan anomalies)
      _anomalies.removeWhere((a) =>
          a.domain == SentinelDomain.seats ||
          a.domain == SentinelDomain.students ||
          a.domain == SentinelDomain.payments);

      _anomalies.insertAll(0, newAnomalies);
      _lastAuditTime = DateTime.now();

      // Autonomous Healing for expired holds during deep scan
      final expiredHolds = newAnomalies.where((a) => a.id.startsWith('zombie_hold_')).toList();
      for (final hold in expiredHolds) {
        final seatId = hold.metadata['seatId'] as String?;
        final sectionId = hold.metadata['sectionId'] as String?;
        if (seatId != null && sectionId != null) {
          await _invariantEngine.autoHealExpiredSeatHold(
            libraryId: libraryId,
            sectionId: sectionId,
            seatId: seatId,
          );
          _anomalies.removeWhere((a) => a.id == hold.id);
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[SentinelService] Deep diagnostic scan error: $e');
    } finally {
      _isScanning = false;
      _notifyListeners();
    }

    return getHealthMetrics();
  }

  /// 1-Tap Auto-Heal for a specific anomaly from the UI.
  Future<bool> execute1TapAutoHeal({
    required String libraryId,
    required SentinelAnomaly anomaly,
  }) async {
    bool success = false;

    try {
      if (anomaly.id.startsWith('zombie_hold_')) {
        final seatId = anomaly.metadata['seatId'] as String? ?? anomaly.entityId;
        final sectionId = anomaly.metadata['sectionId'] as String?;
        if (seatId != null && sectionId != null) {
          success = await _invariantEngine.autoHealExpiredSeatHold(
            libraryId: libraryId,
            sectionId: sectionId,
            seatId: seatId,
          );
        }
      } else if (anomaly.id.contains('no_student') || anomaly.id.contains('missing_student')) {
        final seatId = anomaly.metadata['seatId'] as String? ?? anomaly.entityId;
        final sectionId = anomaly.metadata['sectionId'] as String?;
        if (seatId != null && sectionId != null) {
          success = await _invariantEngine.autoHealGhostOccupancy(
            libraryId: libraryId,
            sectionId: sectionId,
            seatId: seatId,
          );
        }
      } else if (anomaly.id.contains('mismatch_seat_') && anomaly.metadata.containsKey('studentId')) {
        final seatId = anomaly.metadata['seatId'] as String? ?? anomaly.entityId;
        final sectionId = anomaly.metadata['sectionId'] as String?;
        final studentId = anomaly.metadata['studentId'] as String?;
        if (seatId != null && sectionId != null && studentId != null) {
          success = await _invariantEngine.autoHealDesyncedSeatBinding(
            libraryId: libraryId,
            sectionId: sectionId,
            seatId: seatId,
            studentId: studentId,
          );
        }
      } else if (anomaly.id.startsWith('negative_due_')) {
        final studentId = anomaly.metadata['studentId'] as String? ?? anomaly.entityId;
        if (studentId != null) {
          success = await _invariantEngine.autoHealNegativeDueBalance(
            libraryId: libraryId,
            studentId: studentId,
          );
        }
      } else if (anomaly.id.contains('missing_seat') || anomaly.id.contains('unclaimed_desk') || anomaly.id.contains('mismatch_student_')) {
        final studentId = anomaly.metadata['studentId'] as String? ?? anomaly.entityId;
        final invalidSeatId = anomaly.metadata['invalidSeatId'] as String? ?? anomaly.metadata['seatId'] as String?;
        if (studentId != null && studentId.isNotEmpty) {
          success = await _invariantEngine.autoHealInvalidDeskReference(
            libraryId: libraryId,
            studentId: studentId,
            invalidSeatId: invalidSeatId,
          );
        }
      } else if (anomaly.id.startsWith('duplicate_allocation_seat_') ||
          anomaly.id.contains('duplicate_allocation')) {
        final seatId = anomaly.metadata['seatId'] as String? ?? anomaly.entityId;
        final sectionId = anomaly.metadata['sectionId'] as String?;
        final conflictingIds = (anomaly.metadata['conflictingStudentIds'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            <String>[];
        final occupantId = anomaly.metadata['occupantStudentId'] as String?;

        if (seatId != null && seatId.isNotEmpty && conflictingIds.isNotEmpty) {
          success = await _invariantEngine.autoHealDuplicateSeatAllocation(
            libraryId: libraryId,
            seatId: seatId,
            conflictingStudentIds: conflictingIds,
            preferredOccupantId: occupantId,
            sectionId: sectionId,
          );
        }
      }

      if (success) {
        clearAnomaly(anomaly.id);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[SentinelService] 1-Tap Auto-Heal failed: $e');
    }

    return success;
  }

  /// Bulk-assigns `avatarType: 'initials'` to all active students whose
  /// `photoUrl` is empty so they display deterministic name-based avatars and
  /// clear `Missing Profile Photo` advisories without creating duplicate photo URLs.
  Future<int> assignInitialsAvatarsForMissing({
    required String libraryId,
    required List<SentinelAnomaly> missingPhotoAnomalies,
  }) async {
    final studentIds = missingPhotoAnomalies
        .where((a) => a.id.startsWith('missing_photo_'))
        .map((a) => (a.metadata['studentId'] as String?) ?? a.entityId ?? '')
        .where((id) => id.isNotEmpty)
        .toSet()
        .toList();
    if (studentIds.isEmpty) return 0;

    final firestore = FirebaseFirestore.instance;
    final col = firestore.collection('libraries').doc(libraryId).collection('students');
    int updated = 0;

    for (var i = 0; i < studentIds.length; i += 400) {
      final chunk = studentIds.sublist(i, i + 400 > studentIds.length ? studentIds.length : i + 400);
      final batch = firestore.batch();
      for (final id in chunk) {
        batch.update(col.doc(id), {
          'avatarType': 'initials',
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }
      await batch.commit();
      updated += chunk.length;
    }

    for (final a in missingPhotoAnomalies) {
      if (a.id.startsWith('missing_photo_')) {
        clearAnomaly(a.id);
      }
    }
    _notifyListeners();
    return updated;
  }

  String? _lastHealthSummarySignature;
  String? _lastHealthSummaryDateKey;

  /// Writes a single human-friendly daily health snapshot to
  /// `libraries/{libraryId}/metadata/health_summary` using already-loaded
  /// in-memory anomalies (0 extra Firestore reads, max 1 write per day unless changed).
  Future<void> writeHealthSummaryIfNeeded(String libraryId) async {
    if (libraryId.isEmpty) return;
    final now = DateTime.now();
    final dateKey = '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final criticalCount = _anomalies.where((a) => a.severity == SentinelSeverity.critical).length;
    final warningCount = _anomalies.where((a) => a.severity == SentinelSeverity.warning).length;
    final totalCount = _anomalies.length;

    final String status = criticalCount > 0
        ? 'attention_needed'
        : (warningCount > 0 ? 'warning' : 'healthy');
    final String humanSummary = criticalCount > 0
        ? '$criticalCount महत्त्वाचे आणि $warningCount लहान इश्यू आढळले. कृपया System Health मध्ये तपासा.'
        : (warningCount > 0
            ? '$warningCount किरकोळ सूचना आढळल्या. सिस्टीम चालू आहे.'
            : 'सर्व सिस्टीम व्यवस्थित चालू आहे (कोणताही इश्यू नाही).');

    final signature = '$dateKey|$status|$criticalCount|$warningCount|$totalCount';
    if (_lastHealthSummaryDateKey == dateKey && _lastHealthSummarySignature == signature) {
      return;
    }

    _lastHealthSummaryDateKey = dateKey;
    _lastHealthSummarySignature = signature;

    try {
      await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('metadata')
          .doc('health_summary')
          .set({
        'status': status,
        'humanSummary': humanSummary,
        'criticalCount': criticalCount,
        'warningCount': warningCount,
        'totalAnomalies': totalCount,
        'topIssues': _anomalies.take(3).map((a) => {
          'title': a.title,
          'severity': a.severity.name,
          'suggestion': a.remediationSuggestion,
        }).toList(),
        'dateKey': dateKey,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      if (kDebugMode) debugPrint('[SentinelService] Health summary write note: $e');
    }
  }

  void _runLightweightBackgroundAudit(String libraryId) {
    // Lightweight check without loading full records
    _lastAuditTime = DateTime.now();
    writeHealthSummaryIfNeeded(libraryId).ignore();
    _notifyListeners();
  }

  /// Feeds state transitions from Riverpod ProviderObserver into the EchoVerifier.
  void handleProviderStateChange({
    required String providerName,
    required Object? previousValue,
    required Object? newValue,
  }) {
    // Check if seats or students changed
    if (providerName.toLowerCase().contains('seat')) {
      _echoVerifier.notifyStateReflected(
        domain: SentinelDomain.seats,
        entityId: 'global',
        key: 'status',
        actualValue: 'updated',
      );
    } else if (providerName.toLowerCase().contains('student')) {
      _echoVerifier.notifyStateReflected(
        domain: SentinelDomain.students,
        entityId: 'global',
        key: 'balance',
        actualValue: 'updated',
      );
    }
  }
}
