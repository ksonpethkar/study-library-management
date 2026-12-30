import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/plan_model.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/models/student_model.dart';
import 'package:study_library/services/plan_calculator_service.dart';

/// Shared single source of truth for student receipt synthesis, payment ledger
/// deduplication, plan duration resolution, and approval soundbox gating.
class StudentLedgerHelper {
  StudentLedgerHelper._();

  static const Set<String> _unpaidOrVoidedStatuses = {
    'voided',
    'void',
    'cancelled',
    'canceled',
    'pending',
    'desk_payment_pending',
    'payment_pending',
    'rejected',
    'refunded',
    'failed',
  };

  static const Set<String> _confirmedPaidStatuses = {
    'paid',
    'active',
    'completed',
    'settled',
  };

  /// Returns true ONLY when the student has an actively paid membership with
  /// valid start and end cycle dates. Never returns true on `planId != null` alone.
  static bool isPaidAdmissionEligible(StudentModel student) {
    return student.membershipStatus == MembershipStatus.active &&
        student.planStartDate != null &&
        student.planEndDate != null;
  }

  /// Returns true ONLY for genuinely collected/confirmed payment statuses.
  static bool isConfirmedPaidStatus(String? status) {
    final normalized = (status ?? 'paid').trim().toLowerCase();
    if (_unpaidOrVoidedStatuses.contains(normalized)) return false;
    return _confirmedPaidStatuses.contains(normalized);
  }

  /// Resolves the authoritative `(validFrom, validTo)` display dates for a receipt.
  /// Preserves historical/cancelled receipts while reconciling the current active
  /// receipt (or same-day fallback receipts) with [StudentModel.planStartDate] and
  /// [StudentModel.planEndDate] so the Receipt and Smart Pass always match.
  static ({DateTime validFrom, DateTime validTo}) resolveReceiptValidity({
    required ReceiptModel receipt,
    required StudentModel student,
    bool? isLatestActiveReceipt,
  }) {
    DateTime effectiveValidFrom = receipt.validFrom;
    DateTime effectiveValidTo = receipt.validTo;

    if (receipt.status == ReceiptStatus.voided || student.planEndDate == null) {
      return (validFrom: effectiveValidFrom, validTo: effectiveValidTo);
    }

    final studentEnd = student.planEndDate!;
    final studentStart = student.planStartDate;

    final bool isSameDayFallback = effectiveValidFrom.year == effectiveValidTo.year &&
        effectiveValidFrom.month == effectiveValidTo.month &&
        effectiveValidFrom.day == effectiveValidTo.day;

    final bool overlapsCurrentCycle = isLatestActiveReceipt ??
        (studentStart == null || effectiveValidTo.isAfter(studentStart));

    if (isSameDayFallback && studentEnd.isAfter(effectiveValidTo)) {
      effectiveValidTo = studentEnd;
      if (studentStart != null && !studentStart.isAfter(effectiveValidTo)) {
        effectiveValidFrom = studentStart;
      }
    } else if (overlapsCurrentCycle) {
      final bool isDifferentEndDate = effectiveValidTo.year != studentEnd.year ||
          effectiveValidTo.month != studentEnd.month ||
          effectiveValidTo.day != studentEnd.day;
      if (isDifferentEndDate) {
        effectiveValidTo = studentEnd;
      }
      if (studentStart != null &&
          !studentStart.isAfter(effectiveValidTo) &&
          (studentStart.isBefore(effectiveValidFrom) || isSameDayFallback)) {
        effectiveValidFrom = studentStart;
      }
    } else if (studentStart != null) {
      final isMatchingCycleEnd = effectiveValidTo.year == studentEnd.year &&
          effectiveValidTo.month == studentEnd.month &&
          effectiveValidTo.day == studentEnd.day;
      if (isMatchingCycleEnd && studentStart.isBefore(effectiveValidFrom)) {
        effectiveValidFrom = studentStart;
      }
    }

    return (validFrom: effectiveValidFrom, validTo: effectiveValidTo);
  }

