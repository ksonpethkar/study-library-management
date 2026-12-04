import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/core/constants/firestore_paths.dart';
import 'package:study_library/models/wallet_transaction_model.dart';

class WalletLedgerService {
  WalletLedgerService._();

  static CollectionReference<Map<String, dynamic>> _txCollection(
    FirebaseFirestore firestore,
    String libraryId,
    String studentId,
  ) {
    return firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .doc(studentId)
        .collection('wallet_transactions');
  }

  /// Pure helper for idempotent cycle date-adjustment refund delta:
  /// prevents double-crediting when dates are adjusted multiple times.
  static double computeIncrementalCycleRefundDelta({
    required double targetExcessCredit,
    required double alreadyCreditedForCycle,
  }) {
    final safeTarget = targetExcessCredit < 0 ? 0.0 : targetExcessCredit;
    final safeAlready = alreadyCreditedForCycle < 0 ? 0.0 : alreadyCreditedForCycle;
    return safeTarget - safeAlready;
  }

  static Stream<List<WalletTransactionModel>> streamTransactions(
    String libraryId,
    String studentId, {
    FirebaseFirestore? firestore,
  }) {
    if (libraryId.isEmpty || studentId.isEmpty) {
      return Stream<List<WalletTransactionModel>>.value(const []).asBroadcastStream();
    }
    final db = firestore ?? FirebaseFirestore.instance;
    return _txCollection(db, libraryId, studentId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .handleError((_) {})
        .map((snap) => snap.docs
            .map((d) => WalletTransactionModel.fromJson(d.data(), docId: d.id))
            .where((tx) => !tx.isDeleted)
            .toList());
  }

  static Future<void> recordTransaction({
    required String libraryId,
    required String studentId,
    required WalletTxType type,
    required double amountDelta,
    required double balanceAfter,
    required String title,
    String? reason,
    String? actorName,
    String? sourceId,
    FirebaseFirestore? firestore,
  }) async {
    if (libraryId.isEmpty || studentId.isEmpty || amountDelta == 0) return;
    final db = firestore ?? FirebaseFirestore.instance;
    final user = FirebaseAuth.instance.currentUser;
    final resolvedActor = (actorName != null && actorName.trim().isNotEmpty)
        ? actorName.trim()
        : (user?.displayName?.trim().isNotEmpty == true
            ? user!.displayName!.trim()
            : (user?.email ?? 'Admin'));

    final docRef = _txCollection(db, libraryId, studentId).doc();
    final model = WalletTransactionModel(
      id: docRef.id,
      libraryId: libraryId,
      studentId: studentId,
      type: type,
      amountDelta: amountDelta,
      balanceAfter: balanceAfter < 0 ? 0.0 : balanceAfter,
      title: title,
      reason: reason,
      actorName: resolvedActor,
      sourceId: sourceId,
      isDeleted: false,
    );
    await docRef.set(model.toJson());
  }

  /// Soft-deletes or restores wallet transactions linked to [sourceId] (e.g., a deleted/restored
  /// receipt or payment) and atomically adjusts `walletBalance` on `students/{studentId}`.
  static Future<void> syncSourceDeletedState({
    required String libraryId,
    required String studentId,
    required String sourceId,
    required bool isDeleted,
    FirebaseFirestore? firestore,
  }) async {
    if (libraryId.isEmpty || studentId.isEmpty || sourceId.isEmpty) return;
    final db = firestore ?? FirebaseFirestore.instance;
    final txSnap = await _txCollection(db, libraryId, studentId)
        .where('sourceId', isEqualTo: sourceId)
        .get();
    if (txSnap.docs.isEmpty) return;

    double walletAdjustment = 0.0;
    final batch = db.batch();
    for (final doc in txSnap.docs) {
      final data = doc.data();
      final currentlyDeleted = data['isDeleted'] == true;
      if (currentlyDeleted == isDeleted) continue;

      final delta = (data['amountDelta'] as num?)?.toDouble() ?? 0.0;
      // If deleting a credit (+), subtract it; if restoring a credit (+), add it back.
      // If deleting a debit (-), add it back; if restoring a debit (-), subtract it.
      walletAdjustment += isDeleted ? -delta : delta;

      batch.update(doc.reference, {
        'isDeleted': isDeleted,
        'deletedAt': isDeleted ? FieldValue.serverTimestamp() : FieldValue.delete(),
      });
    }

    if (walletAdjustment == 0.0) return;

    final stuRef = db
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .doc(studentId);

    await batch.commit();
    await db.runTransaction((tx) async {
      final stuDoc = await tx.get(stuRef);
      if (!stuDoc.exists) return;
      final curWallet = (stuDoc.data()?['walletBalance'] as num?)?.toDouble() ?? 0.0;
      final nextWallet = (curWallet + walletAdjustment).clamp(0.0, double.infinity);
      tx.update(stuRef, {
        'walletBalance': nextWallet > 0 ? nextWallet : FieldValue.delete(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    });
  }
}
