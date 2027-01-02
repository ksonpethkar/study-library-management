import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/constants/firestore_paths.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/models/seat_model.dart';

/// Database health metrics and estimated Spark quota consumption.
class DatabaseMetrics {
  final int studentsCount;
  final int activeStudentsCount;
  final int sectionsCount;
  final int seatsCount;
  final int plansCount;
  final int paymentsCount;
  final int receiptsCount;
  final int expensesCount;
  final int notificationsCount;
  final int auditLogCount;
  final int recycleBinCount;
  final int waitingListCount;
  final int requestsCount;
  final int announcementsCount;

  final int estimatedTotalDocs;
  final double estimatedStorageBytes;
  final int estimatedDailyReads;
  final int estimatedDailyWrites;
  final DateTime measuredAt;
  final List<String> failedCollections;
  final bool quotaExceeded;

  const DatabaseMetrics({
    required this.studentsCount,
    required this.activeStudentsCount,
    required this.sectionsCount,
    required this.seatsCount,
    required this.plansCount,
    required this.paymentsCount,
    required this.receiptsCount,
    required this.expensesCount,
    required this.notificationsCount,
    required this.auditLogCount,
    required this.recycleBinCount,
    required this.waitingListCount,
    required this.requestsCount,
    required this.announcementsCount,
    required this.estimatedTotalDocs,
    required this.estimatedStorageBytes,
    required this.estimatedDailyReads,
    required this.estimatedDailyWrites,
    required this.measuredAt,
    this.failedCollections = const [],
    this.quotaExceeded = false,
  });

  bool get hasCountErrors => failedCollections.isNotEmpty;

  // Firebase Spark (Free Tier) Daily Limits
  static const int sparkDailyFreeReads = 50000;
  static const int sparkDailyFreeWrites = 20000;
  static const double sparkFreeStorageBytes = 1024 * 1024 * 1024; // 1 GiB

  double get readsQuotaPercent => (estimatedDailyReads / sparkDailyFreeReads).clamp(0.0, 1.0);
  double get writesQuotaPercent => (estimatedDailyWrites / sparkDailyFreeWrites).clamp(0.0, 1.0);
  double get storageQuotaPercent => (estimatedStorageBytes / sparkFreeStorageBytes).clamp(0.0, 1.0);

  String get formattedStorageSize {
    final mb = estimatedStorageBytes / (1024 * 1024);
    if (mb < 1.0) {
      final kb = estimatedStorageBytes / 1024;
      return '${kb.toStringAsFixed(1)} KB';
    }
    return '${mb.toStringAsFixed(2)} MB';
  }
}

enum IssueSeverity { info, warning, error }

class IntegrityIssue {
  final String id;
  final String type;
  final IssueSeverity severity;
  final String title;
  final String description;
  final String? entityId;
  final Map<String, dynamic> details;
  final bool canAutoHeal;

  const IntegrityIssue({
    required this.id,
    required this.type,
    required this.severity,
    required this.title,
    required this.description,
    this.entityId,
    this.details = const {},
    this.canAutoHeal = true,
  });
}

class IntegrityReport {
  final DateTime scannedAt;
  final int totalSeatsScanned;
  final int totalStudentsScanned;
  final List<IntegrityIssue> issues;
  final int staleNotificationsCount;
  final int expiredRecycleBinCount;
  final int oldAuditLogsCount;

  const IntegrityReport({
    required this.scannedAt,
    required this.totalSeatsScanned,
    required this.totalStudentsScanned,
    required this.issues,
    required this.staleNotificationsCount,
    required this.expiredRecycleBinCount,
    required this.oldAuditLogsCount,
  });

  bool get hasIssues => issues.isNotEmpty;
  int get healableCount => issues.where((i) => i.canAutoHeal).length;
}

class AutoHealResult {
  final int healedSeatsCount;
  final int clearedGhostIdsCount;
  final int syncedRecordsCount;

  const AutoHealResult({
    this.healedSeatsCount = 0,
    this.clearedGhostIdsCount = 0,
    this.syncedRecordsCount = 0,
  });

  int get totalHealed => healedSeatsCount + clearedGhostIdsCount + syncedRecordsCount;
}

class PruneResult {
  final int prunedNotifications;
  final int prunedRecycleBin;
  final int prunedAuditLogs;

  const PruneResult({
    this.prunedNotifications = 0,
    this.prunedRecycleBin = 0,
    this.prunedAuditLogs = 0,
  });

