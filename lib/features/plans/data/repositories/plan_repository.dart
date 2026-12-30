import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/models/plan_model.dart';

class PlanRepository {
  final FirebaseFirestore _firestore;

  PlanRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _plansRef(String libraryId) =>
      _firestore.collection('libraries').doc(libraryId).collection('plans');

  CollectionReference<Map<String, dynamic>> _studentsRef(String libraryId) =>
      _firestore.collection('libraries').doc(libraryId).collection('students');

  Future<String> createPlan(String libraryId, PlanModel plan) async {
    final doc = _plansRef(libraryId).doc();
    final newPlan = plan.copyWith(
      id: doc.id,
      libraryId: libraryId,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await doc.set(newPlan.toJson()).timeout(const Duration(seconds: 12));

    // Synchronize settings/grace_period planOverrides only when an explicit (> 0) override is set
    if (plan.gracePeriodDays > 0) {
      try {
        await _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('settings')
            .doc('grace_period')
            .set({
              'planOverrides': {doc.id: plan.gracePeriodDays},
              'updatedAt': FieldValue.serverTimestamp(),
            }, SetOptions(merge: true));
      } catch (e) {
      debugPrint('[PlanRepo] ignored error: $e');
    }
    }

    return doc.id;
  }

  Future<void> updatePlan(String libraryId, PlanModel plan) async {
    final updatedPlan = plan.copyWith(updatedAt: DateTime.now());
    await _plansRef(libraryId)
        .doc(plan.id)
        .update(updatedPlan.toJson())
        .timeout(const Duration(seconds: 12));

    // Synchronize settings/grace_period planOverrides in real-time (delete override if 0 so global default applies)
    try {
      final graceRef = _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('grace_period');
      if (plan.gracePeriodDays > 0) {
        await graceRef.set({
          'planOverrides': {plan.id: plan.gracePeriodDays},
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      } else {
        await graceRef.update({
          'planOverrides.${plan.id}': FieldValue.delete(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      debugPrint('[PlanRepo] ignored error: $e');
    }
  }

  Future<void> deletePlan(String libraryId, String planId) async {
    final hasStudents = await hasActiveStudents(libraryId, planId);
    if (hasStudents) {
      throw Exception('Cannot delete a plan with active students.');
    }
    
    final planDoc = await _plansRef(libraryId).doc(planId).get();
    final planData = planDoc.data() ?? {};
    final currentUser = FirebaseAuth.instance.currentUser;
    final now = DateTime.now();

    final batch = _firestore.batch();
    batch.update(_plansRef(libraryId).doc(planId), {
      'deletedAt': now.toIso8601String(),
    });

    final recycleRef = _firestore
        .collection('libraries')
        .doc(libraryId)
        .collection('recycle_bin')
        .doc(planId);

    batch.set(recycleRef, {
      ...planData,
      'id': planId,
      'type': 'plan',
      'name': planData['name'] ?? 'Plan',
      'displayName': planData['name'] ?? 'Plan',
      'price': planData['price'],
      'duration': planData['duration'],
      'durationUnit': planData['durationUnit'],
      'libraryId': libraryId,
      'deletedAt': FieldValue.serverTimestamp(),
      'expiresAt': Timestamp.fromDate(now.add(const Duration(days: 30))),
      'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'admin',
      'originalData': planData,
    }, SetOptions(merge: true));

    await batch.commit().timeout(const Duration(seconds: 12));

    try {
      await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('grace_period')
          .update({
            'planOverrides.$planId': FieldValue.delete(),
          }).timeout(const Duration(seconds: 8));
    } catch (e) {
      debugPrint('[PlanRepo] ignored error: $e');
    }
  }

  Future<String> duplicatePlan(String libraryId, String planId) async {
    final docSnap = await _plansRef(libraryId).doc(planId).get();
    final docData = docSnap.data();
    if (!docSnap.exists || docData == null) throw Exception('Plan not found.');
    final original = PlanModel.fromJson(docData);
    final newDoc = _plansRef(libraryId).doc();
    final duplicate = original.copyWith(
      id: newDoc.id,
      name: '${original.name} (Copy)',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    await newDoc.set(duplicate.toJson()).timeout(const Duration(seconds: 12));
    return newDoc.id;
  }

  Future<void> toggleActive(String libraryId, String planId, bool isActive) async {
    await _plansRef(libraryId).doc(planId).update({
      'isActive': isActive,
      'updatedAt': DateTime.now().toIso8601String(),
    }).timeout(const Duration(seconds: 12));
  }

  Future<void> toggleFeatured(String libraryId, String planId, bool isFeatured) async {
    await _plansRef(libraryId).doc(planId).update({
      'isFeatured': isFeatured,
      'updatedAt': DateTime.now().toIso8601String(),
    }).timeout(const Duration(seconds: 12));
  }

  Future<void> reorderPlans(String libraryId, List<String> planIds) async {
    final batch = _firestore.batch();
    for (int i = 0; i < planIds.length; i++) {
      final docRef = _plansRef(libraryId).doc(planIds[i]);
      batch.update(docRef, {
        'displayOrder': i,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }
    await batch.commit();
  }

  Future<void> bulkPriceUpdate(
    String libraryId, {
    double? addAmount,
    double? percentage,
  }) async {
    final snapshot = await _plansRef(libraryId).get();
    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      final plan = PlanModel.fromJson(doc.data());
      double newPrice = plan.price;
      if (addAmount != null) {
        newPrice += addAmount;
      } else if (percentage != null) {
        newPrice += (newPrice * percentage / 100);
      }
      batch.update(doc.reference, {
        'price': newPrice,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }
    await batch.commit();
  }

  Stream<List<PlanModel>> getPlans(String libraryId) {
    return _plansRef(libraryId)
        .snapshots()
        .map((snapshot) {
          final plans = snapshot.docs
              .map((doc) => PlanModel.fromJson({...doc.data(), 'id': doc.id}))
              .where((p) => p.deletedAt == null)
              .toList();
          plans.sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
          return plans;
        });
  }

  Stream<List<PlanModel>> getActivePlans(String libraryId) {
    return _plansRef(libraryId)
        .snapshots()
        .map((snapshot) {
          final plans = snapshot.docs
              .map((doc) => PlanModel.fromJson({...doc.data(), 'id': doc.id}))
              .where((p) => p.deletedAt == null && p.isActive)
              .toList();
          plans.sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
          return plans;
        });
  }

  Future<bool> hasActiveStudents(String libraryId, String planId) async {
    final snapshot = await _studentsRef(libraryId)
        .where('planId', isEqualTo: planId)
        .where('deletedAt', isNull: true)
        .limit(1)
        .get();
    return snapshot.docs.isNotEmpty;
  }
}