  /// Single source of truth analyzing a student's real historical receipts.
  /// Determines whether the current plan cycle is already settled, the highest
  /// paid validTo date, the next unpaid cycle start date, and any open due receipt.
  static ({
    ReceiptModel? latestSettledReceipt,
    DateTime? latestSettledValidTo,
    DateTime? nextUnpaidStartDate,
    bool currentCycleAlreadyPaid,
    double totalOpenReceiptDues,
    ReceiptModel? oldestOpenDueReceipt,
  }) analyzeReceiptCoverage({
    required List<ReceiptModel> receipts,
    required StudentModel student,
  }) {
    final activeReceipts = receipts
        .where((r) => r.deletedAt == null && r.status != ReceiptStatus.voided)
        .toList();

    ReceiptModel? latestSettled;
    DateTime? latestSettledValidTo;
    double totalOpenDues = 0.0;
    ReceiptModel? oldestOpenDue;

    final studentStart = student.planStartDate != null
        ? DateTime(student.planStartDate!.year, student.planStartDate!.month, student.planStartDate!.day)
        : null;
    final studentEnd = student.planEndDate != null
        ? DateTime(student.planEndDate!.year, student.planEndDate!.month, student.planEndDate!.day)
        : null;
    bool currentCycleAlreadyPaid = false;

    for (final r in activeReceipts) {
      final rFrom = DateTime(r.validFrom.year, r.validFrom.month, r.validFrom.day);
      final rTo = DateTime(r.validTo.year, r.validTo.month, r.validTo.day);
      final remDue = r.remainingDue ?? 0.0;

      if (remDue > 0) {
        totalOpenDues += remDue;
        if (oldestOpenDue == null || rFrom.isBefore(DateTime(oldestOpenDue.validFrom.year, oldestOpenDue.validFrom.month, oldestOpenDue.validFrom.day))) {
          oldestOpenDue = r;
        }
      } else {
        if (latestSettledValidTo == null || rTo.isAfter(latestSettledValidTo)) {
          latestSettledValidTo = rTo;
          latestSettled = r;
        }
        if (studentStart != null && studentEnd != null) {
          final coversCurrentCycle =
              !rFrom.isAfter(studentStart.add(const Duration(days: 1))) &&
              !rTo.isBefore(studentEnd.subtract(const Duration(days: 1)));
          if (coversCurrentCycle) {
            currentCycleAlreadyPaid = true;
          }
        }
      }
    }

    DateTime? anchorEnd = latestSettledValidTo;
    if (studentEnd != null && (anchorEnd == null || studentEnd.isAfter(anchorEnd))) {
      anchorEnd = studentEnd;
    }
    final nextUnpaidStart = anchorEnd?.add(const Duration(days: 1));

    return (
      latestSettledReceipt: latestSettled,
      latestSettledValidTo: latestSettledValidTo,
      nextUnpaidStartDate: nextUnpaidStart,
      currentCycleAlreadyPaid: currentCycleAlreadyPaid,
      totalOpenReceiptDues: totalOpenDues,
      oldestOpenDueReceipt: oldestOpenDue,
    );
  }

  /// Returns true only when Soundbox audio announcement should fire on request approval.
  /// Pure approval of registration, seat_change, profile_update, freeze, or ₹0 collected
  /// renewals must NEVER trigger payment announcements.
  static bool shouldAnnounceApprovalPayment({
    required bool isRenewal,
    required bool isDuePayment,
    required double collectedAmount,
  }) {
    if (collectedAmount <= 0) return false;
    return isRenewal || isDuePayment;
  }

  /// Resolves a plan end date without ever hardcoding an arbitrary 90-day quarterly jump.
  static DateTime resolvePlanEndDate({
    required DateTime startDate,
    PlanModel? plan,
  }) => resolveFallbackPlanEndDate(startDate: startDate, plan: plan);

  /// Resolves a plan end date without ever hardcoding an arbitrary 90-day quarterly jump.
  static DateTime resolveFallbackPlanEndDate({
    required DateTime startDate,
    PlanModel? plan,
  }) {
    if (plan != null) {
      return PlanCalculatorService.calculateSmartPlan(
        plan: plan,
        fromDate: startDate,
      ).endDate;
    }
    return startDate.add(const Duration(days: 30));
  }

