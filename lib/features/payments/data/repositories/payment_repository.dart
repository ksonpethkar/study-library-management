import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/services/firestore_read_monitor.dart';
import 'package:study_library/models/payment_model.dart';
import 'package:study_library/services/remote_config_service.dart';

class PaymentRepository {
  final FirebaseFirestore _firestore;

  PaymentRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _paymentsRef(String libraryId) {
    final effectiveLibId = libraryId.isNotEmpty ? libraryId : RemoteConfigService.defaultLibraryId;
    return _firestore.collection('libraries').doc(effectiveLibId).collection('payments');
  }

  Future<String> recordPayment(String libraryId, String studentId, PaymentModel payment) async {
    final doc = _paymentsRef(libraryId).doc();
    final newPayment = payment.copyWith(
      id: doc.id,
      studentId: studentId,
      createdAt: DateTime.now(),
    );
    await doc.set(newPayment.toJson());
    AuditLogger().log(
      action: AuditAction.created,
      entityType: AuditEntity.payment,
      libraryId: libraryId,
      entityId: doc.id,
      entityName: payment.notes?.isNotEmpty == true ? payment.notes : null,
      summary:
          'Recorded ₹${payment.amount.toStringAsFixed(0)} payment via ${payment.method.toUpperCase()}',
      details: {
        'studentId': studentId,
        'amount': payment.amount,
        'method': payment.method,
        if (payment.referenceNumber != null && payment.referenceNumber!.isNotEmpty)
          'referenceNumber': payment.referenceNumber,
      },
    ).ignore();
    return doc.id;
  }

  Stream<List<PaymentModel>> getPayments(String libraryId, String studentId) {
    return _paymentsRef(libraryId)
        .where('studentId', isEqualTo: studentId)
        .snapshots()
        .map((snap) {
          FirestoreReadMonitor.recordRead(source: 'payments.getPayments', count: snap.docs.length);
          final payments = snap.docs.map((doc) {
            final data = doc.data();
            if (!data.containsKey('id') || (data['id'] as String?)?.isEmpty == true) {
              data['id'] = doc.id;
            }
            return PaymentModel.fromJson(data);
          }).toList();
          payments.sort((a, b) => b.date.compareTo(a.date));
          return payments;
        });
  }

  Future<bool> checkDuplicatePayment(String libraryId, String studentId, double amount) async {
    final fiveMinsAgo = DateTime.now().subtract(const Duration(minutes: 5));
    try {
      final snapshot = await _paymentsRef(libraryId)
          .where('studentId', isEqualTo: studentId)
          .get();
      FirestoreReadMonitor.recordRead(source: 'payments.checkDuplicate', count: snapshot.docs.length);
      
      return snapshot.docs.any((doc) {
        final data = doc.data();
        if (!data.containsKey('id') || (data['id'] as String?)?.isEmpty == true) {
          data['id'] = doc.id;
        }
        final payment = PaymentModel.fromJson(data);
        return (payment.amount - amount).abs() < 0.01 && payment.date.isAfter(fiveMinsAgo);
      });
    } catch (_) {
      // Resilient duplicate check: unexpected data format must never abort payment recording
      return false;
    }
  }

  /// Queries the library payments ledger to detect if a transaction reference / UTR
  /// was already registered on a prior payment, guarding against duplicate receipt submissions.
  Future<PaymentModel?> findDuplicateUtr(
    String libraryId,
    String referenceNumber, {
    String? excludePaymentId,
  }) async {
    final cleanRef = referenceNumber.trim();
    if (cleanRef.isEmpty || cleanRef.length < 6) return null;

    try {
      final snapshot = await _paymentsRef(libraryId)
          .where('referenceNumber', isEqualTo: cleanRef)
          .limit(2)
          .get();
      FirestoreReadMonitor.recordRead(source: 'payments.findDuplicateUtr', count: snapshot.docs.length);

      for (final doc in snapshot.docs) {
        if (excludePaymentId != null && doc.id == excludePaymentId) continue;
        final data = doc.data();
        if (!data.containsKey('id') || (data['id'] as String?)?.isEmpty == true) {
          data['id'] = doc.id;
        }
        return PaymentModel.fromJson(data);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[PaymentRepo] findDuplicateUtr note: $e');
    }
    return null;
  }

  Future<void> updatePaymentStatus(String libraryId, String paymentId, PaymentStatus status) async {
    await _paymentsRef(libraryId).doc(paymentId).update({
      'status': status.name,
    });
  }
}

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepository();
});

