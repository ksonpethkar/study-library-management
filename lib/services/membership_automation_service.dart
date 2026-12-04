import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/expiry_notification_service.dart';
import 'package:study_library/services/waiting_list_promotion_service.dart';

/// Summary report returned after running membership automation.
class AutomationResult {
  final int checkedCount;
  final int enteredGraceCount;
  final int expiredCount;
  final int releasedSeatsCount;

  const AutomationResult({
    this.checkedCount = 0,
    this.enteredGraceCount = 0,
    this.expiredCount = 0,
    this.releasedSeatsCount = 0,
  });

  bool get hasChanges =>
      enteredGraceCount > 0 || expiredCount > 0 || releasedSeatsCount > 0;
}

/// 100% Free Client-Side Automation Service for Firebase Spark Tier.
///
/// Runs daily maintenance whenever the admin opens the dashboard:
/// - Detects plans that reached their end date.
/// - Transitions active students to `grace` during their grace period.
/// - Once the grace period expires, transitions students to `expired`
///   and auto-releases their seat back to `available` on the seat map.
/// - Fires local notification alerts for upcoming expiries.
class MembershipAutomationService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static bool _isRunning = false;

  /// Runs daily maintenance for the specified library.
  /// Set [force] = true to bypass the 4-hour cooldown (e.g. from Settings screen).
  static Future<AutomationResult> runDailyMaintenance(
    String libraryId, {
    bool force = false,
  }) async {
    if (_isRunning || libraryId.isEmpty) return const AutomationResult();
    _isRunning = true;

    try {
      final now = DateTime.now();
      final libRef = _firestore.collection('libraries').doc(libraryId);
      final libDoc = await libRef.get();

      if (!libDoc.exists) return const AutomationResult();

      final data = libDoc.data() ?? {};

      // 4-hour cooldown unless forced
      if (!force) {
        final lastRunStr = data['lastAutomationRunAt'] as String?;
        if (lastRunStr != null) {
          final lastRun = DateTime.tryParse(lastRunStr);
          if (lastRun != null && now.difference(lastRun).inHours < 4) {
            return const AutomationResult();
          }
        }
      }

      // Load grace period from settings/grace_period document (admin-configured).
      // Falls back to 3 days if not configured yet.
      // Key is 'defaultDays' and 'planOverrides' (as saved by GracePeriodScreen).
      int defaultGraceDays = 3;
      final planOverrides = <String, int>{};
      try {
        final gracePeriodDoc = await libRef
            .collection('settings')
            .doc('grace_period')
            .get();
        if (gracePeriodDoc.exists) {
          final data = gracePeriodDoc.data();
          if (data != null) {
            defaultGraceDays =
                (data['defaultDays'] as num?)?.toInt() ?? 3;
            final rawOverrides = data['planOverrides'] as Map<String, dynamic>?;
            if (rawOverrides != null) {
              rawOverrides.forEach((k, v) {
                if (v is num) {
                  planOverrides[k] = v.toInt();
                } else if (v is String) {
                  final parsed = int.tryParse(v);
                  if (parsed != null) planOverrides[k] = parsed;
                }
              });
            }
          }
        }
      } catch (_) {
        // Use default if settings not found
      }

      // Query catalog plans to load plan-level gracePeriodDays (Recommendation 1: Single Source of Truth)
      final planGraceDays = <String, int>{};
      try {
        final plansSnap = await libRef.collection('plans').get();
        for (final pDoc in plansSnap.docs) {
          final pData = pDoc.data();
          final gDays = (pData['gracePeriodDays'] as num?)?.toInt();
          if (gDays != null) planGraceDays[pDoc.id] = gDays;
        }
      } catch (_) {}

      bool autoReleaseSeat = true;
      try {
        final cancelDoc = await libRef.collection('settings').doc('cancellation_policy').get();
        if (cancelDoc.exists && cancelDoc.data()?['autoReleaseSeat'] == false) {
          autoReleaseSeat = false;
        }
      } catch (_) {}

      // Query all students who are currently active or in grace
      final studentsSnap = await libRef
          .collection('students')
          .where('membershipStatus', whereIn: [
            MembershipStatus.active.name,
            MembershipStatus.grace.name,
          ])
          .get();

      int checked = studentsSnap.docs.length;
      int enteredGrace = 0;
      int currentInGrace = 0;
      int expired = 0;
      int releasedSeats = 0;
      final newlyReleasedSeats = <Map<String, String>>[];

      var batch = _firestore.batch();
      int batchOpCount = 0;
      final pendingBatches = <Future<void>>[];

      void queueOp(void Function(WriteBatch b) op) {
        op(batch);
        batchOpCount++;
        if (batchOpCount >= 450) {
          pendingBatches.add(batch.commit());
          batch = _firestore.batch();
          batchOpCount = 0;
        }
      }

      for (final doc in studentsSnap.docs) {
        final studentData = doc.data();
        final planEndRaw = studentData['planEndDate'];
        if (planEndRaw == null) continue;

        DateTime? planEnd;
        if (planEndRaw is Timestamp) {
          planEnd = planEndRaw.toDate();
        } else if (planEndRaw is String) {
          planEnd = DateTime.tryParse(planEndRaw);
        } else if (planEndRaw is int) {
          planEnd = DateTime.fromMillisecondsSinceEpoch(planEndRaw);
        }

        if (planEnd == null) continue;

        // Resolve plan-specific override, catalog plan setting, or global default (3-tier resolution)
        final studentPlanId = studentData['planId'] as String?;
        final int effectiveGraceDays = (studentPlanId != null && planOverrides.containsKey(studentPlanId))
            ? planOverrides[studentPlanId]!
            : (studentPlanId != null && planGraceDays.containsKey(studentPlanId)
                ? planGraceDays[studentPlanId]!
                : defaultGraceDays);

        // Always anchor graceEnd to current effectiveGraceDays so policy changes reflect immediately
        final DateTime graceEnd = planEnd.add(Duration(days: effectiveGraceDays));
        DateTime? existingGraceEnd;
        final graceEndRaw = studentData['graceEndDate'];
        if (graceEndRaw is Timestamp) {
          existingGraceEnd = graceEndRaw.toDate();
        } else if (graceEndRaw is String) {
          existingGraceEnd = DateTime.tryParse(graceEndRaw);
        }

        final currentStatus =
            studentData['membershipStatus'] as String? ?? 'active';
        final seatId = studentData['seatId'] as String?;
        final sectionId = studentData['sectionId'] as String?;
        final studentName = studentData['name'] as String? ?? 'Student';
        final studentUserId = studentData['userId'] as String? ?? doc.id;
        final rawSeatLabel = (studentData['seatLabel'] ?? '').toString().trim();
        final seatText = (rawSeatLabel.isNotEmpty || (seatId != null && seatId.isNotEmpty))
            ? SeatHelper.formatDeskLabel(seatId: seatId ?? rawSeatLabel, rawLabel: rawSeatLabel)
            : 'your study desk';

        // Multi-stage renewal tracking
        final remindedStages = List<String>.from(studentData['remindedStages'] as List<dynamic>? ?? []);
        bool updatedStages = false;

        final todayMid = DateTime(now.year, now.month, now.day);
        final planEndMid = DateTime(planEnd.year, planEnd.month, planEnd.day);
        final daysLeft = planEndMid.difference(todayMid).inDays;

        // Stage 1: T-3 Days (Upcoming Expiry Reminder)
        if (daysLeft == 3 && currentStatus == MembershipStatus.active.name) {
          if (!remindedStages.contains('T-3')) {
            remindedStages.add('T-3');
            updatedStages = true;
            libRef.collection('notifications').add({
              'title': '📅 Membership Expiring in 3 Days',
              'body': 'Hello $studentName, your membership for $seatText expires in 3 days. Renew now to retain your seat!',
              'targetRole': 'student',
              'targetUserId': studentUserId,
              'type': 'plan_expiring',
              'actionRoute': '/student/renew',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
        }

        // Stage 2: T-0 Day (Expires Today Urgent Notice)
        if (daysLeft == 0 && currentStatus == MembershipStatus.active.name) {
          if (!remindedStages.contains('T-0')) {
            remindedStages.add('T-0');
            updatedStages = true;
            libRef.collection('notifications').add({
              'title': '⚠️ Membership Expires Today!',
              'body': 'Dear $studentName, today is the final day of your current pass for $seatText. Tap to renew now.',
              'targetRole': 'student',
              'targetUserId': studentUserId,
              'type': 'plan_expiring',
              'actionRoute': '/student/renew',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
        }

        // Stage 3: Dynamic Eve-of-Grace Warning (1 day before grace period ends)
        final graceEndMid = DateTime(graceEnd.year, graceEnd.month, graceEnd.day);
        final daysUntilGraceEnd = graceEndMid.difference(todayMid).inDays;
        final isInGraceWindow = currentStatus == MembershipStatus.grace.name ||
            (now.isAfter(planEnd) && now.isBefore(graceEnd));

        if (daysUntilGraceEnd == 1 && isInGraceWindow) {
          if (!remindedStages.contains('T+2') && !remindedStages.contains('grace_eve')) {
            remindedStages.add('grace_eve');
            updatedStages = true;
            libRef.collection('notifications').add({
              'title': '🚨 Final Grace Warning: Desk Release Tomorrow',
              'body': '$studentName, your grace period ends tomorrow. Renew today to retain your allocated $seatText!',
              'targetRole': 'student',
              'targetUserId': studentUserId,
              'type': 'plan_expired',
              'actionRoute': '/student/renew',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
        }

        if (updatedStages) {
          queueOp((b) => b.update(doc.reference, {'remindedStages': remindedStages}));
        }

        // ── SCENARIO A: Expired past grace period ──────────────────────────
        // Date-only comparison matching RenewPlanScreen so midnight/timezone offsets don't hide grace/expired students.
        if (todayMid.isAfter(planEndMid) &&
            (todayMid.isAfter(graceEndMid) || todayMid.isAtSameMomentAs(graceEndMid))) {
          expired++;
          final studentUpdate = <String, dynamic>{
            'membershipStatus': MembershipStatus.expired.name,
            'updatedAt': FieldValue.serverTimestamp(),
          };

          // Auto-release seat if assigned and cancellation_policy.autoReleaseSeat is enabled
          if (autoReleaseSeat &&
              seatId != null &&
              seatId.isNotEmpty &&
              sectionId != null &&
              sectionId.isNotEmpty) {
            final seatRef = libRef
                .collection('sections')
                .doc(sectionId)
                .collection('seats')
                .doc(seatId);

            queueOp((b) => b.update(seatRef, {
              'status': SeatStatus.available.name,
              'studentId': null,
              'studentName': FieldValue.delete(),
              'assignedAt': FieldValue.delete(),
              'vacatedAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            }));

            studentUpdate['seatId'] = null;
            studentUpdate['seatLabel'] = null;
            studentUpdate['sectionId'] = null;
            studentUpdate['previousSeatId'] = seatId;
            studentUpdate['previousSectionId'] = sectionId;
            releasedSeats++;
            newlyReleasedSeats.add({
              'seatId': seatId,
              'sectionId': sectionId,
              'studentName': studentName,
            });
          }

          queueOp((b) => b.update(doc.reference, studentUpdate));

          // Student Notification: Post-Grace Expiry & Seat Released
          libRef.collection('notifications').add({
            'title': 'Desk Released — Grace Period Concluded',
            'body': 'Dear $studentName, your grace period for $seatText has concluded, so the desk has been opened for other scholars. You are always welcome to renew anytime and choose a new desk.',
            'targetRole': 'student',
            'targetUserId': studentUserId,
            'type': 'seat_deallocated',
            'actionRoute': '/student/renew',
            'read': false,
            'createdAt': FieldValue.serverTimestamp(),
          });

          // Write audit log entry
          final auditRef = libRef.collection('audit_log').doc();
          queueOp((b) => b.set(auditRef, {
            'action': 'expired',
            'entityType': 'student',
            'entityId': doc.id,
            'userId': 'system_automation',
            'timestamp': FieldValue.serverTimestamp(),
            'details': {
              'studentName': studentName,
              'seatReleased': seatId != null && seatId.isNotEmpty,
              'releasedSeatId': seatId,
              'reason': 'Plan and grace period expired',
            },
          }));
        }
        // ── SCENARIO B: Plan expired, currently in grace period ────────────
        else if (todayMid.isAfter(planEndMid) && todayMid.isBefore(graceEndMid)) {
          currentInGrace++;
          if (currentStatus != MembershipStatus.grace.name) {
            enteredGrace++;
            queueOp((b) => b.update(doc.reference, {
              'membershipStatus': MembershipStatus.grace.name,
              'graceEndDate': Timestamp.fromDate(graceEnd),
              if ((seatId == null || seatId.isEmpty) && rawSeatLabel.isNotEmpty) 'seatLabel': null,
              'updatedAt': FieldValue.serverTimestamp(),
            }));

            // Student Notification: Entered Grace Period
            final formattedGraceEnd = DateFormat('dd MMM yyyy').format(graceEnd);
            libRef.collection('notifications').add({
              'title': '⏳ Plan Expired — Seat Held in Grace Period',
              'body': '$studentName, your study plan expired today. Your desk ($seatText) is temporarily reserved for you until $formattedGraceEnd under our grace policy. Renew now to retain your seat!',
              'targetRole': 'student',
              'targetUserId': studentUserId,
              'type': 'entered_grace',
              'actionRoute': '/student/renew',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });

            // Write audit log entry
            final auditRef = libRef.collection('audit_log').doc();
            queueOp((b) => b.set(auditRef, {
              'action': 'updated',
              'entityType': 'student',
              'entityId': doc.id,
              'userId': 'system_automation',
              'timestamp': FieldValue.serverTimestamp(),
              'details': {
                'studentName': studentName,
                'note': 'Plan expired. Entered grace period until ${graceEnd.toLocal().toString().split(" ")[0]}',
              },
            }));
          } else {
            // Already in grace: sync graceEndDate if policy changed, and heal stale seatLabel if seatId is null
            final graceChanged = existingGraceEnd == null ||
                existingGraceEnd.difference(graceEnd).inMinutes.abs() > 1;
            final staleLabel = (seatId == null || seatId.isEmpty) && rawSeatLabel.isNotEmpty;
            if (graceChanged || staleLabel) {
              queueOp((b) => b.update(doc.reference, {
                if (graceChanged) 'graceEndDate': Timestamp.fromDate(graceEnd),
                if (staleLabel) 'seatLabel': null,
                'updatedAt': FieldValue.serverTimestamp(),
              }));
            }
          }
        }
      }

      // Auto-unfreeze students whose study freeze duration has concluded
      try {
        final frozenSnap = await libRef
            .collection('students')
            .where('isFrozen', isEqualTo: true)
            .get();

        for (final doc in frozenSnap.docs) {
          final sData = doc.data();
          final rawFreezeEnd = sData['freezeEndDate'];
          DateTime? fEnd;
          if (rawFreezeEnd is Timestamp) {
            fEnd = rawFreezeEnd.toDate();
          } else if (rawFreezeEnd is String) {
            fEnd = DateTime.tryParse(rawFreezeEnd);
          }
          if (fEnd != null && now.isAfter(fEnd)) {
            queueOp((b) => b.update(doc.reference, {
              'isFrozen': false,
              'freezeStatus': 'completed',
              'updatedAt': FieldValue.serverTimestamp(),
            }));

            // Notify student that study freeze has concluded
            libRef.collection('notifications').add({
              'title': '🎉 Study Freeze Concluded',
              'body': 'Welcome back, ${sData['name'] ?? 'Student'}! Your study freeze has ended and your pass is now active again.',
              'targetRole': 'student',
              'targetUserId': sData['userId'] as String? ?? doc.id,
              'type': 'admission',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          }
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Freeze auto-unfreeze check error: $e');
      }

      // Record last run time & operational summary report
      final report = <String, dynamic>{
        'runAt': now.toIso8601String(),
        'totalChecked': checked,
        'totalGrace': currentInGrace,
        'enteredGrace': enteredGrace,
        'totalExpired': expired,
        'totalReleasedSeats': releasedSeats,
        'source': 'client_automation_service',
      };

      queueOp((b) => b.set(libRef, {
        'lastAutomationRunAt': now.toIso8601String(),
        'lastMaintenanceReport': report,
      }, SetOptions(merge: true)));

      if (batchOpCount > 0) {
        pendingBatches.add(batch.commit());
      }
      if (pendingBatches.isNotEmpty) {
        await Future.wait(pendingBatches);
      }

      // Phase 3 Automation Cascade: Link Seat Release directly to Waiting List Promotion Pipeline
      if (newlyReleasedSeats.isNotEmpty) {
        final promotionService = WaitingListPromotionService();
        for (final rel in newlyReleasedSeats) {
          try {
            await promotionService.handleSeatReleaseCascade(
              libraryId: libraryId,
              sectionId: rel['sectionId']!,
              seatId: rel['seatId']!,
              seatLabel: 'Seat ${rel['seatId']}',
            );
          } catch (e) {
            if (kDebugMode) debugPrint('Waiting list auto-promotion error: $e');
          }
        }
      }

      // Also trigger upcoming expiry notification checks
      try {
        await ExpiryNotificationService.checkExpiringPlans(libraryId);
      } catch (e) {
        if (kDebugMode) debugPrint('Expiry notification check error: $e');
      }

      // Check and cascade expired 2-hour waiting list holds
      try {
        await WaitingListPromotionService().checkAndCascadeExpiredHolds(libraryId);
      } catch (e) {
        if (kDebugMode) debugPrint('Expired waiting list hold cascade check error: $e');
      }

      return AutomationResult(
        checkedCount: checked,
        enteredGraceCount: enteredGrace,
        expiredCount: expired,
        releasedSeatsCount: releasedSeats,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('Membership automation failed: $e');
      return const AutomationResult();
    } finally {
      _isRunning = false;
    }
  }
}