  /// Synthesizes a fallback enrollment receipt ONLY if the student has a genuine
  /// active paid membership (`isPaidAdmissionEligible(student)`).
  static ReceiptModel? buildSyntheticEnrollmentReceipt({
    required String libraryId,
    required StudentModel student,
    required List<PlanModel> plans,
    String? effectiveUid,
  }) {
    if (!isPaidAdmissionEligible(student)) {
      return null;
    }

    final matchedPlan = plans.where((p) => p.id == student.planId).firstOrNull;
    final planName = matchedPlan?.name ?? student.customPlanName ?? 'Study Pass';
    final planPrice = matchedPlan?.price ?? student.customPlanFee ?? 0.0;
    final startDate = student.planStartDate!;
    final endDate = student.planEndDate!;

    final uniqueSuffix = student.membershipNumber?.isNotEmpty == true
        ? student.membershipNumber!
        : (student.id.length >= 6
            ? student.id.substring(0, 6).toUpperCase()
            : student.id.toUpperCase());

    return ReceiptModel(
      id: 'active_enrollment_${student.id}',
      libraryId: libraryId,
      receiptNumber: 'PASS-${startDate.year}-$uniqueSuffix',
      studentId: student.id,
      studentUserId: (effectiveUid != null && effectiveUid.isNotEmpty)
          ? effectiveUid
          : student.userId,
      planId: student.planId ?? 'membership_enrollment',
      amount: planPrice,
      totalFee: planPrice,
      paidAmount: planPrice,
      remainingDue: 0.0,
      paymentMethod: 'Desk / Confirmed',
      validFrom: startDate,
      validTo: endDate,
      status: ReceiptStatus.active,
      customFields: {
        'planName': planName,
        if (student.seatId != null && student.seatId!.isNotEmpty)
          'seatLabel': SeatHelper.formatSeatLabel(seatId: student.seatId),
        'admissionType': 'Official Enrollment Receipt',
      },
      createdAt: startDate,
      updatedAt: startDate,
    );
  }

