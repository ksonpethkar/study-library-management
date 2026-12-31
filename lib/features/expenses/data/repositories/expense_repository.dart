import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:study_library/core/constants/firestore_paths.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/services/firestore_read_monitor.dart';
import 'package:study_library/models/expense_model.dart';

class ExpenseRepository {
  final FirebaseFirestore _firestore;

  ExpenseRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _collection(String libraryId) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.expenses);
  }

  Stream<List<ExpenseModel>> streamExpenses(String libraryId) {
    if (libraryId.isEmpty) return Stream.value(<ExpenseModel>[]).asBroadcastStream();
    return _collection(libraryId)
        .where('isDeleted', isEqualTo: false)
        .snapshots()
        .handleError((e) {
      debugPrint('[ExpenseRepository] streamExpenses error: $e');
    }).map((snap) {
      FirestoreReadMonitor.recordRead(source: 'expenses.streamExpenses', count: snap.docs.length);
      final list = snap.docs
          .map((doc) => ExpenseModel.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
      // Sort descending by date
      list.sort((a, b) => b.date.compareTo(a.date));
      return list;
    });
  }

  Future<List<ExpenseModel>> getExpenses(
    String libraryId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (libraryId.isEmpty) return [];
    try {
      final snap = await _collection(libraryId)
          .where('isDeleted', isEqualTo: false)
          .get();
      FirestoreReadMonitor.recordRead(source: 'expenses.getExpenses', count: snap.docs.length);

      var list = snap.docs
          .map((doc) {
            try {
              return ExpenseModel.fromJson({...doc.data(), 'id': doc.id});
            } catch (_) {
              return null;
            }
          })
          .whereType<ExpenseModel>()
          .where((e) => !e.isDeleted)
          .toList();

      if (startDate != null) {
        list = list.where((e) => e.date.isAfter(startDate.subtract(const Duration(seconds: 1)))).toList();
      }
      if (endDate != null) {
        list = list.where((e) => e.date.isBefore(endDate.add(const Duration(seconds: 1)))).toList();
      }

      list.sort((a, b) => b.date.compareTo(a.date));
      return list;
    } catch (_) {
      return [];
    }
  }

  Future<String> addExpense(String libraryId, ExpenseModel expense) async {
    final ref = _collection(libraryId).doc();
    final data = expense.copyWith(id: ref.id, libraryId: libraryId).toJson();
    await ref.set(data);
    AuditLogger().log(
      action: AuditAction.created,
      entityType: AuditEntity.expense,
      libraryId: libraryId,
      entityId: ref.id,
      entityName: expense.title,
      summary:
          'Recorded expense "${expense.title}" for ₹${expense.amount.toStringAsFixed(0)} (${expense.category.name})',
      details: {
        'title': expense.title,
        'amount': expense.amount,
        'category': expense.category.name,
        'paymentMethod': expense.paymentMethod,
      },
    ).ignore();
    return ref.id;
  }

  Future<void> updateExpense(
    String libraryId,
    ExpenseModel expense, {
    ExpenseModel? previousExpense,
  }) async {
    Map<String, Map<String, dynamic>>? changes;
    if (previousExpense != null) {
      changes = AuditLogger.computeChanges(
        previousExpense.toJson(),
        expense.toJson(),
        fields: const ['title', 'amount', 'category', 'paymentMethod', 'notes'],
      );
    } else {
      try {
        final beforeSnap = await _collection(libraryId).doc(expense.id).get();
        if (beforeSnap.exists && beforeSnap.data() != null) {
          changes = AuditLogger.computeChanges(
            beforeSnap.data()!,
            expense.toJson(),
            fields: const ['title', 'amount', 'category', 'paymentMethod', 'notes'],
          );
        }
      } catch (_) {}
    }
    await _collection(libraryId).doc(expense.id).update({
      ...expense.toJson(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: AuditEntity.expense,
      libraryId: libraryId,
      entityId: expense.id,
      entityName: expense.title,
      summary: 'Updated expense "${expense.title}" (₹${expense.amount.toStringAsFixed(0)})',
      changes: changes,
      details: {
        'title': expense.title,
        'amount': expense.amount,
        'category': expense.category.name,
      },
    ).ignore();
  }

  Future<void> deleteExpense(String libraryId, String expenseId) async {
    String title = 'Expense';
    double? amount;
    try {
      final snap = await _collection(libraryId).doc(expenseId).get();
      title = (snap.data()?['title'] ?? 'Expense').toString();
      amount = (snap.data()?['amount'] as num?)?.toDouble();
    } catch (_) {}
    await _collection(libraryId).doc(expenseId).update({
      'isDeleted': true,
      'deletedAt': FieldValue.serverTimestamp(),
    });
    AuditLogger().log(
      action: AuditAction.deleted,
      entityType: AuditEntity.expense,
      libraryId: libraryId,
      entityId: expenseId,
      entityName: title,
      summary:
          'Deleted expense "$title"${amount != null ? " (₹${amount.toStringAsFixed(0)})" : ""}',
      details: {
        'title': title,
        'amount': ?amount,
      },
    ).ignore();
  }
}
