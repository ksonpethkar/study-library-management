import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/constants/firestore_paths.dart';
import '../../../../core/security/audit_logger.dart';
import 'package:study_library/models/recycle_bin_model.dart';
import 'package:study_library/services/wallet_ledger_service.dart';

class RecycleBinRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _libBinRef(String libraryId) =>
      _firestore.collection(FirestorePaths.libraries).doc(libraryId).collection(FirestorePaths.recycleBin);

  Future<void> moveToRecycleBin(String libraryId, String type, Map<String, dynamic> originalData) async {
    final itemId = originalData['id'] ?? _libBinRef(libraryId).doc().id;
    final currentUser = FirebaseAuth.instance.currentUser;
    final now = DateTime.now();

    final payload = {
      ...originalData,
      'id': itemId,
      'type': type.toLowerCase(),
      'libraryId': libraryId,
      'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'system',
      'deletedAt': FieldValue.serverTimestamp(),
      'expiresAt': Timestamp.fromDate(now.add(const Duration(days: 30))),
      'displayName': originalData['name'] ?? originalData['title'] ?? originalData['label'] ?? 'Deleted Item',
      'originalData': originalData,
    };

    // Primary: Library-scoped multi-tenant store
    await _libBinRef(libraryId).doc(itemId).set(payload, SetOptions(merge: true));

    // Secondary root backup (safely ignored if non-master admin lacks root write permissions)
    try {
      await _firestore.collection(FirestorePaths.recycleBin).doc(itemId).set(payload, SetOptions(merge: true));
    } catch (_) {}
  }

  Future<void> restoreFromRecycleBin(String libraryId, String itemId) async {
    final docRef = _libBinRef(libraryId).doc(itemId);
    var doc = await docRef.get();
    Map<String, dynamic>? data;

    if (doc.exists) {
      data = doc.data();
    } else {
      try {
        final rootDoc = await _firestore.collection(FirestorePaths.recycleBin).doc(itemId).get();
        if (rootDoc.exists) data = rootDoc.data();
      } catch (_) {}
    }

    if (data == null) return;

    final type = (data['type'] ?? 'student').toString().toLowerCase();
    final collectionPath = _getCollectionPath(type);
    if (collectionPath.isEmpty) return;

    final rawData = data['originalData'] is Map
        ? Map<String, dynamic>.from(data['originalData'] as Map)
        : Map<String, dynamic>.from(data);

    final restorePayload = Map<String, dynamic>.from(rawData);
    restorePayload.remove('deletedAt');
    restorePayload.remove('type');
    restorePayload.remove('libraryId');
    restorePayload.remove('displayName');
    restorePayload.remove('expiresAt');
    restorePayload.remove('deletedBy');
    restorePayload.remove('originalData');
    restorePayload.remove('linkedPayments');

    if (type == 'student' && restorePayload['seatId'] != null) {
      final seatId = restorePayload['seatId'] as String;
      final occupied = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .where('seatId', isEqualTo: seatId)
          .where('membershipStatus', isEqualTo: 'active')
          .get();
      if (occupied.docs.isNotEmpty) {
        restorePayload['seatId'] = null;
      }
    }

    final targetRef = _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(collectionPath)
        .doc(itemId);

    if (type == 'plan') {
      restorePayload['deletedAt'] = null;
    }

    await targetRef.set(restorePayload, SetOptions(merge: true));
    await docRef.delete();

    // Cascade restore linked payments & validity when restoring a receipt
    if (type == 'receipt') {
      try {
        final linkedPayments = data['linkedPayments'];
        if (linkedPayments is List) {
          for (final rawPay in linkedPayments) {
            if (rawPay is! Map) continue;
            final pMap = Map<String, dynamic>.from(rawPay);
            final payId = (pMap['id'] ?? '').toString();
            final pRef = payId.isNotEmpty
                ? _firestore.collection(FirestorePaths.libraries).doc(libraryId).collection(FirestorePaths.payments).doc(payId)
                : _firestore.collection(FirestorePaths.libraries).doc(libraryId).collection(FirestorePaths.payments).doc();
            pMap['id'] = pRef.id;
            pMap['aggregateSyncedByClient'] = true;
            await pRef.set(pMap, SetOptions(merge: true));
          }
        }
      } catch (_) {}
    }

    // Cascade restore to any linked receipt(s) so Student Portal stays in sync
    if (type == 'payment') {
      try {
        final receiptsCol = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.receipts);
        final linkedByPayId = await receiptsCol.where('paymentId', isEqualTo: itemId).get();
        final linkedIds = <String>{};
        for (final rDoc in linkedByPayId.docs) {
          linkedIds.add(rDoc.id);
          await rDoc.reference.update({
            'status': 'active',
            'isDeleted': false,
            'deletedAt': FieldValue.delete(),
            'voidReason': FieldValue.delete(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
        final directReceiptId = restorePayload['receiptId'] as String?;
        if (directReceiptId != null &&
            directReceiptId.isNotEmpty &&
            !linkedIds.contains(directReceiptId)) {
          final rRef = receiptsCol.doc(directReceiptId);
          final rSnap = await rRef.get();
          if (rSnap.exists) {
            await rRef.update({
              'status': 'active',
              'isDeleted': false,
              'deletedAt': FieldValue.delete(),
              'voidReason': FieldValue.delete(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
        }
        // Re-sync student validity from latest active receipt if restored payment extends/restores cycle
        final stuId = restorePayload['studentId'] as String?;
        if (stuId != null && stuId.isNotEmpty) {
          final stuReceipts = await receiptsCol.where('studentId', isEqualTo: stuId).get();
          DateTime? maxStart;
          DateTime? maxEnd;
          DateTime? parseDt(dynamic v) {
            if (v is Timestamp) return v.toDate();
            if (v is String) return DateTime.tryParse(v);
            return null;
          }
          for (final d in stuReceipts.docs) {
            final rd = d.data();
            if (rd['deletedAt'] != null || rd['isDeleted'] == true) continue;
            if ((rd['status'] ?? 'active') == 'voided') continue;
            if (rd['customFields'] is Map && rd['customFields']['isRefund'] == true) continue;
            final vTo = parseDt(rd['validTo']);
            final vFrom = parseDt(rd['validFrom']);
            if (vTo != null && (maxEnd == null || vTo.isAfter(maxEnd))) {
              maxEnd = vTo;
              maxStart = vFrom ?? vTo;
            }
          }
          if (maxEnd != null) {
            await _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection(FirestorePaths.students)
                .doc(stuId)
                .update({
              if (maxStart != null) 'planStartDate': Timestamp.fromDate(maxStart),
              'planEndDate': Timestamp.fromDate(maxEnd),
              'membershipStatus': 'active',
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
          await WalletLedgerService.syncSourceDeletedState(
            libraryId: libraryId,
            studentId: stuId,
            sourceId: itemId,
            isDeleted: false,
            firestore: _firestore,
          );
          if (directReceiptId != null && directReceiptId.isNotEmpty) {
            await WalletLedgerService.syncSourceDeletedState(
              libraryId: libraryId,
              studentId: stuId,
              sourceId: directReceiptId,
              isDeleted: false,
              firestore: _firestore,
            );
          }
        }
      } catch (_) {}
    } else if (type == 'receipt') {
      final stuId = restorePayload['studentId'] as String?;
      final recNum = restorePayload['receiptNumber']?.toString();
      if (stuId != null && stuId.isNotEmpty) {
        await WalletLedgerService.syncSourceDeletedState(
          libraryId: libraryId,
          studentId: stuId,
          sourceId: itemId,
          isDeleted: false,
          firestore: _firestore,
        );
        if (recNum != null && recNum.isNotEmpty) {
          await WalletLedgerService.syncSourceDeletedState(
            libraryId: libraryId,
            studentId: stuId,
            sourceId: recNum,
            isDeleted: false,
            firestore: _firestore,
          );
        }
      }
    }

    try {
      await _firestore.collection(FirestorePaths.recycleBin).doc(itemId).delete();
    } catch (_) {}

    final restoredName =
        (data['displayName'] ?? restorePayload['name'] ?? restorePayload['title'] ?? 'Item')
            .toString();
    AuditLogger().log(
      action: AuditAction.restored,
      entityType: _mapAuditEntity(type),
      libraryId: libraryId,
      entityId: itemId,
      entityName: restoredName,
      summary: 'Restored $type "$restoredName" from Recycle Bin',
      details: {
        'itemType': type,
        'displayName': restoredName,
        if (restorePayload['phone'] != null) 'phone': restorePayload['phone'],
      },
    ).ignore();
  }

  Future<void> permanentlyDelete(String libraryId, String itemId) async {
    String itemName = 'Item';
    String itemType = 'recycleBin';
    try {
      final snap = await _libBinRef(libraryId).doc(itemId).get();
      if (snap.exists && snap.data() != null) {
        itemName = (snap.data()!['displayName'] ??
                snap.data()!['name'] ??
                snap.data()!['title'] ??
                'Item')
            .toString();
        itemType = (snap.data()!['type'] ?? 'recycleBin').toString();
      }
    } catch (_) {}
    await _libBinRef(libraryId).doc(itemId).delete();
    try {
      await _firestore.collection(FirestorePaths.recycleBin).doc(itemId).delete();
    } catch (_) {}
    AuditLogger().log(
      action: AuditAction.deleted,
      entityType: AuditEntity.recycleBin,
      libraryId: libraryId,
      entityId: itemId,
      entityName: itemName,
      summary: 'Permanently deleted $itemType "$itemName" from Recycle Bin',
      details: {
        'itemType': itemType,
        'displayName': itemName,
        'permanentDelete': true,
      },
    ).ignore();
  }

  AuditEntity _mapAuditEntity(String type) {
    switch (type.toLowerCase()) {
      case 'student':
        return AuditEntity.student;
      case 'receipt':
        return AuditEntity.receipt;
      case 'payment':
        return AuditEntity.payment;
      case 'plan':
        return AuditEntity.plan;
      case 'section':
        return AuditEntity.section;
      case 'announcement':
        return AuditEntity.announcement;
      default:
        return AuditEntity.recycleBin;
    }
  }

  Stream<List<RecycleBinItem>> getRecycleBinItems(String libraryId, {String? typeFilter}) {
    Query<Map<String, dynamic>> query = _libBinRef(libraryId);
    if (typeFilter != null) {
      query = query.where('type', isEqualTo: typeFilter.toLowerCase());
    }
    return query.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => RecycleBinItem.fromJson(doc.data())).toList());
  }

  Future<void> restoreAll(String libraryId) async {
    final snapshot = await _libBinRef(libraryId).get();
    for (var doc in snapshot.docs) {
      await restoreFromRecycleBin(libraryId, doc.id);
    }
  }

  Future<void> deleteAll(String libraryId) async {
    final snapshot = await _libBinRef(libraryId).get();
    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();

    try {
      final rootSnap = await _firestore.collection(FirestorePaths.recycleBin).where('libraryId', isEqualTo: libraryId).get();
      final rootBatch = _firestore.batch();
      for (var doc in rootSnap.docs) {
        rootBatch.delete(doc.reference);
      }
      await rootBatch.commit();
    } catch (_) {}
  }

  Future<void> cleanupExpired(String libraryId) async {
    final snapshot = await _libBinRef(libraryId)
        .where('expiresAt', isLessThanOrEqualTo: Timestamp.now())
        .get();

    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  String _getCollectionPath(String type) {
    switch (type) {
      case 'student': return FirestorePaths.students;
      case 'section': return FirestorePaths.sections;
      case 'plan': return FirestorePaths.plans;
      case 'receipt': return FirestorePaths.receipts;
      case 'payment': return FirestorePaths.payments;
      case 'announcement': return 'announcements';
      default: return '';
    }
  }
}