  /// Builds a unified, deduplicated transaction list for Membership & Payment History screens.
  /// Never fabricates paid receipts/transactions when no payment was recorded for unpaid students.
  static List<Map<String, dynamic>> buildTransactionsLedger({
    required String libraryId,
    required StudentModel student,
    required List<Map<String, dynamic>> receiptDocs,
    required List<Map<String, dynamic>> paymentDocs,
    required List<PlanModel> plans,
    String? effectiveUid,
  }) {
    final List<Map<String, dynamic>> transactions = [];
    final Set<String> seenReceiptIds = {};
    final Set<String> seenPaymentIds = {};
    final Set<String> seenReceiptNumbers = {};
    final Set<String> seenRequestIds = {};

    final activePaymentIds = paymentDocs
        .where((d) {
          final st = (d['status'] ?? 'paid').toString().toLowerCase();
          return d['deletedAt'] == null &&
              st != 'voided' &&
              st != 'cancelled' &&
              st != 'refunded';
        })
        .map((d) => (d['id'] ?? '').toString())
        .where((id) => id.isNotEmpty)
        .toSet();

    // 1. Official Receipts
    for (final data in receiptDocs) {
      if (data['deletedAt'] != null) continue;
      final rId = (data['id'] ?? '').toString();
      if (rId.isEmpty) continue;

      final pId = data['paymentId'] as String?;
      final isRefundFlag = (data['customFields'] as Map?)?['isRefund'] == true;
      if (!isRefundFlag &&
          paymentDocs.isNotEmpty &&
          pId != null &&
          pId.isNotEmpty &&
          !activePaymentIds.contains(pId)) {
        continue;
      }
      seenReceiptIds.add(rId);

      if (pId != null && pId.isNotEmpty) seenPaymentIds.add(pId);
      final rNum = data['receiptNumber'] as String?;
      if (rNum != null && rNum.isNotEmpty) seenReceiptNumbers.add(rNum);
      final reqId = (data['customFields'] as Map?)?['requestId'] as String?;
      if (reqId != null && reqId.isNotEmpty) seenRequestIds.add(reqId);

      final date = _parseDate(data['createdAt'] ?? data['validFrom']);
      final amount = (data['paidAmount'] as num?)?.toDouble() ??
          (data['amount'] as num?)?.toDouble() ??
          0.0;
      final planId = data['planId']?.toString();
      final matchedPlan = plans.where((p) => p.id == planId).firstOrNull;
      ReceiptModel? rModel;
      try {
        rModel = ReceiptModel.fromJson({...data, 'id': rId});
      } catch (_) {}

      transactions.add({
        'id': rId,
        'receiptId': rId,
        'title': data['receiptNumber'] ?? 'Official Receipt',
        'amount': amount,
        'date': date,
        'method': data['paymentMethod'] ?? data['method'] ?? 'Paid',
        'planName': data['planName'] ??
            (data['customFields'] as Map?)?['planName'] ??
            matchedPlan?.name ??
            '',
        'status': (data['status'] ?? 'paid').toString(),
        'isRefund': isRefundFlag,
        'isOfficialReceipt': true,
        'receiptModel': ?rModel,
        'planModel': ?matchedPlan,
      });
    }

    // 2. Payments (deduplicated against receipts)
    for (final data in paymentDocs) {
      if (data['deletedAt'] != null) continue;
      final pId = (data['id'] ?? '').toString();
      if (pId.isEmpty || seenPaymentIds.contains(pId)) continue;

      final rId = data['receiptId'] as String?;
      if (rId != null &&
          (seenReceiptIds.contains(rId) || seenReceiptNumbers.contains(rId))) {
        continue;
      }
      final rNum = data['receiptNumber'] as String?;
      if (rNum != null && seenReceiptNumbers.contains(rNum)) continue;
      final reqId = data['requestId'] as String?;
      if (reqId != null && seenRequestIds.contains(reqId)) continue;

      final date = _parseDate(data['date'] ?? data['paymentDate'] ?? data['createdAt']);
      final pAmount = (data['paidAmount'] is num ? (data['paidAmount'] as num).toDouble() : null) ??
          (data['amount'] is num ? (data['amount'] as num).toDouble() : null) ??
          0.0;

      // Fuzzy duplicate check: same amount within 15 minutes of an already included receipt
      final isFuzzyDup = transactions.any((t) =>
          (((t['amount'] is num ? (t['amount'] as num).toDouble() : 0.0)) - pAmount).abs() < 0.01 &&
          ((t['date'] as DateTime).difference(date).abs().inMinutes < 15));
      if (isFuzzyDup) continue;

      final shortId = pId.length >= 6 ? pId.substring(0, 6).toUpperCase() : pId.toUpperCase();
      transactions.add({
        'id': pId,
        'receiptId': rId,
        'title': data['referenceNumber']?.toString().isNotEmpty == true
            ? 'Ref: ${data['referenceNumber']}'
            : (rNum?.isNotEmpty == true ? rNum : 'Payment #$shortId'),
        'amount': pAmount,
        'date': date,
        'method': data['paymentMethod'] ?? data['method'] ?? 'Cash',
        'planName': data['planName'] ?? '',
        'status': (data['status'] ?? 'paid').toString(),
        'isOfficialReceipt': rId != null,
      });
    }

    // 3. Fallback ONLY for genuine active paid admissions (never unpaid pending students!)
    if (transactions.isEmpty) {
      final syntheticReceipt = buildSyntheticEnrollmentReceipt(
        libraryId: libraryId,
        student: student,
        plans: plans,
        effectiveUid: effectiveUid,
      );
      if (syntheticReceipt != null) {
        final matchedPlan =
            plans.where((p) => p.id == student.planId).firstOrNull;
        final planName =
            syntheticReceipt.customFields['planName']?.toString() ??
                matchedPlan?.name ??
                'Study Pass';
        transactions.add({
          'id': syntheticReceipt.id,
          'receiptId': syntheticReceipt.id,
          'title': '$planName Enrollment',
          'amount': syntheticReceipt.amount,
          'date': syntheticReceipt.validFrom,
          'method': syntheticReceipt.paymentMethod,
          'planName': planName,
          'status': 'active',
          'isOfficialReceipt': true,
          'receiptModel': syntheticReceipt,
          'planModel': ?matchedPlan,
        });
      }
    }

    transactions.sort(
      (a, b) => (b['date'] as DateTime).compareTo(a['date'] as DateTime),
    );
    return transactions;
  }

  /// Computes total confirmed fee payments, excluding voided, cancelled, pending, and refunded rows.
  static double computeTotalPaid(List<Map<String, dynamic>> transactions) {
    double total = 0.0;
    for (final t in transactions) {
      if (t['isRefund'] == true) continue;
      if (isConfirmedPaidStatus(t['status']?.toString())) {
        total += (t['amount'] as num?)?.toDouble() ?? 0.0;
      }
    }
    return total;
  }

  static DateTime _parseDate(dynamic raw) {
    if (raw is Timestamp) return raw.toDate();
    if (raw is DateTime) return raw;
    if (raw is String) return DateTime.tryParse(raw) ?? DateTime.now();
    if (raw is int) return DateTime.fromMillisecondsSinceEpoch(raw);
    return DateTime.now();
  }
}
