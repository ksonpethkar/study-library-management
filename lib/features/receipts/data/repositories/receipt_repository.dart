import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/models/receipt_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';
import 'package:study_library/services/remote_config_service.dart';

class ReceiptRepository {
  final FirebaseFirestore _firestore;

  ReceiptRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _receiptsRef(String libraryId) {
    final effectiveLibId = libraryId.isNotEmpty ? libraryId : RemoteConfigService.defaultLibraryId;
    return _firestore.collection('libraries').doc(effectiveLibId).collection('receipts');
  }

  /// Indian Financial Year label (Apr 1 - Mar 31), e.g., `26-27` for Dec 2026.
  static String resolveFinancialYearLabel(DateTime date) {
    final startYear = date.month >= 4 ? date.year : date.year - 1;
    final endYear = (startYear + 1) % 100;
    return '${(startYear % 100).toString().padLeft(2, '0')}-${endYear.toString().padLeft(2, '0')}';
  }

  static String formatReceiptNumber({
    required String prefix,
    required int count,
    int? year,
    String? yearLabel,
  }) {
    final cleanPrefix = prefix.trim().isEmpty ? 'REC' : prefix.trim().replaceAll(RegExp(r'[-/]+$'), '');
    final yPart = (yearLabel != null && yearLabel.isNotEmpty)
        ? yearLabel
        : (year ?? DateTime.now().year).toString();
    final seq = count.toString().padLeft(4, '0');
    final candidate = '$cleanPrefix-$yPart-$seq';
    // Enforce GST 16-char max length when possible by trimming prefix
    if (candidate.length <= 16) return candidate;
    final maxPrefixLen = (16 - yPart.length - seq.length - 2).clamp(1, cleanPrefix.length);
    return '${cleanPrefix.substring(0, maxPrefixLen)}-$yPart-$seq';
  }

  Future<({String prefix, bool useFinancialYear})> _resolveReceiptSeriesConfig(
    String effectiveLibId,
  ) async {
    String prefix = 'REC';
    bool useFinancialYear = false;
    try {
      final templateDoc = await _firestore
          .collection('libraries')
          .doc(effectiveLibId)
          .collection('settings')
          .doc('receipt_template')
          .get();
      if (templateDoc.exists) {
        final data = templateDoc.data() ?? {};
        final customPrefix = data['prefix'] as String?;
        if (customPrefix != null && customPrefix.trim().isNotEmpty) {
          prefix = customPrefix.trim().replaceAll(RegExp(r'[-/]+$'), '');
        }
        useFinancialYear = data['resetOnFinancialYear'] == true;
      }
      if (prefix == 'REC') {
        final libDoc = await _firestore.collection('libraries').doc(effectiveLibId).get();
        final libPrefix = libDoc.data()?['membershipPrefix'] as String?;
        if (libPrefix != null && libPrefix.trim().isNotEmpty && (!templateDoc.exists || (templateDoc.data()?['prefix'] as String?)?.trim().isEmpty != false)) {
          prefix = libPrefix.trim().replaceAll(RegExp(r'[-/]+$'), '');
        }
      }
    } catch (_) { /* intentionally silent */ }
    return (prefix: prefix, useFinancialYear: useFinancialYear);
  }

