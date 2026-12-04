import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/constants/firestore_paths.dart';
import 'package:study_library/features/waiting_list/data/repositories/waiting_list_repository.dart';
import 'package:study_library/services/waiting_list_promotion_service.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/core/utils/sequence_counter.dart';
import 'package:study_library/core/utils/app_date_utils.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/models/student_model.dart';

class StudentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Convenience method to add a student with just the essentials
  Future<String> addStudent({
    required String libraryId,
    required String name,
    required String phone,
    String email = '',
    String address = '',
    String gender = 'male',
  }) async {
    final student = StudentModel(
      id: '',
      name: name,
      fatherName: '',
      phone: phone,
      email: email,
      gender: Gender.values.firstWhere(
        (g) => g.name == gender,
        orElse: () => Gender.male,
      ),
      address: address,
      pincode: '',
      govIdType: GovIdType.aadhaar,
      govIdNumber: '',
      govIdImageUrl: '',
      photoUrl: '',
      college: '',
      course: '',
      year: '',
      emergencyContact: '',
      membershipStatus: MembershipStatus.pending,
      customFields: {},
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    return createStudent(libraryId, student, allowSharedGovId: false);
  }

  Future<String> createStudent(String libraryId, StudentModel student, {bool allowSharedGovId = false, bool allowSharedPhone = false}) async {
    try {
      final cleanPhone = student.phone.trim();
      if (cleanPhone.isNotEmpty && !allowSharedPhone) {
        final existingPhone = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .where('phone', isEqualTo: cleanPhone)
            .limit(1)
            .get();
        if (existingPhone.docs.isNotEmpty) {
          final conflictData = existingPhone.docs.first.data();
          final conflictName = (conflictData['name'] ?? 'another student').toString();
          throw Exception('This phone number is already registered to student "$conflictName".');
        }
      }

      final cleanGovId = student.govIdNumber.trim();
      String encryptedGovId = cleanGovId;
      String govIdHash = '';
      if (cleanGovId.isNotEmpty) {
        govIdHash = sha256.convert(utf8.encode(cleanGovId)).toString();
        if (!allowSharedGovId) {
          final existingGovIdByHash = await _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .where('govIdHash', isEqualTo: govIdHash)
              .limit(1)
              .get();
          if (existingGovIdByHash.docs.isNotEmpty) {
            final conflictData = existingGovIdByHash.docs.first.data();
            final conflictName = (conflictData['name'] ?? 'another student').toString();
            final conflictPhone = (conflictData['phone'] ?? '').toString();
            final phoneSuffix = conflictPhone.isNotEmpty ? ' ($conflictPhone)' : '';
            throw Exception('This Government ID is already registered to student "$conflictName"$phoneSuffix.');
          }

          final legacyGovId = await _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .where('govIdNumber', isEqualTo: cleanGovId)
              .limit(1)
              .get();
          if (legacyGovId.docs.isNotEmpty) {
            final conflictData = legacyGovId.docs.first.data();
            final conflictName = (conflictData['name'] ?? 'another student').toString();
            final conflictPhone = (conflictData['phone'] ?? '').toString();
            final phoneSuffix = conflictPhone.isNotEmpty ? ' ($conflictPhone)' : '';
            throw Exception('This Government ID is already registered to student "$conflictName"$phoneSuffix.');
          }
        }

        encryptedGovId = EncryptionService.encryptGovId(cleanGovId, libraryId);
      }

      final docRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc();
          
      // Sequential membership number
      String membershipNumber = '';
      if (student.membershipNumber != null && student.membershipNumber!.trim().isNotEmpty) {
        membershipNumber = student.membershipNumber!.trim();
      } else {
        try {
          membershipNumber = await getNextMembershipNumber(libraryId);
        } catch (e) {
          var fallbackPrefix = 'CC';
          try {
            final libDoc = await _firestore.collection(FirestorePaths.libraries).doc(libraryId).get();
            final p = (libDoc.data()?['membershipPrefix'] as String?)?.trim().toUpperCase();
            if (p != null && p.isNotEmpty) fallbackPrefix = p;
          } catch (_) {}
          membershipNumber = '$fallbackPrefix${DateTime.now().year}${DateTime.now().millisecondsSinceEpoch.toString().substring(9)}';
        }
      }

      final base = student.copyWith(id: docRef.id, membershipNumber: membershipNumber).toJson();
      final dataToSave = {
        ...base,
        'govIdNumber': encryptedGovId,
        if (govIdHash.isNotEmpty) 'govIdHash': govIdHash,
        // Override date fields with Firestore Timestamps for range-query compatibility
        if (student.planStartDate != null) 'planStartDate': Timestamp.fromDate(student.planStartDate!),
        if (student.planEndDate != null)   'planEndDate':   Timestamp.fromDate(student.planEndDate!),
        if (student.graceEndDate != null)  'graceEndDate':  Timestamp.fromDate(student.graceEndDate!),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };
      await docRef.set(dataToSave);
      AuditLogger().log(
        action: AuditAction.created,
        entityType: AuditEntity.student,
        libraryId: libraryId,
        entityId: docRef.id,
        entityName: student.name,
        summary: 'Enrolled student ${student.name}'
            '${student.membershipNumber != null && student.membershipNumber!.isNotEmpty ? " (${student.membershipNumber})" : ""}'
            '${student.seatId != null && student.seatId!.isNotEmpty ? " on ${SeatHelper.formatDeskLabel(seatId: student.seatId)}" : ""}',
        details: {
          'studentName': student.name,
          if (student.phone.isNotEmpty) 'phone': student.phone,
          if (student.membershipNumber != null && student.membershipNumber!.isNotEmpty)
            'membershipNumber': student.membershipNumber,
          if (student.seatId != null && student.seatId!.isNotEmpty) 'seatId': student.seatId,
          if (student.planId != null && student.planId!.isNotEmpty) 'planId': student.planId,
        },
      ).ignore();
      return docRef.id;
    } on Exception {
      rethrow;
    } catch (e) {
      throw Exception('Failed to create student. Please try again.');
    }
  }

  /// Returns the next sequential membership number for this library
  Future<String> getNextMembershipNumber(String libraryId) async {
    try {
      final libDoc = await _firestore.collection(FirestorePaths.libraries).doc(libraryId).get();
      final prefix = (libDoc.data()?['membershipPrefix'] as String?)?.toUpperCase() ?? 'CC';
      return await SequenceCounter.nextMembershipNumber(libraryId, prefix: prefix);
    } catch (_) {
      final year = DateTime.now().year;
      return 'CC$year${DateTime.now().millisecondsSinceEpoch.toString().substring(9)}';
    }
  }

  /// Assigns a new sequential ID to an existing student who lacks one
  Future<String> assignSequentialId(String libraryId, String studentId) async {
    final nextId = await getNextMembershipNumber(libraryId);
    await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .doc(studentId)
        .update({
      'membershipNumber': nextId,
      'updatedAt': FieldValue.serverTimestamp(),
    });
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: AuditEntity.student,
      libraryId: libraryId,
      entityId: studentId,
      details: {'action': 'assignSequentialId', 'membershipNumber': nextId},
    ).ignore();
    return nextId;
  }

  Future<void> updateStudent(String libraryId, StudentModel student) async {
    try {
      final cleanPhone = student.phone.trim();
      if (cleanPhone.isNotEmpty) {
        final existingPhone = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .where('phone', isEqualTo: cleanPhone)
            .limit(5)
            .get();
        for (final doc in existingPhone.docs) {
          if (doc.id != student.id) {
            final conflictData = doc.data();
            final conflictName = (conflictData['name'] ?? 'another student').toString();
            throw Exception('This phone number is already registered to student "$conflictName".');
          }
        }
      }

      final cleanGovId = student.govIdNumber.trim();
      String encryptedGovId = cleanGovId;
      String govIdHash = '';
      if (cleanGovId.isNotEmpty) {
        govIdHash = sha256.convert(utf8.encode(cleanGovId)).toString();
        encryptedGovId = EncryptionService.encryptGovId(cleanGovId, libraryId);
      }

      final dataToUpdate = {
        ...student.toJson(),
        'govIdNumber': encryptedGovId,
        if (govIdHash.isNotEmpty) 'govIdHash': govIdHash,
        if (student.planStartDate != null) 'planStartDate': Timestamp.fromDate(student.planStartDate!),
        if (student.planEndDate != null)   'planEndDate':   Timestamp.fromDate(student.planEndDate!),
        if (student.graceEndDate != null)  'graceEndDate':  Timestamp.fromDate(student.graceEndDate!),
        if (student.dob != null)           'dob':           Timestamp.fromDate(student.dob!),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      Map<String, Map<String, dynamic>>? changes;
      try {
        final beforeSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .doc(student.id)
            .get();
        if (beforeSnap.exists && beforeSnap.data() != null) {
          changes = AuditLogger.computeChanges(
            beforeSnap.data()!,
            dataToUpdate,
            fields: const [
              'name',
              'phone',
              'email',
              'seatId',
              'planId',
              'planName',
              'planStartDate',
              'planEndDate',
              'membershipStatus',
              'pendingDueBalance',
              'walletBalance',
              'address',
            ],
          );
        }
      } catch (_) {}

      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(student.id)
          .update(dataToUpdate);
      final changedFieldsLabel = (changes != null && changes.isNotEmpty)
          ? ' (${changes.keys.join(", ")})'
          : '';
      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.student,
        libraryId: libraryId,
        entityId: student.id,
        entityName: student.name,
        summary: 'Updated student ${student.name}$changedFieldsLabel',
        changes: changes,
        details: {
          'studentName': student.name,
          if (student.phone.isNotEmpty) 'phone': student.phone,
          if (student.membershipNumber != null && student.membershipNumber!.isNotEmpty)
            'membershipNumber': student.membershipNumber,
        },
      ).ignore();
    } on Exception {
      rethrow;
    } catch (e) {
      throw Exception('Failed to update student details.');
    }
  }

  Future<void> deleteStudent(String libraryId, String studentId) async {
    try {
      final studentDoc = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId)
          .get();
      if (!studentDoc.exists) return;
      final studentData = studentDoc.data() ?? {};
          
      final batch = _firestore.batch();
      
      final binPayload = {
        ...studentData,
        'id': studentId,
        'deletedAt': FieldValue.serverTimestamp(),
        'expiresAt': Timestamp.fromDate(DateTime.now().add(const Duration(days: 30))),
        'type': 'student',
        'libraryId': libraryId,
        'displayName': studentData['name'] ?? 'Student',
      };
      final libBinRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection('recycle_bin')
          .doc(studentId);
      batch.set(libBinRef, binPayload);

      // L1 FIX: Free student's seat upon deletion
      final seatId = studentData['seatId'] as String?;
      final sectionId = studentData['sectionId'] as String?;
      if (seatId != null && seatId.isNotEmpty && sectionId != null && sectionId.isNotEmpty) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);
        batch.update(seatRef, {
          'status': 'available',
          'isOccupied': false,
          'studentId': null,
          'studentName': null,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
      
      batch.delete(studentDoc.reference);
      await batch.commit();

      // Secondary safety: also free any other seat in this library assigned to this student
      try {
        final occupiedSeats = await _firestore
            .collectionGroup(FirestorePaths.seats)
            .where('studentId', isEqualTo: studentId)
            .get();
        if (occupiedSeats.docs.isNotEmpty) {
          final seatCleanup = _firestore.batch();
          for (final doc in occupiedSeats.docs) {
            if (doc.reference.path.contains(libraryId)) {
              seatCleanup.update(doc.reference, {
                'status': 'available',
                'isOccupied': false,
                'studentId': null,
                'studentName': null,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }
          await seatCleanup.commit();
        }

        // Seat was vacated on student delete — trigger 2-hour waitlist hold & promotion cascade
        if (seatId != null && seatId.isNotEmpty) {
          try {
            WaitingListPromotionService()
                .handleSeatReleaseCascade(
                  libraryId: libraryId,
                  seatId: seatId,
                  sectionId: sectionId ?? '',
                  seatLabel: seatId,
                )
                .ignore();
          } catch (_) {
            try {
              WaitingListRepository().notifyNextInLine(libraryId);
            } catch (_) {}
          }
        }
      } catch (_) { /* intentionally silent */ }
      final deletedName = (studentData['name'] ?? 'Student').toString();
      final deletedPhone = (studentData['phone'] ?? '').toString();
      final deletedMemberNo = (studentData['membershipNumber'] ?? '').toString();
      AuditLogger().log(
        action: AuditAction.deleted,
        entityType: AuditEntity.student,
        libraryId: libraryId,
        entityId: studentId,
        entityName: deletedName,
        summary: 'Moved $deletedName'
            '${deletedMemberNo.isNotEmpty ? " ($deletedMemberNo)" : ""}'
            '${seatId != null && seatId.isNotEmpty ? ", ${SeatHelper.formatDeskLabel(seatId: seatId)}" : ""} to Recycle Bin',
        details: {
          'studentName': deletedName,
          if (deletedPhone.isNotEmpty) 'phone': deletedPhone,
          if (deletedMemberNo.isNotEmpty) 'membershipNumber': deletedMemberNo,
          if (seatId != null && seatId.isNotEmpty) 'releasedSeat': seatId,
          'movedToRecycleBin': true,
        },
      ).ignore();
    } catch (e) {
      throw Exception('Failed to delete student.');
    }
  }

  Future<void> deactivateStudent(String libraryId, String studentId) async {
    try {
      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      final batch = _firestore.batch();

      // Deactivate student
      batch.update(studentRef, {
        'membershipStatus': 'inactive',
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Free assigned seat if any
      final snap = await studentRef.get();
      final data = snap.data();
      final seatId = data?['seatId'] as String?;
      final sectionId = data?['sectionId'] as String?;
      if (seatId != null && sectionId != null && seatId.isNotEmpty && sectionId.isNotEmpty) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);
        batch.update(seatRef, {
          'status': 'available',
          'isOccupied': false,
          'studentId': null,
          'studentName': null,
          'assignedAt': null,
          'vacatedAt': FieldValue.serverTimestamp(),
        });
        // Also clear seatId from student doc
        batch.update(studentRef, {'seatId': null, 'sectionId': null});
      }

      await batch.commit();
      if (seatId != null && seatId.isNotEmpty) {
        try {
          WaitingListPromotionService()
              .handleSeatReleaseCascade(
                libraryId: libraryId,
                seatId: seatId,
                sectionId: sectionId ?? '',
                seatLabel: seatId,
              )
              .ignore();
        } catch (_) {}
      }
    } catch (e) {
      throw Exception('Failed to deactivate student: $e');
    }
  }

  Future<void> archiveStudent(String libraryId, String studentId) async {
    try {
      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      final batch = _firestore.batch();
      final snap = await studentRef.get();
      final data = snap.data();
      final seatId = data?['seatId'] as String?;
      final sectionId = data?['sectionId'] as String?;

      if (seatId != null && sectionId != null && seatId.isNotEmpty && sectionId.isNotEmpty) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);
        batch.update(seatRef, {
          'status': 'available',
          'isOccupied': false,
          'studentId': null,
          'studentName': null,
          'updatedAt': FieldValue.serverTimestamp(),
        });
        batch.update(studentRef, {
          'membershipStatus': 'archived',
          'previousSeatId': seatId,
          'previousSectionId': sectionId,
          'seatId': null,
          'sectionId': null,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      } else {
        batch.update(studentRef, {
          'membershipStatus': 'archived',
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to archive student: $e');
    }
  }

  Future<void> restoreStudent(String libraryId, String studentId) async {
    try {
      final scopedRecycleRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.recycleBin)
          .doc(studentId);
      var recycleDoc = await scopedRecycleRef.get();
      if (!recycleDoc.exists) {
        // Fallback for legacy root-level recycle_bin records
        recycleDoc = await _firestore.collection(FirestorePaths.recycleBin).doc(studentId).get();
      }
      if (!recycleDoc.exists) throw Exception('Student not found in recycle bin.');

      final data = Map<String, dynamic>.from(recycleDoc.data()!);
      data.remove('deletedAt');
      data.remove('type');

      final targetSeatId = data['seatId'] as String?;
      final targetSectionId = data['sectionId'] as String?;
      final hasTargetSeat = targetSeatId != null &&
          targetSeatId.isNotEmpty &&
          targetSectionId != null &&
          targetSectionId.isNotEmpty;

      final seatRef = hasTargetSeat
          ? _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.sections)
              .doc(targetSectionId)
              .collection(FirestorePaths.seats)
              .doc(targetSeatId)
          : null;

      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      await _firestore.runTransaction((tx) async {
        if (seatRef != null) {
          final seatDoc = await tx.get(seatRef);
          if (!seatDoc.exists) {
            data['seatId'] = null;
            data['sectionId'] = null;
            data['seatLabel'] = null;
          } else {
            final sData = seatDoc.data() ?? {};
            final occupant = sData['studentId'] as String?;
            final status = sData['status'] as String? ?? 'available';
            if ((occupant != null && occupant.isNotEmpty && occupant != studentId) || status == 'occupied') {
              // Desk was reassigned while student was in recycle bin; restore as unassigned
              data['seatId'] = null;
              data['sectionId'] = null;
              data['seatLabel'] = null;
            } else {
              tx.update(seatRef, {
                'status': 'occupied',
                'studentId': studentId,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }
        }

        tx.set(studentRef, data);
        tx.delete(recycleDoc.reference);
      });
    } catch (e) {
      throw Exception('Failed to restore student.');
    }
  }

  Future<void> reactivateStudent(String libraryId, String studentId) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId)
          .update({'membershipStatus': 'active', 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Failed to reactivate student.');
    }
  }

  StudentModel _parseStudentDoc(DocumentSnapshot<Map<String, dynamic>> doc, String libraryId) {
    final data = doc.data() ?? {};
    final rawGovId = data['govIdNumber']?.toString() ?? '';
    final decryptedGovId = EncryptionService.safeDecryptGovId(rawGovId, libraryId);
    return StudentModel.fromJson({
      ...data,
      'id': doc.id,
      'govIdNumber': decryptedGovId,
    });
  }

  Stream<List<StudentModel>> getStudents(String libraryId) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => _parseStudentDoc(doc, libraryId)).toList());
  }

  Future<StudentModel?> getStudentById(String libraryId, String studentId) async {
    try {
      final doc = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId)
          .get();
          
      if (doc.exists) {
        return _parseStudentDoc(doc, libraryId);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch student details.');
    }
  }

  Future<List<StudentModel>> searchStudents(String libraryId, String query) async {
    try {
      final snapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .get();
          
      final q = query.toLowerCase();
      return snapshot.docs
          .map((doc) => _parseStudentDoc(doc, libraryId))
          .where((student) => 
              student.name.toLowerCase().contains(q) || 
              student.phone.contains(q) || 
              student.govIdNumber.toLowerCase().contains(q))
          .toList();
    } catch (e) {
      throw Exception('Failed to search students.');
    }
  }

  Stream<List<StudentModel>> getStudentsByStatus(String libraryId, String status) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .where('membershipStatus', isEqualTo: status)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => _parseStudentDoc(doc, libraryId)).toList());
  }

  Future<List<StudentModel>> getExpiringStudents(String libraryId, int daysAhead) async {
    try {
      final targetDate = DateTime.now().add(Duration(days: daysAhead));
      final snapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .where('planEndDate', isLessThanOrEqualTo: Timestamp.fromDate(targetDate))
          .where('membershipStatus', isEqualTo: 'active')
          .get();
          
      return snapshot.docs.map((doc) => _parseStudentDoc(doc, libraryId)).toList();
    } catch (e) {
      if (kDebugMode) debugPrint('getExpiringStudents query error: $e, using local filter fallback');
      try {
        final allSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .get();
        final now = DateTime.now();
        final targetDate = now.add(Duration(days: daysAhead));
        return allSnap.docs
            .map((doc) => _parseStudentDoc(doc, libraryId))
            .where((s) =>
                (s.membershipStatus == MembershipStatus.active || s.membershipStatus == MembershipStatus.grace) &&
                s.planEndDate != null &&
                s.planEndDate!.isBefore(targetDate))
            .toList();
      } catch (_) {
        return [];
      }
    }
  }

  Future<bool> checkDuplicatePhone(String libraryId, String phone) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .where('phone', isEqualTo: phone)
        .limit(1)
        .get();
    return snapshot.docs.isNotEmpty;
  }

  Future<bool> checkDuplicateGovId(String libraryId, String govIdNumber) async {
    final clean = govIdNumber.trim();
    if (clean.isEmpty) return false;
    final hash = sha256.convert(utf8.encode(clean)).toString();

    final hashSnap = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .where('govIdHash', isEqualTo: hash)
        .limit(1)
        .get();
    if (hashSnap.docs.isNotEmpty) return true;

    final legacySnap = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.students)
        .where('govIdNumber', isEqualTo: clean)
        .limit(1)
        .get();
    return legacySnap.docs.isNotEmpty;
  }

  Future<void> changeSeat(String libraryId, String studentId, String newSeatId) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId)
          .update({'seatId': newSeatId, 'updatedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Failed to change seat.');
    }
  }

  Future<void> changePlan(String libraryId, String studentId, String planId, DateTime startDate, {DateTime? endDate}) async {
    try {
      final update = <String, dynamic>{
        'planId': planId,
        'planStartDate': Timestamp.fromDate(startDate),
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (endDate != null) {
        update['planEndDate'] = Timestamp.fromDate(endDate);
      }
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId)
          .update(update);
    } catch (e) {
      throw Exception('Failed to change plan.');
    }
  }

  Future<int> getStudentCount(String libraryId) async {
    try {
      final aggregateQuery = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .count()
          .get();
      return aggregateQuery.count ?? 0;
    } catch (e) {
      return 0;
    }
  }

  Future<void> bulkDelete(String libraryId, List<String> studentIds) async {
    try {
      const chunkSize = 150; // Each student uses up to 3 writes (recycle_bin + seat + delete)
      final now = DateTime.now();
      final currentUser = FirebaseAuth.instance.currentUser;

      for (int i = 0; i < studentIds.length; i += chunkSize) {
        final end = (i + chunkSize < studentIds.length) ? i + chunkSize : studentIds.length;
        final chunk = studentIds.sublist(i, end);
        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .doc(id);

          final docSnap = await ref.get();
          if (docSnap.exists) {
            final studentData = docSnap.data() ?? {};
            final binPayload = {
              ...studentData,
              'id': id,
              'deletedAt': FieldValue.serverTimestamp(),
              'expiresAt': Timestamp.fromDate(now.add(const Duration(days: 30))),
              'type': 'student',
              'libraryId': libraryId,
              'deletedBy': currentUser?.email ?? currentUser?.uid ?? 'system',
              'displayName': studentData['name'] ?? 'Student',
            };

            final libBinRef = _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection('recycle_bin')
                .doc(id);
            batch.set(libBinRef, binPayload);

            // Free seat if occupied
            final seatId = studentData['seatId'] as String?;
            final sectionId = studentData['sectionId'] as String?;
            if (seatId != null && seatId.isNotEmpty && sectionId != null && sectionId.isNotEmpty) {
              final seatRef = _firestore
                  .collection(FirestorePaths.libraries)
                  .doc(libraryId)
                  .collection(FirestorePaths.sections)
                  .doc(sectionId)
                  .collection(FirestorePaths.seats)
                  .doc(seatId);
              batch.update(seatRef, {
                'status': 'available',
                'isOccupied': false,
                'studentId': null,
                'studentName': null,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }
          batch.delete(ref);
        }
        await batch.commit();
      }
    } catch (e) {
      throw Exception('Failed to delete students in bulk: $e');
    }
  }

  /// Bulk changes membership status (active, inactive, archived) and optionally releases occupied seats.
  Future<void> bulkChangeStatus(
    String libraryId,
    List<String> studentIds,
    MembershipStatus newStatus, {
    bool releaseSeats = false,
  }) async {
    try {
      const chunkSize = 200;
      for (int i = 0; i < studentIds.length; i += chunkSize) {
        final end = (i + chunkSize < studentIds.length) ? i + chunkSize : studentIds.length;
        final chunk = studentIds.sublist(i, end);
        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .doc(id);

          final updates = <String, dynamic>{
            'membershipStatus': newStatus.name,
            'updatedAt': FieldValue.serverTimestamp(),
          };

          if (releaseSeats) {
            final snap = await ref.get();
            final data = snap.data();
            final seatId = data?['seatId'] as String?;
            final sectionId = data?['sectionId'] as String?;
            if (seatId != null && seatId.isNotEmpty && sectionId != null && sectionId.isNotEmpty) {
              final seatRef = _firestore
                  .collection(FirestorePaths.libraries)
                  .doc(libraryId)
                  .collection(FirestorePaths.sections)
                  .doc(sectionId)
                  .collection(FirestorePaths.seats)
                  .doc(seatId);
              batch.update(seatRef, {
                'status': 'available',
                'isOccupied': false,
                'studentId': null,
                'studentName': null,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
            updates['seatId'] = null;
            updates['seatLabel'] = null;
            updates['sectionId'] = null;
          }

          batch.update(ref, updates);
        }
        await batch.commit();
      }
    } catch (e) {
      throw Exception('Failed to update status in bulk: $e');
    }
  }

  /// Bulk extends planEndDate by [extraDays] for selected students.
  Future<void> bulkExtendValidity(
    String libraryId,
    List<String> studentIds,
    int extraDays,
  ) async {
    try {
      const chunkSize = 200;
      final now = DateTime.now();
      for (int i = 0; i < studentIds.length; i += chunkSize) {
        final end = (i + chunkSize < studentIds.length) ? i + chunkSize : studentIds.length;
        final chunk = studentIds.sublist(i, end);
        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .doc(id);
          final snap = await ref.get();
          final data = snap.data() ?? {};
          final currentEnd = StudentModel.parseDateStatic(data['planEndDate']) ?? now;
          final baseDate = currentEnd.isBefore(now) ? now : currentEnd;
          final newEnd = baseDate.add(Duration(days: extraDays));
          batch.update(ref, {
            'planEndDate': Timestamp.fromDate(newEnd),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
        await batch.commit();
      }
    } catch (e) {
      throw Exception('Failed to extend validity in bulk: $e');
    }
  }

  /// Bulk releases occupied seats for selected students without deleting their profiles.
  Future<void> bulkReleaseSeats(String libraryId, List<String> studentIds) async {
    try {
      const chunkSize = 200;
      for (int i = 0; i < studentIds.length; i += chunkSize) {
        final end = (i + chunkSize < studentIds.length) ? i + chunkSize : studentIds.length;
        final chunk = studentIds.sublist(i, end);
        final batch = _firestore.batch();

        for (final id in chunk) {
          final ref = _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .doc(id);
          final snap = await ref.get();
          final data = snap.data() ?? {};
          final seatId = data['seatId'] as String?;
          final sectionId = data['sectionId'] as String?;
          if (seatId != null && seatId.isNotEmpty && sectionId != null && sectionId.isNotEmpty) {
            final seatRef = _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection(FirestorePaths.sections)
                .doc(sectionId)
                .collection(FirestorePaths.seats)
                .doc(seatId);
            batch.update(seatRef, {
              'status': 'available',
              'isOccupied': false,
              'studentId': null,
              'studentName': null,
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
          batch.update(ref, {
            'seatId': null,
            'seatLabel': null,
            'sectionId': null,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
        await batch.commit();
      }
    } catch (e) {
      throw Exception('Failed to release seats in bulk: $e');
    }
  }

  Future<void> bulkChangePlan(String libraryId, List<String> studentIds, String planId) async {
    try {
      final batch = _firestore.batch();
      for (final id in studentIds) {
        final ref = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .doc(id);
        batch.update(ref, {'planId': planId, 'updatedAt': FieldValue.serverTimestamp()});
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to change plans in bulk.');
    }
  }

  /// Bulk updates admission date (and optionally plan cycle start date) for existing students.
  Future<void> bulkUpdateAdmissionDate(
    String libraryId,
    List<String> studentIds,
    DateTime newAdmissionDate, {
    bool updatePlanStartDate = false,
  }) async {
    try {
      const chunkSize = 400;
      for (int i = 0; i < studentIds.length; i += chunkSize) {
        final end = (i + chunkSize < studentIds.length) ? i + chunkSize : studentIds.length;
        final chunk = studentIds.sublist(i, end);
        final batch = _firestore.batch();
        for (final id in chunk) {
          final ref = _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .doc(id);

          final updatePayload = <String, dynamic>{
            'admissionDate': Timestamp.fromDate(newAdmissionDate),
            'updatedAt': FieldValue.serverTimestamp(),
          };
          if (updatePlanStartDate) {
            updatePayload['planStartDate'] = Timestamp.fromDate(newAdmissionDate);
          }
          batch.update(ref, updatePayload);
        }
        await batch.commit();
      }
    } catch (e) {
      throw Exception('Failed to update admission dates in bulk: $e');
    }
  }

  /// Evaluates active & grace memberships, transitions expired plans, and releases seats.
  Future<void> checkAndExpireMemberships(String libraryId) async {
    try {
      // Load live grace_period settings from Firestore (never hardcode 3 days)
      Map<String, dynamic>? graceSettings;
      try {
        final graceSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection('settings')
            .doc('grace_period')
            .get();
        graceSettings = graceSnap.data();
      } catch (_) {}

      // Direct call to client-side automation engine
      final snapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .where('membershipStatus', whereIn: ['active', 'grace'])
          .get();

      final now = DateTime.now();
      final batch = _firestore.batch();
      bool hasUpdates = false;

      for (final doc in snapshot.docs) {
        final data = doc.data();
        final planEndRaw = data['planEndDate'];
        if (planEndRaw == null) continue;

        DateTime? planEnd;
        if (planEndRaw is Timestamp) {
          planEnd = planEndRaw.toDate();
        } else if (planEndRaw is String) {
          planEnd = DateTime.tryParse(planEndRaw);
        }

        if (planEnd == null) continue;

        final effectiveGraceDays = AppDateUtils.resolveGraceDays(
          graceSettings,
          planId: data['planId'] as String?,
        );
        final DateTime graceEnd = effectiveGraceDays > 0
            ? planEnd.add(Duration(days: effectiveGraceDays))
            : (() {
                final graceEndRaw = data['graceEndDate'];
                if (graceEndRaw is Timestamp) return graceEndRaw.toDate();
                if (graceEndRaw is String) {
                  return DateTime.tryParse(graceEndRaw) ?? planEnd!;
                }
                return planEnd!;
              })();

        final currentStatus = data['membershipStatus'] as String? ?? 'active';

        if (now.isAfter(graceEnd)) {
          final seatId = data['seatId'] as String?;
          final sectionId = data['sectionId'] as String?;

          // Release seat if assigned
          if (seatId != null && seatId.isNotEmpty && sectionId != null && sectionId.isNotEmpty) {
            final seatRef = _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection('sections')
                .doc(sectionId)
                .collection('seats')
                .doc(seatId);

            batch.update(seatRef, {
              'status': 'available',
              'studentId': null,
            });
          }

          batch.update(doc.reference, {
            'membershipStatus': 'expired',
            'seatId': null,
            'sectionId': null,
            'updatedAt': FieldValue.serverTimestamp(),
          });
          hasUpdates = true;
        } else if (now.isAfter(planEnd) && currentStatus == 'active') {
          batch.update(doc.reference, {
            'membershipStatus': 'grace',
            'updatedAt': FieldValue.serverTimestamp(),
          });
          hasUpdates = true;
        }
      }

      if (hasUpdates) {
        await batch.commit();
      }
    } catch (_) { /* intentionally silent */ }
  }

  Future<void> blockStudent(
    String libraryId,
    String studentId, {
    required String reason,
  }) async {
    final batch = _firestore.batch();
    final studentRef = _firestore
        .collection('libraries').doc(libraryId)
        .collection('students').doc(studentId);
    batch.update(studentRef, {
      'membershipStatus': 'blocked',
      'blockedReason': reason,
      'blockedAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    String studentName = 'Student';
    try {
      final snap = await studentRef.get();
      studentName = (snap.data()?['name'] ?? 'Student').toString();
    } catch (_) {}
    await batch.commit();
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: AuditEntity.student,
      libraryId: libraryId,
      entityId: studentId,
      entityName: studentName,
      reason: reason,
      summary: 'Blocked student $studentName',
      changes: const {
        'membershipStatus': {'from': 'active', 'to': 'blocked'},
      },
      details: {'studentName': studentName, 'blocked': true, 'reason': reason},
    ).ignore();
  }

  Future<void> unblockStudent(String libraryId, String studentId) async {
    final studentRef = _firestore
        .collection('libraries').doc(libraryId)
        .collection('students').doc(studentId);
    String studentName = 'Student';
    try {
      final snap = await studentRef.get();
      studentName = (snap.data()?['name'] ?? 'Student').toString();
    } catch (_) {}
    await studentRef.update({
      'membershipStatus': 'active',
      'blockedReason': FieldValue.delete(),
      'blockedAt': FieldValue.delete(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    AuditLogger().log(
      action: AuditAction.updated,
      entityType: AuditEntity.student,
      libraryId: libraryId,
      entityId: studentId,
      entityName: studentName,
      summary: 'Unblocked student $studentName',
      changes: const {
        'membershipStatus': {'from': 'blocked', 'to': 'active'},
      },
      details: {'studentName': studentName, 'unblocked': true},
    ).ignore();
  }
}