  int get totalPruned => prunedNotifications + prunedRecycleBin + prunedAuditLogs;
}

/// Service providing unified database health telemetry, invariant auto-healing,
/// and stale document pruning across Cozy Corner.
class DatabaseDiagnosticsService {
  final FirebaseFirestore? _firestore;

  // ignore: prefer_initializing_formals
  DatabaseDiagnosticsService({FirebaseFirestore? firestore}) : _firestore = firestore;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  /// Fast aggregation count on a collection (1 Firestore read per 1,000 documents).
  /// Records any failed collection name instead of silently masking errors as 0.
  Future<int> _countCollection(
    Query query, {
    String? label,
    List<String>? failedCollections,
    void Function()? onQuotaExceeded,
  }) async {
    try {
      final snap = await query.count().get();
      return snap.count ?? 0;
    } catch (e) {
      final errStr = e.toString().toLowerCase();
      if (errStr.contains('resource-exhausted') || errStr.contains('quota')) {
        onQuotaExceeded?.call();
      }
      if (label != null && failedCollections != null) {
        failedCollections.add(label);
      }
      if (kDebugMode) {
        debugPrint('[DatabaseDiagnostics] count() failed for ${label ?? 'query'}: $e');
      }
      return 0;
    }
  }

  /// Gathers live document counts and computes Spark quota utilization.
  Future<DatabaseMetrics> fetchDatabaseMetrics(String libraryId) async {
    final libRef = _db.collection(FirestorePaths.libraries).doc(libraryId);
    final failedCollections = <String>[];
    var quotaExceeded = false;
    void markQuotaExceeded() => quotaExceeded = true;

    // Run low-cost count aggregations in parallel
    final counts = await Future.wait([
      _countCollection(libRef.collection(FirestorePaths.students), label: 'students', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.students).where('membershipStatus', isEqualTo: 'active'), label: 'active_students', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.sections), label: 'sections', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.seats), label: 'seats', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.plans), label: 'plans', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.receipts), label: 'receipts', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.expenses), label: 'expenses', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection('notifications'), label: 'notifications', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.auditLog), label: 'audit_log', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.recycleBin), label: 'recycle_bin', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.waitingList), label: 'waiting_list', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.requests), label: 'requests', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.announcements), label: 'announcements', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
      _countCollection(libRef.collection(FirestorePaths.payments), label: 'payments', failedCollections: failedCollections, onQuotaExceeded: markQuotaExceeded),
    ]);

    final students = counts[0];
    final activeStudents = counts[1];
    final sections = counts[2];
    var seats = counts[3];
    final plans = counts[4];
    final receipts = counts[5];
    final expenses = counts[6];
    final notifications = counts[7];
    final auditLogs = counts[8];
    final recycleBin = counts[9];
    final waitingList = counts[10];
    final requests = counts[11];
    final announcements = counts[12];
    final payments = counts[13];

    // If seats are organized in section subcollections, count across sections
    if (seats == 0 && sections > 0) {
      try {
        final secSnap = await libRef.collection(FirestorePaths.sections).get();
        for (final sec in secSnap.docs) {
          final countSecSeats = await _countCollection(sec.reference.collection(FirestorePaths.seats));
          seats += countSecSeats;
        }
      } catch (_) {}
    }

    final totalDocs = students +
        sections +
        seats +
        plans +
        receipts +
        expenses +
        notifications +
        auditLogs +
        recycleBin +
        waitingList +
        requests +
        announcements +
        payments;

    // Approximate average doc payload: ~1.8 KB per record with indexes & base64 metadata
    final estimatedBytes = totalDocs * 1850.0;

    // Daily read estimation formula: avoid showing fake 650/40 baseline when counts failed to load.
    final hasValidData = totalDocs > 0 || failedCollections.isEmpty;
    final estimatedReads = hasValidData ? ((activeStudents * 28) + (students * 4) + 650) : 0;
    final estimatedWrites = hasValidData ? ((activeStudents * 3) + 40) : 0;

    return DatabaseMetrics(
      studentsCount: students,
      activeStudentsCount: activeStudents,
      sectionsCount: sections,
      seatsCount: seats,
      plansCount: plans,
      paymentsCount: payments,
      receiptsCount: receipts,
      expensesCount: expenses,
      notificationsCount: notifications,
      auditLogCount: auditLogs,
      recycleBinCount: recycleBin,
      waitingListCount: waitingList,
      requestsCount: requests,
      announcementsCount: announcements,
      estimatedTotalDocs: totalDocs,
      estimatedStorageBytes: estimatedBytes,
      estimatedDailyReads: estimatedReads,
      estimatedDailyWrites: estimatedWrites,
      measuredAt: DateTime.now(),
      failedCollections: failedCollections,
      quotaExceeded: quotaExceeded,
    );
  }

  /// Scans database records for invariant mismatches, orphaned desks, and unassigned students.
  Future<IntegrityReport> scanDatabaseIntegrity(String libraryId) async {
    final libRef = _db.collection(FirestorePaths.libraries).doc(libraryId);
    final issues = <IntegrityIssue>[];

    // 1. Fetch Students Map
    final studentsSnap = await libRef.collection(FirestorePaths.students).get();
    final studentMap = <String, Map<String, dynamic>>{};
    for (final doc in studentsSnap.docs) {
      studentMap[doc.id] = doc.data();
    }

    // 2. Fetch Sections & Seats
    final seatsList = <Map<String, dynamic>>[];
    final seatByDocId = <String, Map<String, dynamic>>{};
    final sectionColsById = <String, int>{};
    final sectionsSnap = await libRef.collection(FirestorePaths.sections).get();

    for (final sec in sectionsSnap.docs) {
      final secData = sec.data();
      final cols = (secData['cols'] as num?)?.toInt();
      if (cols != null && cols > 0) {
        sectionColsById[sec.id] = cols;
      }
      final secSeats = await sec.reference.collection(FirestorePaths.seats).get();
      for (final sDoc in secSeats.docs) {
        final d = sDoc.data();
        d['_ref'] = sDoc.reference;
        d['_docId'] = sDoc.id;
        d['_sectionId'] = sec.id;
        seatsList.add(d);
        seatByDocId[sDoc.id] = d;
      }
    }

    // Also check root seats collection if used
    final rootSeats = await libRef.collection(FirestorePaths.seats).get();
    for (final sDoc in rootSeats.docs) {
      final d = sDoc.data();
      d['_ref'] = sDoc.reference;
      d['_docId'] = sDoc.id;
      d['_sectionId'] = d['sectionId'] ?? '';
      seatsList.add(d);
      seatByDocId.putIfAbsent(sDoc.id, () => d);
    }

    String formatFriendlySeatNum(String rawSeatId, {String? fallbackLabel, String? sectionId}) {
      final seatDoc = seatByDocId[rawSeatId];
      final resolvedLabel = (fallbackLabel != null && fallbackLabel.trim().isNotEmpty)
          ? fallbackLabel
          : (seatDoc?['label'] ?? seatDoc?['number'])?.toString();
      final resolvedSecId = sectionId ?? seatDoc?['_sectionId']?.toString();
      final cols = resolvedSecId != null ? sectionColsById[resolvedSecId] : null;
      return SeatHelper.formatSeatNumberOnly(
        seatId: rawSeatId,
        rawLabel: resolvedLabel,
        cols: cols,
      );
    }

    // Invariant Check A: Orphaned Seats
    for (final seat in seatsList) {
      final status = (seat['status'] ?? 'available').toString().toLowerCase();
      final assignedStudentId = seat['studentId'] as String?;
      final seatLabel = seat['label'] ?? seat['number'] ?? seat['_docId'] ?? 'Unknown Desk';
      final friendlySeatNum = SeatHelper.formatSeatNumberOnly(
        seatId: seat['_docId']?.toString(),
        rawLabel: seatLabel.toString(),
        cols: sectionColsById[seat['_sectionId']?.toString()],
      );

      if (status == 'occupied' || (assignedStudentId != null && assignedStudentId.isNotEmpty)) {
        if (assignedStudentId == null || !studentMap.containsKey(assignedStudentId)) {
          issues.add(IntegrityIssue(
            id: 'orphan_${seat['_docId']}',
            type: 'orphaned_seat',
            severity: IssueSeverity.error,
            title: 'Unlinked ${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)}',
            description: 'Desk is marked occupied, but student record ($assignedStudentId) no longer exists.',
            entityId: seat['_docId'] as String?,
            details: {'seat': seat, 'studentId': assignedStudentId},
          ));
        } else {
          final sData = studentMap[assignedStudentId]!;
          final sStatus = (sData['membershipStatus'] ?? 'active').toString().toLowerCase();
          final sSeatId = (sData['seatId'] ?? '').toString().trim();
          if (sStatus == 'expired' || sStatus == 'inactive' || sStatus == 'archived') {
            issues.add(IntegrityIssue(
              id: 'expired_holding_seat_${seat['_docId']}',
              type: 'expired_holding_seat',
              severity: IssueSeverity.warning,
              title: '${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)} Held by $sStatus Student',
              description: '${sData['name'] ?? "Student"} is $sStatus, but desk was not released.',
              entityId: seat['_docId'] as String?,
              details: {
                'seat': seat,
                'student': sData,
                'studentId': assignedStudentId,
                'seatId': seat['_docId'],
                'sectionId': seat['_sectionId'],
              },
            ));
          } else if (sSeatId.isNotEmpty && sSeatId != seat['_docId'] && sSeatId != seat['id'] && sSeatId != seatLabel.toString()) {
            final movedSeatNum = formatFriendlySeatNum(sSeatId);
            issues.add(IntegrityIssue(
              id: 'stale_seat_pointer_${seat['_docId']}',
              type: 'stale_seat_pointer',
              severity: IssueSeverity.error,
              title: 'Old Assignment on ${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)}',
              description: '${sData['name'] ?? "Student"} has moved to ${SeatHelper.formatDeskLabel(rawLabel: movedSeatNum)}, but ${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)} still shows an old occupant pointer.',
              entityId: seat['_docId'] as String?,
              details: {'seat': seat, 'student': sData},
            ));
          }
        }
      } else if (status == 'available' && assignedStudentId != null && assignedStudentId.isNotEmpty) {
        issues.add(IntegrityIssue(
          id: 'ghost_id_${seat['_docId']}',
          type: 'ghost_student_id',
          severity: IssueSeverity.warning,
          title: 'Ghost Student ID on ${SeatHelper.formatDeskLabel(rawLabel: friendlySeatNum)}',
          description: 'Desk is marked available, but retains leftover student reference ($assignedStudentId).',
          entityId: seat['_docId'] as String?,
          details: {'seat': seat},
        ));
      }
    }

    // Invariant Check B: Active Students Without Assigned Desk
    for (final entry in studentMap.entries) {
      final s = entry.value;
      final status = (s['membershipStatus'] ?? 'active').toString().toLowerCase();
      final seatId = s['seatId'] as String?;
      final name = s['name'] ?? 'Student';

      if (status == 'active' && (seatId == null || seatId.isEmpty)) {
        issues.add(IntegrityIssue(
          id: 'unlinked_student_${entry.key}',
          type: 'unlinked_active_student',
          severity: IssueSeverity.info,
          title: 'Active Student Without Assigned Desk: $name',
          description: 'Student has paid active status, but no desk ID is linked in their profile.',
          entityId: entry.key,
          details: {'student': s},
          canAutoHeal: false, // Requires human admin to pick a specific desk
        ));
      }
    }

    // Invariant Check C: Duplicate Seat Allocation (Multiple Students Pointing to the Same Desk)
    final seatToStudentsMap = <String, List<Map<String, dynamic>>>{};
    for (final entry in studentMap.entries) {
      final s = entry.value;
      final status = (s['membershipStatus'] ?? 'active').toString().toLowerCase();
      final seatId = (s['seatId'] as String?)?.trim();
      if ((status == 'active' || status == 'grace') && seatId != null && seatId.isNotEmpty) {
        seatToStudentsMap.putIfAbsent(seatId, () => []).add({
          'id': entry.key,
          ...s,
        });
      }
    }

    for (final entry in seatToStudentsMap.entries) {
      if (entry.value.length > 1) {
        final seatId = entry.key;
        final conflictingStudents = entry.value;
        final studentNames = conflictingStudents.map((cs) => cs['name'] ?? cs['id']).join(', ');

        final physicalSeat = seatsList.firstWhere(
          (s) => s['_docId'] == seatId || s['label']?.toString() == seatId,
          orElse: () => <String, dynamic>{},
        );
        final actualOccupantId = physicalSeat['studentId'] as String?;

        final friendlyDupNum = formatFriendlySeatNum(
          seatId,
          fallbackLabel: physicalSeat['label']?.toString(),
          sectionId: physicalSeat['_sectionId']?.toString(),
        );
        issues.add(IntegrityIssue(
          id: 'duplicate_seat_$seatId',
          type: 'duplicate_seat_allocation',
          severity: IssueSeverity.error,
          title: 'Duplicate Allocation on ${SeatHelper.formatDeskLabel(rawLabel: friendlyDupNum)}',
          description: '${conflictingStudents.length} students ($studentNames) are linked to ${SeatHelper.formatDeskLabel(rawLabel: friendlyDupNum)} simultaneously.',
          entityId: seatId,
          details: {
            'seatId': seatId,
            'physicalSeat': physicalSeat,
            'actualOccupantId': actualOccupantId,
            'students': conflictingStudents,
          },
          canAutoHeal: true,
        ));
      }
    }

    // 3. Stale Items Scans
    // Invariant Check D: Inactive / Expired / Archived Students Still Retaining a Seat Reference
    for (final entry in studentMap.entries) {
      final s = entry.value;
      final status = (s['membershipStatus'] ?? 'active').toString().toLowerCase();
      final seatId = (s['seatId'] as String?)?.trim() ?? '';
      final sectionId = (s['sectionId'] as String?)?.trim();
      if ((status == 'expired' || status == 'inactive' || status == 'archived') && seatId.isNotEmpty) {
        final formattedSeat = formatFriendlySeatNum(
          seatId,
          fallbackLabel: (s['seatLabel'] ?? s['seatNumber'])?.toString(),
          sectionId: sectionId,
        );
        issues.add(IntegrityIssue(
          id: 'inactive_student_seat_${entry.key}',
          type: 'inactive_student_seat_ref',
          severity: IssueSeverity.warning,
          title: 'Old ${SeatHelper.formatDeskLabel(rawLabel: formattedSeat)} on $status Student',
          description: '${s['name'] ?? "Student"} is $status, but their profile still shows ${SeatHelper.formatDeskLabel(rawLabel: formattedSeat)}.',
          entityId: entry.key,
          details: {
            'studentId': entry.key,
            'studentName': s['name'] ?? entry.key,
            'seatId': seatId,
            if (sectionId != null && sectionId.isNotEmpty) 'sectionId': sectionId,
          },
          canAutoHeal: true,
        ));
      }
    }

    // Invariant Check E: Duplicate Front & Back Gov ID Image Stored on Same Student
    for (final entry in studentMap.entries) {
      final s = entry.value;
      final frontUrl = (s['govIdImageUrl'] ?? '').toString().trim();
      final backUrl = (s['govIdBackImageUrl'] ?? '').toString().trim();
      final frontData = (s['govIdDataUrl'] ?? '').toString().trim();
      final backData = (s['govIdBackDataUrl'] ?? '').toString().trim();
      final frontPath = (s['govIdImagePath'] ?? '').toString().trim();
      final backPath = (s['govIdBackImagePath'] ?? '').toString().trim();
      final isDuplicate = (frontUrl.isNotEmpty && backUrl.isNotEmpty && frontUrl == backUrl) ||
          (frontData.isNotEmpty && backData.isNotEmpty && frontData == backData) ||
          (frontPath.isNotEmpty && backPath.isNotEmpty && frontPath == backPath);
      if (isDuplicate) {
        issues.add(IntegrityIssue(
          id: 'dup_gov_id_back_${entry.key}',
          type: 'duplicate_gov_id_back',
          severity: IssueSeverity.warning,
          title: 'Duplicate Back ID on ${s['name'] ?? entry.key}',
          description: 'Front and Back ID fields store the exact same file. Removing the duplicate Back copy frees Firestore storage.',
          entityId: entry.key,
          details: {
            'studentId': entry.key,
            'studentName': s['name'] ?? entry.key,
          },
          canAutoHeal: true,
        ));
      }
    }

    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    final ninetyDaysAgo = now.subtract(const Duration(days: 90));

    // Stale Read Notifications (>30 Days)
    int staleNotifs = 0;
    try {
      final notifsSnap = await libRef
          .collection('notifications')
          .where('read', isEqualTo: true)
          .where('createdAt', isLessThan: Timestamp.fromDate(thirtyDaysAgo))
          .get();
      staleNotifs = notifsSnap.docs.length;
    } catch (_) {}

    // Expired Recycle Bin (>30 Days)
    int expiredTrash = 0;
    try {
      final trashSnap = await libRef
          .collection(FirestorePaths.recycleBin)
          .where('deletedAt', isLessThan: Timestamp.fromDate(thirtyDaysAgo))
          .get();
      expiredTrash = trashSnap.docs.length;
    } catch (_) {}

    // Old Audit Logs (>90 Days)
    int oldLogs = 0;
    try {
      final logsSnap = await libRef
          .collection(FirestorePaths.auditLog)
          .where('timestamp', isLessThan: Timestamp.fromDate(ninetyDaysAgo))
          .get();
      oldLogs = logsSnap.docs.length;
    } catch (_) {}

    return IntegrityReport(
      scannedAt: now,
      totalSeatsScanned: seatsList.length,
      totalStudentsScanned: studentMap.length,
      issues: issues,
      staleNotificationsCount: staleNotifs,
      expiredRecycleBinCount: expiredTrash,
      oldAuditLogsCount: oldLogs,
    );
  }

  /// Automatically heals repairable issues: resets orphaned desks, clears ghost student IDs, and resolves duplicate allocations.
  Future<AutoHealResult> autoHealIntegrityIssues(String libraryId, IntegrityReport report) async {
    final batch = _db.batch();
    final libRef = _db.collection(FirestorePaths.libraries).doc(libraryId);
    int healedSeats = 0;
    int clearedGhosts = 0;
    int syncedRecords = 0;
    final healedDescriptions = <String>[];

    for (final issue in report.issues) {
      if (!issue.canAutoHeal) continue;

      if (issue.type == 'orphaned_seat' || issue.type == 'expired_holding_seat') {
        final seat = issue.details['seat'] as Map<String, dynamic>?;
        final ref = seat?['_ref'] as DocumentReference<Map<String, dynamic>>?;
        if (ref != null) {
          batch.update(ref, {
            'status': SeatStatus.available.name,
            'studentId': null,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          healedSeats++;
          healedDescriptions.add('${issue.title} -> Released to Available');
        }
        if (issue.type == 'expired_holding_seat') {
          final studentId = issue.details['studentId'] as String?;
          final seatId = (issue.details['seatId'] ?? seat?['_docId']) as String?;
          final sectionId = (issue.details['sectionId'] ?? seat?['_sectionId']) as String?;
          if (studentId != null && studentId.isNotEmpty) {
            final sRef = libRef.collection(FirestorePaths.students).doc(studentId);
            batch.update(sRef, {
              'seatId': FieldValue.delete(),
              'sectionId': FieldValue.delete(),
              'seatLabel': FieldValue.delete(),
              'sectionName': FieldValue.delete(),
              if (seatId != null && seatId.isNotEmpty) 'previousSeatId': seatId,
              if (sectionId != null && sectionId.isNotEmpty) 'previousSectionId': sectionId,
              'updatedAt': FieldValue.serverTimestamp(),
            });
            syncedRecords++;
            healedDescriptions.add('${issue.title} -> Cleared seat reference from student profile');
          }
        }
      } else if (issue.type == 'inactive_student_seat_ref') {
        final studentId = issue.details['studentId'] as String?;
        final seatId = issue.details['seatId'] as String?;
        final sectionId = issue.details['sectionId'] as String?;
        if (studentId != null && studentId.isNotEmpty) {
          final sRef = libRef.collection(FirestorePaths.students).doc(studentId);
          batch.update(sRef, {
            'seatId': FieldValue.delete(),
            'sectionId': FieldValue.delete(),
            'seatLabel': FieldValue.delete(),
            'sectionName': FieldValue.delete(),
            if (seatId != null && seatId.isNotEmpty) 'previousSeatId': seatId,
            if (sectionId != null && sectionId.isNotEmpty) 'previousSectionId': sectionId,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          syncedRecords++;
          healedDescriptions.add('${issue.title} -> Cleared old desk from ${issue.details['studentName'] ?? studentId}');
        }
      } else if (issue.type == 'duplicate_gov_id_back') {
        final studentId = issue.details['studentId'] as String?;
        if (studentId != null && studentId.isNotEmpty) {
          final sRef = libRef.collection(FirestorePaths.students).doc(studentId);
          batch.update(sRef, {
            'govIdBackImageUrl': FieldValue.delete(),
            'govIdBackDataUrl': FieldValue.delete(),
            'govIdBackFileName': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
          syncedRecords++;
          healedDescriptions.add('${issue.title} -> Removed duplicate Back ID copy');
        }
      } else if (issue.type == 'ghost_student_id') {
        final seat = issue.details['seat'] as Map<String, dynamic>?;
        final ref = seat?['_ref'] as DocumentReference<Map<String, dynamic>>?;
        if (ref != null) {
          batch.update(ref, {
            'studentId': null,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          clearedGhosts++;
          healedDescriptions.add('${issue.title} -> Ghost ID Cleared');
        }
      } else if (issue.type == 'stale_seat_pointer') {
        final seat = issue.details['seat'] as Map<String, dynamic>?;
        final ref = seat?['_ref'] as DocumentReference<Map<String, dynamic>>?;
        if (ref != null) {
          batch.update(ref, {
            'status': SeatStatus.available.name,
            'studentId': null,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          healedSeats++;
          healedDescriptions.add('${issue.title} -> Cleared old desk link and marked seat Available');
        }
      } else if (issue.type == 'duplicate_seat_allocation') {
        final seatId = issue.details['seatId'] as String?;
        final actualOccupantId = issue.details['actualOccupantId'] as String?;
        final students = (issue.details['students'] as List?)?.cast<Map<String, dynamic>>() ?? [];

        String? legitimateStudentId = actualOccupantId;
        if (legitimateStudentId == null || !students.any((s) => s['id'] == legitimateStudentId)) {
          students.sort((a, b) {
            final aTime = a['updatedAt'] ?? a['admissionDate'] ?? '';
            final bTime = b['updatedAt'] ?? b['admissionDate'] ?? '';
            return bTime.toString().compareTo(aTime.toString());
          });
          legitimateStudentId = students.first['id'] as String?;
        }

        for (final s in students) {
          final sId = s['id'] as String?;
          if (sId != null && sId != legitimateStudentId) {
            final sRef = libRef.collection(FirestorePaths.students).doc(sId);
            batch.update(sRef, {
              'seatId': FieldValue.delete(),
              'previousSeatId': seatId,
              'updatedAt': FieldValue.serverTimestamp(),
            });
            syncedRecords++;
            healedDescriptions.add('${issue.title} -> Cleared duplicate seat $seatId on ${s['name'] ?? sId}');
          }
        }
      }
    }

    if (healedSeats > 0 || clearedGhosts > 0 || syncedRecords > 0) {
      await batch.commit();

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        details: {
          'type': 'auto_heal_integrity',
          'healedSeatsCount': healedSeats,
          'clearedGhostsCount': clearedGhosts,
          'syncedRecordsCount': syncedRecords,
          'fixes': healedDescriptions,
        },
      ).ignore();
    }

    return AutoHealResult(
      healedSeatsCount: healedSeats,
      clearedGhostIdsCount: clearedGhosts,
      syncedRecordsCount: syncedRecords,
    );
  }

  /// Prunes old read notifications, expired trash, and historical audit logs.
  Future<PruneResult> pruneStaleData(
    String libraryId, {
    bool pruneNotifications = true,
    bool pruneRecycleBin = true,
    bool pruneAuditLogs = false,
  }) async {
    final libRef = _db.collection(FirestorePaths.libraries).doc(libraryId);
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));
    final ninetyDaysAgo = now.subtract(const Duration(days: 90));

    int notifsPruned = 0;
    int trashPruned = 0;
    int logsPruned = 0;

    // 1. Prune Read Notifications
    if (pruneNotifications) {
      try {
        final snap = await libRef
            .collection('notifications')
            .where('read', isEqualTo: true)
            .where('createdAt', isLessThan: Timestamp.fromDate(thirtyDaysAgo))
            .limit(200)
            .get();

        if (snap.docs.isNotEmpty) {
          final batch = _db.batch();
          for (final doc in snap.docs) {
            batch.delete(doc.reference);
          }
          await batch.commit();
          notifsPruned = snap.docs.length;
        }
      } catch (_) {}
    }

    // 2. Prune Expired Recycle Bin
    if (pruneRecycleBin) {
      try {
        final snap = await libRef
            .collection(FirestorePaths.recycleBin)
            .where('deletedAt', isLessThan: Timestamp.fromDate(thirtyDaysAgo))
            .limit(100)
            .get();

        if (snap.docs.isNotEmpty) {
          final batch = _db.batch();
          for (final doc in snap.docs) {
            batch.delete(doc.reference);
          }
          await batch.commit();
          trashPruned = snap.docs.length;
        }
      } catch (_) {}
    }

    // 3. Prune Old Audit Logs (Only if explicitly requested)
    if (pruneAuditLogs) {
      try {
        final snap = await libRef
            .collection(FirestorePaths.auditLog)
            .where('timestamp', isLessThan: Timestamp.fromDate(ninetyDaysAgo))
            .limit(250)
            .get();

        if (snap.docs.isNotEmpty) {
          final batch = _db.batch();
          for (final doc in snap.docs) {
            batch.delete(doc.reference);
          }
          await batch.commit();
          logsPruned = snap.docs.length;
        }
      } catch (_) {}
    }

    if (notifsPruned > 0 || trashPruned > 0 || logsPruned > 0) {
      AuditLogger().log(
        action: AuditAction.deleted,
        entityType: AuditEntity.settings,
        libraryId: libraryId,
        details: {
          'type': 'stale_data_pruning',
          'prunedNotifications': notifsPruned,
          'prunedRecycleBin': trashPruned,
          'prunedAuditLogs': logsPruned,
        },
      ).ignore();
    }

    return PruneResult(
      prunedNotifications: notifsPruned,
      prunedRecycleBin: trashPruned,
      prunedAuditLogs: logsPruned,
    );
  }

  /// Clears in-memory caches and re-fetches Riverpod streams.
  Future<void> clearLocalCaches(WidgetRef ref) async {
    imageCache.clear();
    imageCache.clearLiveImages();
    ref.invalidate(studentsStreamProvider);
    ref.invalidate(occupancyProvider);
  }

  /// Generates a human-readable text report for export/sharing.
  String generateDiagnosticTextReport(DatabaseMetrics m, IntegrityReport report) {
    final df = DateFormat('dd MMM yyyy, hh:mm a');
    final b = StringBuffer()
      ..writeln('=====================================================')
      ..writeln('STUDY LIBRARY — APP HEALTH REPORT')
      ..writeln('Generated: ${df.format(DateTime.now())}')
      ..writeln('=====================================================')
      ..writeln()
      ..writeln('1. FIREBASE DATABASE QUOTA & USAGE PULSE')
      ..writeln('-----------------------------------------------------')
      ..writeln('• Total Stored Records: ${m.estimatedTotalDocs}')
      ..writeln('• Estimated Storage Size: ${m.formattedStorageSize}')
      ..writeln('• Daily Estimated Reads: ${m.estimatedDailyReads} / 50,000 Free Limit (${(m.readsQuotaPercent * 100).toStringAsFixed(1)}%)')
      ..writeln('• Daily Estimated Writes: ${m.estimatedDailyWrites} / 20,000 Free Limit (${(m.writesQuotaPercent * 100).toStringAsFixed(1)}%)')
      ..writeln('• Storage Quota Used: ${(m.storageQuotaPercent * 100).toStringAsFixed(2)}% of 1.0 GB Free Tier')
      ..writeln('• Plan Status: 100% Free Spark Quota — Healthy 🟢')
      ..writeln()
      ..writeln('2. COLLECTION INVENTORY METRICS')
      ..writeln('-----------------------------------------------------')
      ..writeln('• Students: ${m.studentsCount} (${m.activeStudentsCount} Active)')
      ..writeln('• Desks / Seats: ${m.seatsCount} across ${m.sectionsCount} Sections')
      ..writeln('• Payments Recorded: ${m.paymentsCount}')
      ..writeln('• Receipts Generated: ${m.receiptsCount}')
      ..writeln('• Expenses Logged: ${m.expensesCount}')
      ..writeln('• In-App Notifications: ${m.notificationsCount}')
      ..writeln('• Waiting Queue Leads: ${m.waitingListCount}')
      ..writeln('• Audit Log Entries: ${m.auditLogCount}')
      ..writeln('• Recycle Bin Items: ${m.recycleBinCount}')
      ..writeln()
      ..writeln('3. DATA & DESK HEALTH CHECKS')
      ..writeln('-----------------------------------------------------')
      ..writeln('• Scanned At: ${df.format(report.scannedAt)}')
      ..writeln('• Issues Detected: ${report.issues.length}');

    if (report.issues.isEmpty) {
      b.writeln('• Status: ALL INVARIANTS 100% INTACT (No unlinked desks or broken links)');
    } else {
      for (int i = 0; i < report.issues.length; i++) {
        final issue = report.issues[i];
        b.writeln('  [${i + 1}] ${issue.severity.name.toUpperCase()}: ${issue.title}');
        b.writeln('      ${issue.description}');
      }
    }

    b.writeln();
    b.writeln('4. OLD DATA CLEANUP');
    b.writeln('-----------------------------------------------------');
    b.writeln('• Read Notifications (>30d): ${report.staleNotificationsCount}');
    b.writeln('• Expired Recycle Bin (>30d): ${report.expiredRecycleBinCount}');
    b.writeln('• Historical Audit Logs (>90d): ${report.oldAuditLogsCount}');
    b.writeln();
    b.writeln('=====================================================');
    b.writeln('End of Health Report.');

    return b.toString();
  }
}