  Future<String> getNextReceiptNumber(String libraryId) async {
    final effectiveLibId = libraryId.isNotEmpty ? libraryId : RemoteConfigService.defaultLibraryId;
    final counterRef = _firestore
        .collection('libraries')
        .doc(effectiveLibId)
        .collection('metadata')
        .doc('receiptCounter');

    final config = await _resolveReceiptSeriesConfig(effectiveLibId);
    final now = DateTime.now();
    final fyKey = config.useFinancialYear ? resolveFinancialYearLabel(now) : now.year.toString();

    for (int attempt = 0; attempt < 2; attempt++) {
      try {
        return await _firestore.runTransaction((transaction) async {
          final doc = await transaction.get(counterRef);
          int nextCount = 1;
          if (doc.exists) {
            final data = doc.data() ?? {};
            final fyCounters = data['fyCounters'] as Map<String, dynamic>?;
            if (fyCounters != null && fyCounters[fyKey] is num) {
              nextCount = (fyCounters[fyKey] as num).toInt() + 1;
            } else if (!config.useFinancialYear) {
              nextCount = (data['count'] as num? ?? 0).toInt() + 1;
            }
          }
          transaction.set(
            counterRef,
            {
              'count': nextCount,
              'fyCounters': {fyKey: nextCount},
              'lastUpdated': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          );
          return formatReceiptNumber(
            prefix: config.prefix,
            count: nextCount,
            yearLabel: fyKey,
          );
        });
      } catch (_) {
        if (attempt == 0) {
          await Future.delayed(const Duration(milliseconds: 120));
        }
      }
    }

    // Never fabricate fake sequential REC-YYYY-12350 numbers when offline/failed;
    // mark clearly as DRAFT so it cannot masquerade as an official tax/fee receipt.
    final shortCode = (DateTime.now().millisecondsSinceEpoch % 100000).toString().padLeft(5, '0');
    return 'DRAFT-$shortCode';
  }

  /// Single source of truth for inclusive GST computation across all fee paths.
  static ({
    bool isGstInvoice,
    String gstin,
    String sacCode,
    double gstRate,
    double? taxableAmount,
    double? cgstAmount,
    double? sgstAmount,
  }) calculateGstBreakdown({
    required double amount,
    required bool isGstBilling,
    double gstRate = 18.0,
    String sacCode = '999293',
    String gstin = '',
  }) {
    double? taxableAmount;
    double? cgstAmount;
    double? sgstAmount;
    if (isGstBilling && amount > 0) {
      taxableAmount = (amount / (1 + (gstRate / 100))).roundToDouble();
      final totalTax = amount - taxableAmount;
      cgstAmount = (totalTax / 2).roundToDouble();
      sgstAmount = totalTax - cgstAmount;
    }
    return (
      isGstInvoice: isGstBilling,
      gstin: gstin.trim(),
      sacCode: isGstBilling ? sacCode : '',
      gstRate: isGstBilling ? gstRate : 0.0,
      taxableAmount: taxableAmount,
      cgstAmount: cgstAmount,
      sgstAmount: sgstAmount,
    );
  }

  static String resolveMonthKey(dynamic rawDate) {
    DateTime? parsed;
    if (rawDate is DateTime) {
      parsed = rawDate;
    } else if (rawDate is Timestamp) {
      parsed = rawDate.toDate();
    } else if (rawDate is String) {
      parsed = DateTime.tryParse(rawDate);
    } else if (rawDate is int) {
      parsed = DateTime.fromMillisecondsSinceEpoch(rawDate);
    }
    return (parsed ?? DateTime.now()).toIso8601String().substring(0, 7);
  }

  static void addRevenueAggregateToBatch(
    WriteBatch batch,
    FirebaseFirestore firestore,
    String libraryId, {
    required double amountDelta,
    int paymentsDelta = 0,
    int refundsDelta = 0,
    dynamic referenceDate,
  }) {
    if (libraryId.isEmpty) return;
    if (amountDelta == 0 && paymentsDelta == 0 && refundsDelta == 0) return;
    final month = resolveMonthKey(referenceDate);
    final revRef = firestore
        .collection('libraries')
        .doc(libraryId)
        .collection('settings')
        .doc('revenue_aggregate');
    batch.set(
      revRef,
      {
        if (amountDelta != 0) 'totalRevenue': FieldValue.increment(amountDelta),
        if (paymentsDelta != 0) 'totalPayments': FieldValue.increment(paymentsDelta),
        if (refundsDelta != 0) 'totalRefunds': FieldValue.increment(refundsDelta),
        if (amountDelta != 0) 'monthlyRevenue': {month: FieldValue.increment(amountDelta)},
        'lastUpdated': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  static Future<void> applyRevenueAggregateDelta(
    FirebaseFirestore firestore,
    String libraryId, {
    required double amountDelta,
    int paymentsDelta = 0,
    int refundsDelta = 0,
    dynamic referenceDate,
  }) async {
    if (libraryId.isEmpty) return;
    if (amountDelta == 0 && paymentsDelta == 0 && refundsDelta == 0) return;
    final month = resolveMonthKey(referenceDate);
    await firestore
        .collection('libraries')
        .doc(libraryId)
        .collection('settings')
        .doc('revenue_aggregate')
        .set({
      if (amountDelta != 0) 'totalRevenue': FieldValue.increment(amountDelta),
      if (paymentsDelta != 0) 'totalPayments': FieldValue.increment(paymentsDelta),
      if (refundsDelta != 0) 'totalRefunds': FieldValue.increment(refundsDelta),
      if (amountDelta != 0) 'monthlyRevenue': {month: FieldValue.increment(amountDelta)},
      'lastUpdated': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<String> generateReceipt(
    String libraryId,
    ReceiptModel receipt, {
    bool recordMatchingPayment = true,
    bool updateRevenueAggregate = true,
    Map<String, dynamic>? extraPaymentFields,
  }) async {
    final effectiveLibId = libraryId.isNotEmpty ? libraryId : RemoteConfigService.defaultLibraryId;
    final doc = _receiptsRef(effectiveLibId).doc();
    final providedNum = receipt.receiptNumber.trim();
    final needsAtomicSeq = providedNum.isEmpty || providedNum.startsWith('DRAFT-');

    final config = needsAtomicSeq
        ? await _resolveReceiptSeriesConfig(effectiveLibId)
        : (prefix: 'REC', useFinancialYear: false);
    final now = receipt.createdAt ?? DateTime.now();
    final fyKey = config.useFinancialYear ? resolveFinancialYearLabel(now) : now.year.toString();
    final counterRef = _firestore
        .collection('libraries')
        .doc(effectiveLibId)
        .collection('metadata')
        .doc('receiptCounter');
    final revRef = _firestore
        .collection('libraries')
        .doc(effectiveLibId)
        .collection('settings')
        .doc('revenue_aggregate');
    final paymentDoc = recordMatchingPayment
        ? _firestore.collection('libraries').doc(effectiveLibId).collection('payments').doc()
        : null;

    await _firestore.runTransaction((transaction) async {
      String rNum = providedNum;
      // Firestore requires all transaction reads before any writes.
      final cDoc = needsAtomicSeq ? await transaction.get(counterRef) : null;
      final amt = receipt.amount;
      final revDoc = (updateRevenueAggregate && amt > 0) ? await transaction.get(revRef) : null;

      if (needsAtomicSeq && cDoc != null) {
        int nextCount = 1;
        if (cDoc.exists) {
          final data = cDoc.data() ?? {};
          final fyCounters = data['fyCounters'] as Map<String, dynamic>?;
          if (fyCounters != null && fyCounters[fyKey] is num) {
            nextCount = (fyCounters[fyKey] as num).toInt() + 1;
          } else if (!config.useFinancialYear) {
            nextCount = (data['count'] as num? ?? 0).toInt() + 1;
          }
        }
        transaction.set(
          counterRef,
          {
            'count': nextCount,
            'fyCounters': {fyKey: nextCount},
            'lastUpdated': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
        rNum = formatReceiptNumber(
          prefix: config.prefix,
          count: nextCount,
          yearLabel: fyKey,
        );
      }

      final newReceipt = receipt.copyWith(
        id: doc.id,
        libraryId: effectiveLibId,
        receiptNumber: rNum,
        createdAt: receipt.createdAt ?? now,
        updatedAt: DateTime.now(),
      );

      transaction.set(doc, newReceipt.toJson());

      if (updateRevenueAggregate && amt > 0 && revDoc != null) {
        final month = resolveMonthKey(newReceipt.createdAt);
        final revData = revDoc.exists ? (revDoc.data() ?? {}) : const <String, dynamic>{};
        final prevTotal = (revData['totalRevenue'] as num?)?.toDouble() ?? 0.0;
        final prevPayments = (revData['totalPayments'] as num?)?.toInt() ?? 0;
        final rawMonthly = revData['monthlyRevenue'];
        final prevMonthVal = (rawMonthly is Map && rawMonthly[month] is num)
            ? (rawMonthly[month] as num).toDouble()
            : 0.0;
        // Write plain numbers instead of nested FieldValue.increment inside a sub-map
        // (avoids Firestore Web serialization/field-path errors inside transactions).
        transaction.set(
          revRef,
          {
            'totalRevenue': prevTotal + amt,
            'totalPayments': prevPayments + 1,
            'monthlyRevenue': {month: prevMonthVal + amt},
            'lastUpdated': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
      }

      if (paymentDoc != null) {
        transaction.set(paymentDoc, {
          'id': paymentDoc.id,
          'studentId': newReceipt.studentId,
          if (newReceipt.studentUserId != null && newReceipt.studentUserId!.isNotEmpty)
            'studentUserId': newReceipt.studentUserId,
          'amount': newReceipt.amount,
          'totalPlanFee': newReceipt.totalFee ?? newReceipt.amount,
          'remainingDue': newReceipt.remainingDue ?? 0.0,
          'installmentNumber': newReceipt.installmentNumber,
          'method': newReceipt.paymentMethod.isNotEmpty ? newReceipt.paymentMethod : 'Cash',
          'paymentMethod': newReceipt.paymentMethod.isNotEmpty ? newReceipt.paymentMethod : 'Cash',
          'date': newReceipt.createdAt != null ? Timestamp.fromDate(newReceipt.createdAt!) : FieldValue.serverTimestamp(),
          'receiptId': doc.id,
          'receiptNumber': newReceipt.receiptNumber,
          'status': 'paid',
          if (updateRevenueAggregate && amt > 0) 'aggregateSyncedByClient': true,
          ...?extraPaymentFields,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
    });

    return doc.id;
  }

  /// Repairs legacy receipts missing `studentName` snapshots and syncs `receiptCounter`
  /// to at least the highest 4-digit sequential receipt number so future numbers never collide.
  Future<({int fixedNames, int syncedCounter})> repairLegacyReceiptsAndSyncCounter(String libraryId) async {
    final effectiveLibId = libraryId.isNotEmpty ? libraryId : RemoteConfigService.defaultLibraryId;
    final libRef = _firestore.collection('libraries').doc(effectiveLibId);
    final receiptsSnap = await libRef.collection('receipts').get();
    final studentsSnap = await libRef.collection('students').get();

    final studentNamesById = <String, String>{};
    for (final sDoc in studentsSnap.docs) {
      final sData = sDoc.data();
      final name = (sData['name'] as String? ?? '').trim();
      if (name.isNotEmpty) {
        studentNamesById[sDoc.id] = name;
        final uid = (sData['userId'] as String? ?? '').trim();
        if (uid.isNotEmpty) studentNamesById[uid] = name;
      }
    }

    int fixedNames = 0;
    int maxSeq = 0;
    final seqRegex = RegExp(r'-(\d{4})$');
    var batch = _firestore.batch();
    int batchOps = 0;

    for (final rDoc in receiptsSnap.docs) {
      final data = rDoc.data();
      final rNum = (data['receiptNumber'] as String? ?? '').trim();
      final match = seqRegex.firstMatch(rNum);
      if (match != null) {
        final parsed = int.tryParse(match.group(1)!) ?? 0;
        if (parsed > maxSeq) maxSeq = parsed;
      }

      final custom = Map<String, dynamic>.from(data['customFields'] as Map? ?? {});
      final existingName = (custom['studentName'] ?? data['studentName'] ?? '').toString().trim();
      if (existingName.isEmpty || existingName.toLowerCase() == 'student') {
        final sid = (data['studentId'] as String? ?? '').trim();
        final suid = (data['studentUserId'] as String? ?? '').trim();
        final resolvedName = studentNamesById[sid] ?? studentNamesById[suid];
        if (resolvedName != null && resolvedName.isNotEmpty) {
          custom['studentName'] = resolvedName;
          batch.update(rDoc.reference, {
            'studentName': resolvedName,
            'customFields': custom,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          batchOps++;
          fixedNames++;
          if (batchOps >= 400) {
            await batch.commit();
            batch = _firestore.batch();
            batchOps = 0;
          }
        }
      }
    }

    if (batchOps > 0) {
      await batch.commit();
    }

    int syncedCounter = 0;
    if (maxSeq > 0) {
      final counterRef = libRef.collection('metadata').doc('receiptCounter');
      final fyKey = DateTime.now().year.toString();
      await _firestore.runTransaction((tx) async {
        final cDoc = await tx.get(counterRef);
        final curr = (cDoc.data()?['count'] as num?)?.toInt() ?? 0;
        if (curr < maxSeq) {
          syncedCounter = maxSeq;
          tx.set(
            counterRef,
            {
              'count': maxSeq,
              'fyCounters': {fyKey: maxSeq},
              'lastUpdated': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          );
        } else {
          syncedCounter = curr;
        }
      });
    }

    return (fixedNames: fixedNames, syncedCounter: syncedCounter);
  }

  Stream<List<ReceiptModel>> getReceipts(String libraryId) {
    return _receiptsRef(libraryId)
        .snapshots()
        .map((snap) {
          final receipts = snap.docs
              .map((doc) => ReceiptModel.fromJson(doc.data()))
              .where((r) => r.deletedAt == null)
              .toList();
          receipts.sort((a, b) => (b.createdAt ?? DateTime(2000)).compareTo(a.createdAt ?? DateTime(2000)));
          return receipts;
        });
  }

  Stream<List<ReceiptModel>> getReceiptsByStudent(String libraryId, String studentId) {
    return _receiptsRef(libraryId)
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snap) {
          final receipts = snap.docs
              .map((doc) => ReceiptModel.fromJson(doc.data()))
              .where((r) => r.deletedAt == null)
              .toList();
          receipts.sort((a, b) => (b.createdAt ?? DateTime(2000)).compareTo(a.createdAt ?? DateTime(2000)));
          return receipts;
        });
  }

  Future<void> voidReceipt(String libraryId, String receiptId, {String? reason}) async {
    final doc = await _receiptsRef(libraryId).doc(receiptId).get();
    if (!doc.exists) return;
    final data = doc.data()!;
    if ((data['status'] ?? '') == ReceiptStatus.voided.name) return;

    await _receiptsRef(libraryId).doc(receiptId).update({
      'status': ReceiptStatus.voided.name,
      'voidReason': reason,
      'updatedAt': DateTime.now().toIso8601String(),
    });

    // Also sync linked payment and decrement revenue aggregate cleanly
    final amt = (data['amount'] as num?)?.toDouble() ?? 0.0;
    if (amt > 0) {
      applyRevenueAggregateDelta(
        _firestore,
        libraryId,
        amountDelta: -amt,
        paymentsDelta: -1,
        referenceDate: data['createdAt'],
      ).ignore();
    }

    // Void any payment linked to this receipt and tag aggregateSyncedStatus so Cloud Triggers don't double-decrement
    try {
      final pSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments')
          .where('receiptId', isEqualTo: receiptId).get();
      for (final pDoc in pSnap.docs) {
        await pDoc.reference.update({
          'status': 'voided',
          'aggregateSyncedStatus': 'voided',
          'cancellationReason': reason ?? 'Receipt voided',
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (_) { /* intentionally silent */ }

    // Invariant Cascade: Check if student has any other active receipts.
    // If not, revert student to inactive and clear plan dates to prevent phantom active access.
    final studentId = data['studentId'] as String?;
    if (studentId != null && studentId.isNotEmpty) {
      try {
        final remainingActiveSnap = await _receiptsRef(libraryId)
            .where('studentId', isEqualTo: studentId)
            .where('status', isEqualTo: ReceiptStatus.active.name)
            .get();
        final otherActiveReceipts = remainingActiveSnap.docs
            .where((d) => d.id != receiptId)
            .toList();

        if (otherActiveReceipts.isEmpty) {
          await _firestore
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId)
              .update({
            'membershipStatus': 'inactive',
            'planStartDate': null,
            'planEndDate': null,
            'updatedAt': DateTime.now().toIso8601String(),
          });
        }
      } catch (_) { /* intentionally silent */ }
    }

    final recNum = (data['receiptNumber'] ?? receiptId).toString();
    if (studentId != null && studentId.isNotEmpty) {
      await WalletLedgerService.syncSourceDeletedState(
        libraryId: libraryId,
        studentId: studentId,
        sourceId: recNum,
        isDeleted: true,
        firestore: _firestore,
      );
      await WalletLedgerService.syncSourceDeletedState(
        libraryId: libraryId,
        studentId: studentId,
        sourceId: receiptId,
        isDeleted: true,
        firestore: _firestore,
      );
    }
    final studentName = (data['customFields'] is Map ? data['customFields']['studentName'] : null)?.toString();
    AuditLogger().log(
      action: AuditAction.voided,
      entityType: AuditEntity.receipt,
      libraryId: libraryId,
      entityId: receiptId,
      entityName: recNum,
      reason: reason,
      summary:
          'Voided receipt #$recNum${studentName != null && studentName.isNotEmpty ? " for $studentName" : ""} (₹${amt.toStringAsFixed(0)})',
      details: {
        'receiptNumber': recNum,
        if (studentName != null && studentName.isNotEmpty) 'studentName': studentName,
        if (studentId != null && studentId.isNotEmpty) 'studentId': studentId,
        'amount': amt,
      },
    ).ignore();
  }

  /// Deletes a receipt by moving it to the recycle_bin collection (restorable for 30 days).
  Future<void> deleteReceipt(String libraryId, String receiptId) async {
    final receiptRef = _receiptsRef(libraryId).doc(receiptId);
    final doc = await receiptRef.get();
    if (!doc.exists) return;

    final data = doc.data()!;
    final now = DateTime.now();
    final currentUser = FirebaseAuth.instance.currentUser;

    // Fetch linked payments BEFORE batch commit so recycle bin retains them for symmetrical restore
    final linkedPaymentSnaps = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    try {
      final pSnap = await _firestore.collection('libraries').doc(libraryId).collection('payments')
          .where('receiptId', isEqualTo: receiptId).get();
      linkedPaymentSnaps.addAll(pSnap.docs);
    } catch (e) {
      debugPrint('[ReceiptRepo] ignored error: $e');
    }

    final batch = _firestore.batch();

    // 1. Write a copy to both library-scoped and global recycle_bin collections
    final recycleBinData = {
      ...data,
      'id': receiptId,
      'name': 'Receipt #${data['receiptNumber'] ?? receiptId}',
      'type': 'receipt',
      'libraryId': libraryId,
      'deletedAt': now.toIso8601String(),
      'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'admin',
      'displayName': 'Receipt #${data['receiptNumber'] ?? receiptId}',
      'expiresAt': now.add(const Duration(days: 30)).toIso8601String(),
      if (linkedPaymentSnaps.isNotEmpty)
        'linkedPayments': linkedPaymentSnaps
            .map((p) => {'id': p.id, ...p.data()})
            .toList(),
    };

    final libBinRef = _firestore
        .collection('libraries')
        .doc(libraryId)
        .collection('recycle_bin')
        .doc(receiptId);
    batch.set(libBinRef, recycleBinData);

    // 2. Hard-delete from receipts collection
    batch.delete(receiptRef);

    // 3. Decrement revenue aggregate (unless already voided)
    final amt = (data['amount'] as num?)?.toDouble() ?? 0.0;
    final receiptStatusStr = (data['status'] ?? 'active').toString().toLowerCase();
    if (amt > 0 && receiptStatusStr != ReceiptStatus.voided.name) {
      addRevenueAggregateToBatch(
        batch,
        _firestore,
        libraryId,
        amountDelta: -amt,
        paymentsDelta: -1,
        referenceDate: data['createdAt'],
      );
    }

    // 4. Delete linked payment records atomically
    for (final pDoc in linkedPaymentSnaps) {
      batch.delete(pDoc.reference);
    }

    await batch.commit();

    try {
      final globalBinRef = _firestore.collection('recycle_bin').doc(receiptId);
      await globalBinRef.set(recycleBinData);
    } catch (e) {
      debugPrint('[ReceiptRepo] ignored error: $e');
    }

    // 5. Invariant Cascade: If deleted receipt was active, verify remaining active receipts
    final studentId = data['studentId'] as String?;
    final statusStr = data['status'] as String?;
    if (studentId != null && studentId.isNotEmpty && statusStr == ReceiptStatus.active.name) {
      try {
        final remainingActiveSnap = await _receiptsRef(libraryId)
            .where('studentId', isEqualTo: studentId)
            .where('status', isEqualTo: ReceiptStatus.active.name)
            .get();
        final otherActiveReceipts = remainingActiveSnap.docs
            .where((d) => d.id != receiptId)
            .toList();

        if (otherActiveReceipts.isEmpty) {
          await _firestore
              .collection('libraries')
              .doc(libraryId)
              .collection('students')
              .doc(studentId)
              .update({
            'membershipStatus': 'inactive',
            'planStartDate': null,
            'planEndDate': null,
            'updatedAt': now.toIso8601String(),
          });
        } else {
          // Reconcile student plan dates to the highest remaining active receipt
          // and remember the deleted cycle bounds so Clear Due / Renew never
          // point back to an already-settled month.
          DateTime? maxFrom;
          DateTime? maxTo;
          for (final d in otherActiveReceipts) {
            final rData = d.data();
            if (rData['deletedAt'] != null) continue;
            final rToRaw = rData['validTo'];
            final rFromRaw = rData['validFrom'];
            DateTime? rTo = rToRaw is Timestamp
                ? rToRaw.toDate()
                : (rToRaw is String ? DateTime.tryParse(rToRaw) : null);
            DateTime? rFrom = rFromRaw is Timestamp
                ? rFromRaw.toDate()
                : (rFromRaw is String ? DateTime.tryParse(rFromRaw) : null);
            if (rTo != null && (maxTo == null || rTo.isAfter(maxTo))) {
              maxTo = rTo;
              maxFrom = rFrom;
            }
          }
          final delFromRaw = data['validFrom'];
          final delToRaw = data['validTo'];
          DateTime? delFrom = delFromRaw is Timestamp
              ? delFromRaw.toDate()
              : (delFromRaw is String ? DateTime.tryParse(delFromRaw) : null);
          DateTime? delTo = delToRaw is Timestamp
              ? delToRaw.toDate()
              : (delToRaw is String ? DateTime.tryParse(delToRaw) : null);
          if (maxTo != null) {
            final reconcileUpdates = <String, dynamic>{
              if (maxFrom != null) 'planStartDate': maxFrom.toIso8601String(),
              'planEndDate': maxTo.toIso8601String(),
              'updatedAt': now.toIso8601String(),
            };
            if (delTo != null && delTo.isAfter(maxTo)) {
              if (delFrom != null) {
                reconcileUpdates['dueCycleStart'] = delFrom.toIso8601String();
              }
              reconcileUpdates['dueCycleEnd'] = delTo.toIso8601String();
            }
            await _firestore
                .collection('libraries')
                .doc(libraryId)
                .collection('students')
                .doc(studentId)
                .set(reconcileUpdates, SetOptions(merge: true));
          }
        }
      } catch (_) { /* intentionally silent */ }
    }

    final recNum = (data['receiptNumber'] ?? receiptId).toString();
    if (studentId != null && studentId.isNotEmpty) {
      await WalletLedgerService.syncSourceDeletedState(
        libraryId: libraryId,
        studentId: studentId,
        sourceId: recNum,
        isDeleted: true,
        firestore: _firestore,
      );
      await WalletLedgerService.syncSourceDeletedState(
        libraryId: libraryId,
        studentId: studentId,
        sourceId: receiptId,
        isDeleted: true,
        firestore: _firestore,
      );
    }
    final studentName = (data['customFields'] is Map ? data['customFields']['studentName'] : null)?.toString();
    AuditLogger().log(
      action: AuditAction.deleted,
      entityType: AuditEntity.receipt,
      libraryId: libraryId,
      entityId: receiptId,
      entityName: recNum,
      summary:
          'Moved receipt #$recNum${studentName != null && studentName.isNotEmpty ? " ($studentName)" : ""} (₹${amt.toStringAsFixed(0)}) to Recycle Bin',
      details: {
        'receiptNumber': recNum,
        if (studentName != null && studentName.isNotEmpty) 'studentName': studentName,
        'amount': amt,
        'movedToRecycleBin': true,
      },
    ).ignore();
  }

  /// Update receipt notes (admin editable)
  Future<void> updateReceiptNotes(String libraryId, String receiptId, String notes) async {
    await _receiptsRef(libraryId).doc(receiptId).update({
      'customFields.adminNotes': notes,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  /// Update payment method (admin editable)
  Future<void> updatePaymentMethod(String libraryId, String receiptId, String method) async {
    String? prevMethod;
    String recNum = receiptId;
    try {
      final doc = await _receiptsRef(libraryId).doc(receiptId).get();
      prevMethod = doc.data()?['paymentMethod']?.toString();
      recNum = (doc.data()?['receiptNumber'] ?? receiptId).toString();
    } catch (e) {
      debugPrint('[ReceiptRepo] ignored error: $e');
    }
    await _receiptsRef(libraryId).doc(receiptId).update({
      'paymentMethod': method,
      'updatedAt': DateTime.now().toIso8601String(),
    });
    // Sync paymentMethod to linked payment(s)
    try {
      final paysCol = _firestore.collection('libraries').doc(libraryId).collection('payments');
      final byRec = await paysCol.where('receiptId', isEqualTo: receiptId).get();
      for (final pDoc in byRec.docs) {
        await pDoc.reference.update({
          'method': method,
          'paymentMethod': method,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('[ReceiptRepo] ignored error: $e');
    }
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: AuditEntity.receipt,
      libraryId: libraryId,
      entityId: receiptId,
      entityName: recNum,
      summary: 'Updated payment method on receipt #$recNum to ${method.toUpperCase()}',
      changes: {
        if (prevMethod != null && prevMethod != method)
          'paymentMethod': {'from': prevMethod, 'to': method},
      },
      details: {'receiptNumber': recNum, 'paymentMethod': method},
    ).ignore();
  }

  /// Unvoid a receipt (restore to active)
  Future<void> unvoidReceipt(String libraryId, String receiptId) async {
    final doc = await _receiptsRef(libraryId).doc(receiptId).get();
    if (!doc.exists) return;
    final data = doc.data()!;
    if ((data['status'] ?? '') == ReceiptStatus.active.name) return;

    await _receiptsRef(libraryId).doc(receiptId).update({
      'status': ReceiptStatus.active.name,
      'voidReason': null,
      'updatedAt': DateTime.now().toIso8601String(),
    });

    final amt = (data['amount'] as num?)?.toDouble() ?? 0.0;
    if (amt > 0) {
      applyRevenueAggregateDelta(
        _firestore,
        libraryId,
        amountDelta: amt,
        paymentsDelta: 1,
        referenceDate: data['createdAt'],
      ).ignore();
    }

    final paysCol = _firestore.collection('libraries').doc(libraryId).collection('payments');
    final linkedPaymentId = data['paymentId'] as String?;
    if (linkedPaymentId != null && linkedPaymentId.isNotEmpty) {
      final payRef = paysCol.doc(linkedPaymentId);
      final payDoc = await payRef.get();
      if (payDoc.exists) {
        await payRef.update({
          'status': 'paid',
          'aggregateSyncedStatus': 'paid',
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    }
    try {
      final byRec = await paysCol.where('receiptId', isEqualTo: receiptId).get();
      for (final pDoc in byRec.docs) {
        await pDoc.reference.update({
          'status': 'paid',
          'aggregateSyncedStatus': 'paid',
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('[ReceiptRepo] ignored error: $e');
    }

    // Invariant Cascade: Re-activate student if receipt has valid future dates
    final studentId = data['studentId'] as String?;
    final validToRaw = data['validTo'];
    if (studentId != null && studentId.isNotEmpty && validToRaw != null) {
      DateTime? validTo = validToRaw is Timestamp
          ? validToRaw.toDate()
          : (validToRaw is String ? DateTime.tryParse(validToRaw) : null);
      if (validTo != null && validTo.isAfter(DateTime.now())) {
        final validFromRaw = data['validFrom'];
        DateTime? validFrom = validFromRaw is Timestamp
            ? validFromRaw.toDate()
            : (validFromRaw is String ? DateTime.tryParse(validFromRaw) : null);

        await _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('students')
            .doc(studentId)
            .update({
          'membershipStatus': 'active',
          if (validFrom != null) 'planStartDate': validFrom.toIso8601String(),
          'planEndDate': validTo.toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
        });
      }
    }
  }

  /// Backfill missing studentUserId on legacy receipts and payments for real-time visibility
  Future<void> healStudentReceiptsAndPayments(String libraryId, String studentId, String studentUserId) async {
    if (libraryId.isEmpty || studentId.isEmpty || studentUserId.isEmpty) return;
    try {
      final batch = _firestore.batch();
      var hasUpdates = false;

      final receiptsSnap = await _receiptsRef(libraryId)
          .where('studentId', isEqualTo: studentId)
          .limit(30)
          .get();

      for (final doc in receiptsSnap.docs) {
        final data = doc.data();
        if (data['studentUserId'] == null || (data['studentUserId'] as String).isEmpty) {
          batch.update(doc.reference, {'studentUserId': studentUserId});
          hasUpdates = true;
        }
      }

      final paymentsSnap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('payments')
          .where('studentId', isEqualTo: studentId)
          .limit(30)
          .get();

      for (final doc in paymentsSnap.docs) {
        final data = doc.data();
        if (data['studentUserId'] == null || (data['studentUserId'] as String).isEmpty) {
          batch.update(doc.reference, {'studentUserId': studentUserId});
          hasUpdates = true;
        }
      }

      if (hasUpdates) {
        await batch.commit();
      }
    } catch (_) {
      // Non-blocking best-effort
    }
  }
}
