import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/expiry_notification_service.dart';
import 'package:study_library/services/student_intelligence_service.dart';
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

      // Offline-first guard: never run auto-release or due updates from stale cached data.
      if (!libDoc.exists || libDoc.metadata.isFromCache) return const AutomationResult();

      final data = libDoc.data() ?? {};

      // 12-hour cooldown (twice daily max) unless forced — prevents Spark read spikes
      if (!force) {
        final lastRunStr = data['lastAutomationRunAt'] as String?;
        if (lastRunStr != null) {
          final lastRun = DateTime.tryParse(lastRunStr);
          if (lastRun != null && now.difference(lastRun).inHours < 12) {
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

      // Query catalog plans to load plan-level gracePeriodDays & duration (Single Source of Truth)
      final planGraceDays = <String, int>{};
      final plansData = <String, Map<String, dynamic>>{};
      try {
        final plansSnap = await libRef.collection('plans').get();
        for (final pDoc in plansSnap.docs) {
          final pData = pDoc.data();
          plansData[pDoc.id] = pData;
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

        // Stage 0: Freeze Guard & Auto-Resume
        if (studentData['isFrozen'] == true) {
          DateTime? freezeEnd;
          final rawFreezeEnd = studentData['freezeEndDate'];
          if (rawFreezeEnd is Timestamp) {
            freezeEnd = rawFreezeEnd.toDate();
          } else if (rawFreezeEnd is String) {
            freezeEnd = DateTime.tryParse(rawFreezeEnd);
          } else if (rawFreezeEnd is int) {
            freezeEnd = DateTime.fromMillisecondsSinceEpoch(rawFreezeEnd);
          }
          final freezeEndMid = freezeEnd != null
              ? DateTime(freezeEnd.year, freezeEnd.month, freezeEnd.day)
              : null;

          if (freezeEndMid == null || !todayMid.isAfter(freezeEndMid)) {
            // Actively frozen: protect from grace/expiry and skip reminders
            continue;
          }

          // Freeze ended: auto-resume pass
          queueOp((b) => b.update(doc.reference, {
            'isFrozen': false,
            'freezeStartDate': FieldValue.delete(),
            'freezeEndDate': FieldValue.delete(),
            'freezeReason': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          }));

          libRef.collection('notifications').add({
            'title': '☀️ Pass Resumed — Welcome Back!',
            'body': 'Hello $studentName, your study leave has ended and your pass for $seatText is active again.',
            'targetRole': 'student',
            'targetUserId': studentUserId,
            'type': 'pass_resumed',
            'actionRoute': '/student',
            'read': false,
            'createdAt': FieldValue.serverTimestamp(),
          });

          final unfreezeAuditRef = libRef.collection('audit_log').doc();
          queueOp((b) => b.set(unfreezeAuditRef, {
            'action': 'auto_unfreeze',
            'entityType': 'student',
            'entityId': doc.id,
            'userId': 'system_automation',
            'timestamp': FieldValue.serverTimestamp(),
            'details': {'studentName': studentName},
          }));
        }

        // Stage 0.5: Queued Plan Auto-Activation (scheduledPlanId)
        final scheduledPlanId = (studentData['scheduledPlanId'] ?? '').toString().trim();
        if (todayMid.isAfter(planEndMid) &&
            scheduledPlanId.isNotEmpty &&
            plansData.containsKey(scheduledPlanId)) {
          final nextPlan = plansData[scheduledPlanId]!;
          final dur = ((nextPlan['duration'] as num?)?.toInt() ?? 1).clamp(1, 3650);
          final unit = (nextPlan['durationUnit'] ?? 'months').toString().toLowerCase();
          final newStart = todayMid.difference(planEndMid).inDays <= 1 ? planEndMid : todayMid;
          final DateTime newEnd;
          if (unit == 'days') {
            newEnd = newStart.add(Duration(days: dur));
          } else if (unit == 'weeks') {
            newEnd = newStart.add(Duration(days: dur * 7));
          } else {
            final targetMonth = newStart.month + dur;
            final lastDayOfTargetMonth = DateTime(newStart.year, targetMonth + 1, 0).day;
            final clampedDay = newStart.day > lastDayOfTargetMonth ? lastDayOfTargetMonth : newStart.day;
            newEnd = DateTime(newStart.year, targetMonth, clampedDay);
          }

          final nextPlanName = (studentData['scheduledPlanName'] ?? nextPlan['name'] ?? 'Queued Plan').toString();
          queueOp((b) => b.update(doc.reference, {
            'planId': scheduledPlanId,
            'membershipStatus': MembershipStatus.active.name,
            'planStartDate': Timestamp.fromDate(newStart),
            'planEndDate': Timestamp.fromDate(newEnd),
            'graceEndDate': FieldValue.delete(),
            'remindedStages': <String>[],
            'scheduledPlanId': FieldValue.delete(),
            'scheduledPlanName': FieldValue.delete(),
            'customPlanName': FieldValue.delete(),
            'customPlanFee': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          }));

          libRef.collection('notifications').add({
            'title': '✅ Queued Plan Activated',
            'body': 'Hello $studentName, your scheduled plan ($nextPlanName) is now active for $seatText until ${DateFormat('dd MMM yyyy').format(newEnd)}.',
            'targetRole': 'student',
            'targetUserId': studentUserId,
            'type': 'plan_activated',
            'actionRoute': '/student/membership',
            'read': false,
            'createdAt': FieldValue.serverTimestamp(),
          });

          final schedAuditRef = libRef.collection('audit_log').doc();
          queueOp((b) => b.set(schedAuditRef, {
            'action': 'scheduled_plan_activated',
            'entityType': 'student',
            'entityId': doc.id,
            'userId': 'system_automation',
            'timestamp': FieldValue.serverTimestamp(),
            'details': {
              'studentName': studentName,
              'scheduledPlanId': scheduledPlanId,
              'scheduledPlanName': nextPlanName,
            },
          }));
          continue;
        }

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

        // Stage 1.5: Pending Fee Due Reminders (D+3, D+7, D+14)
        final pendingDue = (studentData['pendingDueBalance'] as num?)?.toDouble() ?? 0.0;
        if (pendingDue > 0) {
          final rawDueSince = studentData['paymentDueSince'] ??
              studentData['updatedAt'] ??
              studentData['planStartDate'];
          DateTime? dueSince;
          if (rawDueSince is Timestamp) {
            dueSince = rawDueSince.toDate();
          } else if (rawDueSince is String) {
            dueSince = DateTime.tryParse(rawDueSince);
          } else if (rawDueSince is int) {
            dueSince = DateTime.fromMillisecondsSinceEpoch(rawDueSince);
          }
          if (dueSince != null) {
            final dueSinceMid = DateTime(dueSince.year, dueSince.month, dueSince.day);
            final daysOverdue = todayMid.difference(dueSinceMid).inDays;
            for (final milestone in const [3, 7, 14]) {
              final stageKey = 'DUE+$milestone';
              if (daysOverdue >= milestone && !remindedStages.contains(stageKey)) {
                remindedStages.add(stageKey);
                updatedStages = true;
                final dueStr = pendingDue.round().toString();
                libRef.collection('notifications').add({
                  'title': '💳 Pending Fee Reminder (₹$dueStr)',
                  'body': 'Hello $studentName, you have an outstanding balance of ₹$dueStr for $seatText. Please clear your dues via UPI or at the desk.',
                  'targetRole': 'student',
                  'targetUserId': studentUserId,
                  'type': 'due_reminder',
                  'stage': stageKey,
                  'actionRoute': '/student',
                  'read': false,
                  'createdAt': FieldValue.serverTimestamp(),
                });
                break;
              }
            }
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

          // Auto-release seat ONLY if still owned by this student (atomic transaction prevents evicting a new occupant)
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

            bool releasedThisSeat = false;
            try {
              releasedThisSeat = await _firestore.runTransaction<bool>((tx) async {
                final seatSnap = await tx.get(seatRef);
                if (!seatSnap.exists) return false;
                final sOwner = (seatSnap.data()?['studentId'] ?? '').toString();
                if (sOwner.isNotEmpty && sOwner != doc.id) {
                  return false;
                }
                tx.update(seatRef, {
                  'status': SeatStatus.available.name,
                  'studentId': null,
                  'studentName': FieldValue.delete(),
                  'assignedAt': FieldValue.delete(),
                  'vacatedAt': FieldValue.serverTimestamp(),
                  'updatedAt': FieldValue.serverTimestamp(),
                });
                return true;
              });
            } catch (_) {
              releasedThisSeat = false;
            }

            if (releasedThisSeat) {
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
        'withinReminderHours': StudentIntelligenceService.isWithinReminderHours(now),
      }, SetOptions(merge: true)));

      // Clean up abandoned 72h desk_payment_pending requests so students can retry via UPI
      expireAbandonedDeskRenewals(libRef, now).ignore();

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

      // Stage 6 (Spark-Tier Mirror): Post-Expiry Win-Back Nudges (E+7, E+30)
      try {
        final todayMidWin = DateTime(now.year, now.month, now.day);
        final expiredSnap = await libRef
            .collection('students')
            .where('membershipStatus', isEqualTo: MembershipStatus.expired.name)
            .get();
        for (final expDoc in expiredSnap.docs) {
          final es = expDoc.data();
          final rawRef = es['graceEndDate'] ?? es['planEndDate'];
          DateTime? refDate;
          if (rawRef is Timestamp) {
            refDate = rawRef.toDate();
          } else if (rawRef is String) {
            refDate = DateTime.tryParse(rawRef);
          } else if (rawRef is int) {
            refDate = DateTime.fromMillisecondsSinceEpoch(rawRef);
          }
          if (refDate == null) continue;
          final refMid = DateTime(refDate.year, refDate.month, refDate.day);
          final daysSinceExpired = todayMidWin.difference(refMid).inDays;
          final expStages = List<String>.from(es['remindedStages'] as List<dynamic>? ?? []);
          for (final milestone in const [7, 30]) {
            final winKey = 'WINBACK+$milestone';
            if (daysSinceExpired >= milestone &&
                daysSinceExpired < milestone + 2 &&
                !expStages.contains(winKey)) {
              expStages.add(winKey);
              final expName = (es['name'] ?? 'Student').toString();
              final expUid = (es['userId'] ?? expDoc.id).toString();
              await libRef.collection('notifications').add({
                'title': '📚 We Miss You at the Study Hall!',
                'body': 'Hello $expName, ready to resume your prep? Desks are open—rejoin in 1 tap without re-registering.',
                'targetRole': 'student',
                'targetUserId': expUid,
                'type': 'winback_reminder',
                'stage': winKey,
                'actionRoute': '/student/renew',
                'read': false,
                'createdAt': FieldValue.serverTimestamp(),
              });
              await expDoc.reference.update({'remindedStages': expStages});
              break;
            }
          }
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Spark-tier win-back check error: $e');
      }

      // Request SLA Check (Spark-Tier Mirror): >4h pending nudge & >48h desk_payment_pending expiry
      try {
        final isBusinessHours = now.hour >= 8 && now.hour <= 22;
        final pendingReqsSnap = await libRef
            .collection('requests')
            .where('status', whereIn: ['pending', 'desk_payment_pending'])
            .get();
        for (final reqDoc in pendingReqsSnap.docs) {
          final reqData = reqDoc.data();
          final createdRaw = reqData['createdAt'];
          DateTime? createdAt;
          if (createdRaw is Timestamp) {
            createdAt = createdRaw.toDate();
          } else if (createdRaw is String) {
            createdAt = DateTime.tryParse(createdRaw);
          }
          if (createdAt == null) continue;
          final ageHours = now.difference(createdAt).inMinutes / 60.0;
          final reqStatus = (reqData['status'] ?? '').toString().toLowerCase();

          if (reqStatus == 'pending' &&
              isBusinessHours &&
              ageHours >= 4 &&
              reqData['slaNudged'] != true) {
            await reqDoc.reference.update({
              'slaNudged': true,
              'slaNudgedAt': FieldValue.serverTimestamp(),
            });
            await libRef.collection('notifications').add({
              'title': '⏳ Pending Request Awaiting Review (>4h)',
              'body': '${reqData['studentName'] ?? 'A student'} has a ${reqData['type'] ?? 'registration'} request waiting for ${ageHours.floor()}h.',
              'targetRole': 'admin',
              'type': 'request_sla_nudge',
              'actionRoute': '/admin/requests',
              'read': false,
              'createdAt': FieldValue.serverTimestamp(),
            });
          } else if (reqStatus == 'desk_payment_pending' && ageHours >= 48) {
            await reqDoc.reference.update({
              'status': 'expired',
              'expiredReason': 'Desk payment window (48h) elapsed',
              'updatedAt': FieldValue.serverTimestamp(),
            });
            final targetUid = (reqData['userId'] ?? reqData['studentId'] ?? '').toString();
            if (targetUid.isNotEmpty) {
              await libRef.collection('notifications').add({
                'title': '⏰ Desk Payment Hold Expired',
                'body': 'Your 48-hour desk payment window has elapsed. Please submit a new request when ready.',
                'targetRole': 'student',
                'targetUserId': targetUid,
                'type': 'request_expired',
                'actionRoute': '/student',
                'read': false,
                'createdAt': FieldValue.serverTimestamp(),
              });
            }
          }
        }
      } catch (e) {
        if (kDebugMode) debugPrint('Spark-tier request SLA check error: $e');
      }

      // Seat <-> Student Symmetry Self-Healer (clears orphan occupied seats)
      await _healSeatStudentSymmetry(libRef, now);

      // Spark-Tier Daily Cloud Backup Snapshot (1x/day, 30-day rolling retention)
      await _ensureDailyCloudSnapshot(libRef, now);

      // Spark-Tier Daily Birthday In-App Alerts (1x/day)
      await _sendBirthdayAlertsIfToday(libRef, data, now);

      // Spark-Tier Storage Hygiene: strip >90d payment_proof screenshots (keep UTR & receipt metadata)
      await _purgeOldPaymentScreenshots(libRef, now);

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

  /// Releases orphan `occupied` seats whose `studentId` is missing, archived,
  /// or no longer points back to the same seat.
  static Future<void> _healSeatStudentSymmetry(
    DocumentReference<Map<String, dynamic>> libRef,
    DateTime now,
  ) async {
    try {
      final studentsSnap = await libRef.collection('students').get();
      final activeStudentSeats = <String, String?>{};
      for (final sDoc in studentsSnap.docs) {
        final sData = sDoc.data();
        final st = (sData['membershipStatus'] ?? '').toString().toLowerCase();
        if (st == 'archived' || st == 'expired' || st == 'blocked') continue;
        activeStudentSeats[sDoc.id] = sData['seatId'] as String?;
      }

      final sectionsSnap = await libRef.collection('sections').get();
      for (final secDoc in sectionsSnap.docs) {
        final occSeats = await secDoc.reference
            .collection('seats')
            .where('status', isEqualTo: SeatStatus.occupied.name)
            .get();
        for (final seatDoc in occSeats.docs) {
          final seatData = seatDoc.data();
          final sId = (seatData['studentId'] ?? '').toString();
          final matchesStudent =
              sId.isNotEmpty && activeStudentSeats[sId] == seatDoc.id;
          if (!matchesStudent) {
            await seatDoc.reference.update({
              'status': SeatStatus.available.name,
              'studentId': null,
              'studentName': FieldValue.delete(),
              'assignedAt': FieldValue.delete(),
              'vacatedAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
            await libRef.collection('audit_log').add({
              'action': 'auto_heal_orphan_seat',
              'entityType': 'seat',
              'entityId': seatDoc.id,
              'userId': 'system_automation',
              'timestamp': FieldValue.serverTimestamp(),
              'details': {
                'previousStudentId': sId,
                'healedAt': now.toIso8601String(),
              },
            });
          }
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Seat symmetry self-healer error: $e');
    }
  }

  /// Ensures one daily cloud backup snapshot metadata record exists for today
  /// and prunes snapshots older than 30 days (Spark-tier safe).
  static Future<void> _ensureDailyCloudSnapshot(
    DocumentReference<Map<String, dynamic>> libRef,
    DateTime now,
  ) async {
    try {
      final dateKey = DateFormat('yyyy-MM-dd').format(now);
      final todayRef = libRef.collection('daily_backups').doc(dateKey);
      final existing = await todayRef.get();
      if (existing.exists) return;

      final studentsSnap = await libRef.collection('students').get();
      final paymentsSnap = await libRef.collection('payments').get();
      final receiptsSnap = await libRef.collection('receipts').get();
      final plansSnap = await libRef.collection('plans').get();

      await todayRef.set({
        'dateKey': dateKey,
        'createdAt': FieldValue.serverTimestamp(),
        'source': 'spark_client_daily_auto',
        'counts': {
          'students': studentsSnap.size,
          'payments': paymentsSnap.size,
          'receipts': receiptsSnap.size,
          'plans': plansSnap.size,
        },
      });

      final cutoff = now.subtract(const Duration(days: 30));
      final oldSnap = await libRef
          .collection('daily_backups')
          .where('createdAt', isLessThan: Timestamp.fromDate(cutoff))
          .get();
      for (final oldDoc in oldSnap.docs) {
        await oldDoc.reference.delete().catchError((_) {});
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Spark-tier daily backup error: $e');
    }
  }

  /// Spark-tier storage hygiene: clears heavy Base64 payment screenshots from
  /// processed `requests` older than 90 days while keeping UTR, amount & metadata.
  static Future<int> _purgeOldPaymentScreenshots(
    DocumentReference<Map<String, dynamic>> libRef,
    DateTime now,
  ) async {
    int cleaned = 0;
    try {
      final cutoff = now.subtract(const Duration(days: 90));
      final oldReqs = await libRef
          .collection('requests')
          .where('status', whereIn: ['approved', 'rejected'])
          .where('updatedAt', isLessThan: Timestamp.fromDate(cutoff))
          .limit(25)
          .get();

      for (final doc in oldReqs.docs) {
        final d = doc.data();
        final hasHeavyBlob = (d['screenshotUrl'] is String && (d['screenshotUrl'] as String).startsWith('data:image')) ||
            (d['paymentScreenshot'] is String && (d['paymentScreenshot'] as String).startsWith('data:image')) ||
            (d['proofImageUrl'] is String && (d['proofImageUrl'] as String).startsWith('data:image'));
        if (!hasHeavyBlob) continue;

        await doc.reference.update({
          if (d['screenshotUrl'] is String && (d['screenshotUrl'] as String).startsWith('data:image'))
            'screenshotUrl': FieldValue.delete(),
          if (d['paymentScreenshot'] is String && (d['paymentScreenshot'] as String).startsWith('data:image'))
            'paymentScreenshot': FieldValue.delete(),
          if (d['proofImageUrl'] is String && (d['proofImageUrl'] as String).startsWith('data:image'))
            'proofImageUrl': FieldValue.delete(),
          'screenshotPurgedAt': FieldValue.serverTimestamp(),
        }).catchError((_) {});
        cleaned++;
      }
    } catch (_) { /* best-effort hygiene; never block sweep */ }
    return cleaned;
  }

  /// Sends a 1x/day in-app birthday wish notification to enrolled students
  /// whose birthday matches today (Spark-tier safe).
  /// Expires abandoned `desk_payment_pending` renewal requests older than 72 hours
  /// so students are not permanently blocked from switching back to UPI.
  static Future<int> expireAbandonedDeskRenewals(
    DocumentReference<Map<String, dynamic>> libRef,
    DateTime now,
  ) async {
    int expiredCount = 0;
    try {
      final cutoff = now.subtract(const Duration(hours: 72));
      final snap = await libRef
          .collection('requests')
          .where('status', isEqualTo: 'desk_payment_pending')
          .limit(50)
          .get();
      for (final doc in snap.docs) {
        final createdRaw = doc.data()['createdAt'];
        DateTime? createdAt;
        if (createdRaw is Timestamp) {
          createdAt = createdRaw.toDate();
        } else if (createdRaw is String) {
          createdAt = DateTime.tryParse(createdRaw);
        }
        if (createdAt != null && createdAt.isBefore(cutoff)) {
          await doc.reference.update({
            'status': 'expired',
            'expiredReason': 'abandoned_desk_payment_72h',
            'updatedAt': FieldValue.serverTimestamp(),
          });
          expiredCount++;
        }
      }
    } catch (e) {
      debugPrint('[MembershipAutomation] expireAbandonedDeskRenewals skipped: $e');
    }
    return expiredCount;
  }

  static Future<void> _sendBirthdayAlertsIfToday(
    DocumentReference<Map<String, dynamic>> libRef,
    Map<String, dynamic> libData,
    DateTime now,
  ) async {
    try {
      final dateKey = DateFormat('yyyy-MM-dd').format(now);
      if (libData['lastBirthdayAlertDate'] == dateKey) return;

      final libName = (libData['name'] ?? 'Study Centre').toString();
      final studentsSnap = await libRef.collection('students').get();
      int wishedCount = 0;

      for (final sDoc in studentsSnap.docs) {
        final sData = sDoc.data();
        final status = (sData['membershipStatus'] ?? '').toString().toLowerCase();
        if (status == 'archived' || status == 'blocked') continue;

        final rawDob = sData['dob'];
        DateTime? dob;
        if (rawDob is Timestamp) {
          dob = rawDob.toDate();
        } else if (rawDob is String) {
          dob = DateTime.tryParse(rawDob);
        } else if (rawDob is int) {
          dob = DateTime.fromMillisecondsSinceEpoch(rawDob);
        }
        if (dob == null) continue;
        if (dob.month == now.month && dob.day == now.day) {
          wishedCount++;
          final name = (sData['name'] ?? 'Scholar').toString();
          final uid = (sData['userId'] ?? sDoc.id).toString();
          await libRef.collection('notifications').add({
            'title': '🎂 Happy Birthday, $name!',
            'body': 'Wishing you health, focus, and success in your exams — $libName',
            'targetRole': 'student',
            'targetUserId': uid,
            'type': 'birthday_wish',
            'actionRoute': '/student',
            'read': false,
            'createdAt': FieldValue.serverTimestamp(),
          });
        }
      }

      await libRef.set({
        'lastBirthdayAlertDate': dateKey,
        'lastBirthdayAlertCount': wishedCount,
      }, SetOptions(merge: true));
    } catch (e) {
      if (kDebugMode) debugPrint('Birthday alert error: $e');
    }
  }
}
