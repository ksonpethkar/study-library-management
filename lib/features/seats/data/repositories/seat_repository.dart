import '../../../../core/security/audit_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_paths.dart';

import 'package:study_library/models/section_model.dart';
import 'package:study_library/models/seat_model.dart';
import '../../../../core/utils/seat_helper.dart';
import 'package:study_library/services/app_notification_service.dart';

class SeatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // CRUD for sections
  Future<void> createSection({
    required String libraryId,
    required SectionModel section,
    SeatNamingStyle namingStyle = SeatNamingStyle.alphanumeric,
    int startNumber = 1,
    String customPrefix = 'CAB',
    int? totalSeats,
  }) async {
    try {
      final nameCheck = section.name.trim().toLowerCase();
      final existingSections = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();
      for (final doc in existingSections.docs) {
        if ((doc.data()['name'] ?? '').toString().trim().toLowerCase() ==
            nameCheck) {
          throw Exception("A section with this name already exists.");
        }
      }

      final batch = _firestore.batch();

      // Auto-generate ID if empty
      final sectionRef = section.id.isEmpty
          ? _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection(FirestorePaths.sections)
                .doc()
          : _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection(FirestorePaths.sections)
                .doc(section.id);

      final sectionId = sectionRef.id;
      final limit = totalSeats ?? (section.rows * section.cols);
      final newSection = section.copyWith(
        id: sectionId,
        libraryId: libraryId,
        totalSeats: limit,
      );
      batch.set(sectionRef, newSection.toJson());

      // Auto-generate seat documents based on layout and exact totalSeats
      int count = 0;

      outerLoop:
      for (int r = 0; r < section.rows; r++) {
        for (int c = 0; c < section.cols; c++) {
          if (count >= limit) break outerLoop;

          final seatId = '${sectionId}_r${r}_c$c';
          final seatRef = sectionRef
              .collection(FirestorePaths.seats)
              .doc(seatId);

          String label;
          switch (namingStyle) {
            case SeatNamingStyle.alphanumeric:
              label = '${SeatHelper.rowLetter(r)}${c + 1}'; // A1, A2, ... Z1, AA1
              break;
            case SeatNamingStyle.numeric:
              label = '${startNumber + count}'; // Continuous: 1, 2, 3...
              break;
            case SeatNamingStyle.customPrefix:
              final idx = count + 1;
              final p = customPrefix.trim().isNotEmpty
                  ? customPrefix.trim().toUpperCase()
                  : 'CAB';
              label = '$p-${idx.toString().padLeft(2, '0')}'; // CAB-01, CAB-02
              break;
            case SeatNamingStyle.sectionPrefixAlphanumeric:
              final sCode = section.name.isNotEmpty
                  ? section.name.trim().substring(0, 1).toUpperCase()
                  : 'S';
              label =
                  '$sCode-${SeatHelper.rowLetter(r)}${c + 1}'; // S-A1, S-A2, ... S-AA1
              break;
          }

          final seat = SeatModel(
            id: seatId,
            sectionId: sectionId,
            label: label,
            row: r,
            col: c,
            status: SeatStatus.available,
            genderRestriction: GenderRestriction.any,
          );

          batch.set(seatRef, seat.toJson());
          count++;
        }
      }

      await batch.commit();
    } catch (e) {
      throw Exception('Failed to create section: $e');
    }
  }

  Future<void> updateSection({
    required String libraryId,
    required SectionModel section,
  }) async {
    try {
      final nameCheck = section.name.trim().toLowerCase();
      final existingSections = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();
      for (final doc in existingSections.docs) {
        if (doc.id != section.id &&
            (doc.data()['name'] ?? '').toString().trim().toLowerCase() ==
                nameCheck) {
          throw Exception("A section with this name already exists.");
        }
      }

      final sectionRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(section.id);

      await sectionRef.update(section.toJson());
    } on Exception {
      rethrow;
    } catch (e) {
      throw Exception('Failed to update section. Please try again.');
    }
  }

  Future<int> appendSeatsToSection({
    required String libraryId,
    required String sectionId,
    required int additionalCount,
    GenderRestriction genderRestriction = GenderRestriction.any,
  }) async {
    try {
      final existingSeats = await getSeatsOnce(libraryId, sectionId);
      final sectionDoc = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .get();

      if (!sectionDoc.exists) throw Exception("Section not found.");

      int maxNumber = 0;
      for (final s in existingSeats) {
        final digits = s.label.replaceAll(RegExp(r'[^0-9]'), '');
        final parsed = int.tryParse(digits);
        if (parsed != null && parsed > maxNumber) {
          maxNumber = parsed;
        }
      }
      if (maxNumber == 0) maxNumber = existingSeats.length;

      final batch = _firestore.batch();
      final sectionRef = sectionDoc.reference;

      for (int i = 0; i < additionalCount; i++) {
        final seatNum = maxNumber + i + 1;
        final seatId = '${sectionId}_seat_$seatNum';
        final seatRef = sectionRef.collection(FirestorePaths.seats).doc(seatId);

        final newSeat = SeatModel(
          id: seatId,
          sectionId: sectionId,
          label: '$seatNum',
          row: (existingSeats.length + i) ~/ 10,
          col: (existingSeats.length + i) % 10,
          status: SeatStatus.available,
          genderRestriction: genderRestriction,
        );

        batch.set(seatRef, newSeat.toJson());
      }

      final totalNewCount = existingSeats.length + additionalCount;
      batch.update(sectionRef, {
        'rows': (totalNewCount / 10).ceil().clamp(1, 100),
        'cols': 10,
        'totalSeats': totalNewCount,
        'capacity': totalNewCount,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await batch.commit();
      return totalNewCount;
    } catch (e) {
      throw Exception('Failed to add more seats: $e');
    }
  }

  Future<void> deleteSection(String libraryId, String sectionId) async {
    try {
      // Check for occupied seats first
      final occupiedSnapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .where('status', isEqualTo: SeatStatus.occupied.name)
          .limit(1)
          .get();

      if (occupiedSnapshot.docs.isNotEmpty) {
        throw Exception(
          'Cannot delete section. There are occupied seats. Please transfer students first.',
        );
      }

      // Fetch the section document
      final sectionRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId);
      final sectionDoc = await sectionRef.get();

      if (!sectionDoc.exists) return;

      // Fetch all child seats to delete them
      final seatsSnapshot = await sectionRef
          .collection(FirestorePaths.seats)
          .get();

      final batch = _firestore.batch();

      // Soft delete -> move to library-scoped recycle bin
      final recycleBinRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.recycleBin)
          .doc(sectionId);

      batch.set(recycleBinRef, {
        if (sectionDoc.data() != null) ...sectionDoc.data()!,
        'deletedAt': FieldValue.serverTimestamp(),
        'type': 'section',
        'libraryId': libraryId,
      });

      // Delete all child seats
      for (final sDoc in seatsSnapshot.docs) {
        batch.delete(sDoc.reference);
      }

      // Delete section document
      batch.delete(sectionRef);
      await batch.commit();
    } catch (e) {
      debugPrint('Error deleting section: $e');
      throw Exception(
        e.toString().contains('Cannot delete')
            ? e.toString().replaceAll('Exception: ', '')
            : 'Failed to delete section: ${e.toString().replaceAll("Exception: ", "")}',
      );
    }
  }

  Future<void> duplicateSection({
    required String libraryId,
    required String sourceSectionId,
    required String newSectionName,
  }) async {
    try {
      final sourceSectionDoc = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sourceSectionId)
          .get();

      if (!sourceSectionDoc.exists) {
        throw Exception('Source section not found.');
      }

      final sourceSection = SectionModel.fromJson({
        ...sourceSectionDoc.data()!,
        'id': sourceSectionDoc.id,
      });

      final newSection = sourceSection.copyWith(
        id: _firestore.collection(FirestorePaths.sections).doc().id,
        name: newSectionName,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await createSection(libraryId: libraryId, section: newSection);
    } catch (e) {
      throw Exception('Failed to duplicate section. Please try again.');
    }
  }

  Future<void> toggleSectionActive(
    String libraryId,
    String sectionId,
    bool isActive,
  ) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .update({'isActive': isActive});
    } catch (e) {
      throw Exception('Failed to change section status.');
    }
  }

  // CRUD for seats
  Future<void> updateSeat(
    String libraryId,
    String sectionId,
    SeatModel seat,
  ) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seat.id)
          .update(seat.toJson());
    } catch (e) {
      throw Exception('Failed to update seat.');
    }
  }

  /// Shared payload for releasing/clearing stale occupancy & soft-lock fields on a desk.
  Map<String, dynamic> _clearSeatOccupancyFields({bool markVacated = false}) {
    return {
      'studentId': null,
      'studentName': FieldValue.delete(),
      'assignedAt': FieldValue.delete(),
      if (markVacated) 'vacatedAt': FieldValue.serverTimestamp(),
      'reservationType': FieldValue.delete(),
      'reservedCandidateId': FieldValue.delete(),
      'reservedCandidateName': FieldValue.delete(),
      'reservationExpiresAt': FieldValue.delete(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  /// Resolves a seat document under nested `sections/{sectionId}/seats/{seatId}`.
  Future<({String sectionId, Map<String, dynamic> data})?> findSeatInLibrary(
    String libraryId,
    String seatId, {
    String? preferredSectionId,
  }) async {
    if (libraryId.isEmpty || seatId.isEmpty) return null;
    try {
      if (preferredSectionId != null && preferredSectionId.isNotEmpty) {
        final directSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(preferredSectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId)
            .get();
        if (directSnap.exists && directSnap.data() != null) {
          return (sectionId: preferredSectionId, data: directSnap.data()!);
        }
      }

      final sectionsSnap = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();
      for (final secDoc in sectionsSnap.docs) {
        if (secDoc.id == preferredSectionId) continue;
        final seatSnap = await secDoc.reference.collection(FirestorePaths.seats).doc(seatId).get();
        if (seatSnap.exists && seatSnap.data() != null) {
          return (sectionId: secDoc.id, data: seatSnap.data()!);
        }
      }
    } catch (_) {}
    return null;
  }

  Future<void> updateSeatStatus(
    String libraryId,
    String sectionId,
    String seatId,
    SeatStatus status,
  ) async {
    try {
      final updates = <String, dynamic>{
        'status': status.name,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (status == SeatStatus.available || status == SeatStatus.maintenance) {
        updates.addAll(_clearSeatOccupancyFields(markVacated: status == SeatStatus.available));
      }
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId)
          .update(updates);
    } catch (e) {
      throw Exception('Failed to update seat status.');
    }
  }

  Future<void> updateSeatLabel(
    String libraryId,
    String sectionId,
    String seatId,
    String newLabel,
  ) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId)
          .update({
            'label': newLabel.trim(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      throw Exception('Failed to rename seat.');
    }
  }

  Future<void> assignGender(
    String libraryId,
    String sectionId,
    String seatId,
    GenderRestriction gender,
  ) async {
    try {
      await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId)
          .update({
            'genderRestriction': gender.name,
            'updatedAt': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      throw Exception('Failed to assign gender to seat.');
    }
  }

  Future<void> assignStudent(
    String libraryId,
    String sectionId,
    String seatId,
    String studentId, {
    String? studentUserId,
    bool overrideSoftLock = true,
  }) async {
    try {
      // 1. Sweep any previously occupied seats for this student across all sections
      final oldSeatRefs = <DocumentReference>[];
      final sectionsSnap = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();

      for (final sec in sectionsSnap.docs) {
        final occupiedSeats = await sec.reference
            .collection(FirestorePaths.seats)
            .where('studentId', isEqualTo: studentId)
            .get();

        for (final oldSeat in occupiedSeats.docs) {
          if (oldSeat.id != seatId) {
            oldSeatRefs.add(oldSeat.reference);
          }
        }
      }

      // 1b. Sweep any existing student records pointing to this same seatId (prevent double-binding)
      final staleStudentRefs = <DocumentReference>[];
      try {
        final duplicateStudentsSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.students)
            .where('seatId', isEqualTo: seatId)
            .get();

        for (final sDoc in duplicateStudentsSnap.docs) {
          if (sDoc.id != studentId) {
            staleStudentRefs.add(sDoc.reference);
          }
        }
      } catch (_) {}

      final targetSeatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId);

      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      String? resolvedUserId = studentUserId;
      if (resolvedUserId == null || resolvedUserId.isEmpty) {
        try {
          final sSnap = await studentRef.get();
          if (sSnap.exists) {
            resolvedUserId = (sSnap.data()?['userId'] as String?)?.trim();
          }
        } catch (_) {}
      }

      String assignedLabel = seatId;

      // 2. Atomic Firestore Transaction for collision prevention
      await _firestore.runTransaction((tx) async {
        // READS FIRST
        final targetSeatSnap = await tx.get(targetSeatRef);
        if (!targetSeatSnap.exists) {
          throw Exception('Target seat does not exist.');
        }

        await tx.get(studentRef);

        final targetData = targetSeatSnap.data() ?? {};
        final currentOccupant = targetData['studentId'] as String?;
        final currentStatus = targetData['status'] as String?;
        final resExpiresRaw = targetData['reservationExpiresAt'];
        DateTime? resExpires;
        if (resExpiresRaw is Timestamp) {
          resExpires = resExpiresRaw.toDate();
        } else if (resExpiresRaw is String) {
          resExpires = DateTime.tryParse(resExpiresRaw);
        }

        final isSoftLockActive = currentStatus == SeatStatus.reserved.name &&
            resExpires != null &&
            resExpires.isAfter(DateTime.now());

        final isSameStudent = currentOccupant == studentId ||
            (resolvedUserId != null && resolvedUserId.isNotEmpty && currentOccupant == resolvedUserId);

        // Strict Occupancy Invariant: Never allow double-booking on an active occupied desk
        if (currentStatus == SeatStatus.occupied.name &&
            currentOccupant != null &&
            currentOccupant.isNotEmpty &&
            !isSameStudent) {
          bool isOccupantActive = false;
          String occupantName = 'another student';
          DocumentReference? occRef;
          try {
            occRef = _firestore
                .collection(FirestorePaths.libraries)
                .doc(libraryId)
                .collection(FirestorePaths.students)
                .doc(currentOccupant);
            final occSnap = await tx.get(occRef);
            if (occSnap.exists) {
              final occData = (occSnap.data() is Map<String, dynamic>)
                  ? (occSnap.data() as Map<String, dynamic>)
                  : <String, dynamic>{};
              final occStatus = (occData['membershipStatus'] as String?)?.toLowerCase();
              final occSeatId = (occData['seatId'] ?? '').toString();
              final occUid = (occData['userId'] ?? '').toString().trim();
              occupantName = (occData['name'] ?? 'another student').toString();

              final isActuallyInactive = occStatus == 'archived' ||
                  occStatus == 'deleted' ||
                  occStatus == 'inactive' ||
                  occStatus == 'expired';
              final isMovedToOtherSeat = occSeatId.isNotEmpty && occSeatId != seatId;
              final isSamePerson = (resolvedUserId != null && resolvedUserId.isNotEmpty && occUid == resolvedUserId);

              if (!isActuallyInactive && !isMovedToOtherSeat && !isSamePerson) {
                isOccupantActive = true;
              }
            }
          } catch (_) {
            isOccupantActive = false;
          }

          if (isOccupantActive) {
            final readableSeat = SeatHelper.formatSeatNumberOnly(seatId: seatId, rawLabel: targetData['label']?.toString());
            throw Exception('Desk #$readableSeat is already assigned to active student "$occupantName". A desk cannot be assigned to two students simultaneously.');
          } else if (occRef != null) {
            // Previous occupant is inactive or vacated: clear their stale student pointer atomically
            if (!staleStudentRefs.any((r) => r.path == occRef!.path)) {
              staleStudentRefs.add(occRef);
            }
          }
        }

        final reservedCandidateId = targetData['reservedCandidateId'] as String?;
        final isReservedForThisStudent = reservedCandidateId != null &&
            (reservedCandidateId == studentId ||
                (resolvedUserId != null && resolvedUserId.isNotEmpty && reservedCandidateId == resolvedUserId));

        // Soft-lock hold only applies to temporary cart reservations
        if (isSoftLockActive && reservedCandidateId != null && !isReservedForThisStudent && !overrideSoftLock) {
          throw Exception('Seat is temporarily held for another applicant (5-minute reservation).');
        }

        final seatLabel = targetData['label'] ?? targetData['seatNumber']?.toString() ?? seatId;
        assignedLabel = seatLabel.toString();

        // WRITES
        // Release previous seats of this student if any
        for (final oldRef in oldSeatRefs) {
          tx.update(oldRef, {
            'status': SeatStatus.available.name,
            'studentId': null,
            'studentName': FieldValue.delete(),
            'assignedAt': FieldValue.delete(),
            'vacatedAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }

        // Release stale seatId pointers from any other students
        for (final staleRef in staleStudentRefs) {
          tx.update(staleRef, {
            'seatId': FieldValue.delete(),
            'seatNumber': FieldValue.delete(),
            'seatLabel': FieldValue.delete(),
            'assignedSeat': FieldValue.delete(),
            'seat': FieldValue.delete(),
            'sectionId': FieldValue.delete(),
            'sectionName': FieldValue.delete(),
            'previousSeatId': seatId,
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }

        // Occupy target seat and purge any stale PII or reservation fields
        tx.update(targetSeatRef, {
          'status': SeatStatus.occupied.name,
          'studentId': studentId,
          'studentName': FieldValue.delete(),
          'assignedAt': FieldValue.serverTimestamp(),
          'vacatedAt': FieldValue.delete(),
          'reservationType': FieldValue.delete(),
          'reservedCandidateId': FieldValue.delete(),
          'reservedCandidateName': FieldValue.delete(),
          'reservationExpiresAt': FieldValue.delete(),
          'updatedAt': FieldValue.serverTimestamp(),
        });

        // Update student document with current seat and section
        tx.update(studentRef, {
          'seatId': seatId,
          'sectionId': sectionId,
          'seatLabel': seatLabel,
          'previousSeatId': seatId,
          'previousSectionId': sectionId,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });

      // Dispatch push / in-app notification to the assigned student
      AppNotificationService.sendNotification(
        libraryId: libraryId,
        targetUserId: studentId,
        targetRole: 'student',
        title: 'Desk Allocated 🪑',
        body: 'You have been assigned to Seat #$assignedLabel.',
        type: 'seat',
      ).ignore();

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        entityId: seatId,
        entityName: 'Seat #$seatId',
        details: {
          'seatId': seatId,
          'sectionId': sectionId,
          'studentId': studentId,
          'operation': 'Seat Assigned (Atomic Transaction)',
        },
      ).ignore();
    } catch (e) {
      debugPrint('Failed to assign student to seat: $e');
      final msg = e.toString().replaceAll('Exception: ', '');
      throw Exception(msg.isNotEmpty ? msg : 'Failed to assign student to seat.');
    }
  }

  Future<void> unassignStudent({
    required String libraryId,
    required String sectionId,
    required String seatId,
    required String studentId,
  }) async {
    try {
      final seatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId);

      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      await _firestore.runTransaction((tx) async {
        final seatSnap = await tx.get(seatRef);
        if (seatSnap.exists) {
          final seatData = seatSnap.data() ?? {};
          final currentOccupant = seatData['studentId'] as String?;
          // Only vacate the seat if it is still held by this student (or already empty)
          if (currentOccupant == null || currentOccupant.isEmpty || currentOccupant == studentId) {
            tx.update(seatRef, {
              'status': SeatStatus.available.name,
              'studentId': null,
              'studentName': FieldValue.delete(),
              'assignedAt': FieldValue.delete(),
              'vacatedAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
        }

        if (studentId.isNotEmpty) {
          final studentSnap = await tx.get(studentRef);
          if (studentSnap.exists) {
            tx.update(studentRef, {
              'seatId': null,
              'seatNumber': FieldValue.delete(),
              'seatLabel': FieldValue.delete(),
              'assignedSeat': FieldValue.delete(),
              'seat': FieldValue.delete(),
              'sectionId': null,
              'sectionName': FieldValue.delete(),
              'previousSeatId': seatId,
              'previousSectionId': sectionId,
              'updatedAt': FieldValue.serverTimestamp(),
            });
          }
        }
      });

      // Dispatch in-app notification to student
      if (studentId.isNotEmpty) {
        final formattedDesk = SeatHelper.formatSeatLabel(seatId: seatId);
        AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: 'Desk De-allocated 🪑',
          body: 'Your assigned $formattedDesk has been unassigned by the counter. Please visit reception or choose a new desk.',
          type: 'seat',
          targetRole: 'student',
          targetUserId: studentId,
          actionRoute: '/student/home',
          metadata: {
            'studentId': studentId,
            'previousSeatId': seatId,
            'previousSectionId': sectionId,
            'action': 'unassigned',
          },
        ).ignore();
      }

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        entityId: seatId,
        entityName: 'Seat #$seatId',
        details: {
          'seatId': seatId,
          'sectionId': sectionId,
          'studentId': studentId,
          'operation': 'Seat Vacated / Unassigned',
        },
      ).ignore();
    } catch (e) {
      debugPrint('Failed to unassign student from seat: $e');
      throw Exception('Failed to unassign student.');
    }
  }

  Future<void> transferStudent(
    String libraryId,
    String fromSectionId,
    String fromSeatId,
    String toSectionId,
    String toSeatId,
    String studentId,
  ) async {
    try {
      final fromSeatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(fromSectionId)
          .collection(FirestorePaths.seats)
          .doc(fromSeatId);

      final toSeatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(toSectionId)
          .collection(FirestorePaths.seats)
          .doc(toSeatId);

      final studentRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentId);

      String changedToLabel = toSeatId;

      await _firestore.runTransaction((tx) async {
        // READS FIRST
        final fromSeatSnap = await tx.get(fromSeatRef);
        final toSeatSnap = await tx.get(toSeatRef);
        final studentSnap = await tx.get(studentRef);
        if (!toSeatSnap.exists) {
          throw Exception('Destination seat does not exist.');
        }

        final studentData = studentSnap.data() ?? {};
        final resolvedUserId = (studentData['userId'] as String?)?.trim();

        final toData = toSeatSnap.data() ?? {};
        final currentOccupant = toData['studentId'] as String?;
        final currentStatus = toData['status'] as String?;
        final resExpiresRaw = toData['reservationExpiresAt'];
        DateTime? resExpires;
        if (resExpiresRaw is Timestamp) {
          resExpires = resExpiresRaw.toDate();
        } else if (resExpiresRaw is String) {
          resExpires = DateTime.tryParse(resExpiresRaw);
        }

        if (currentStatus == SeatStatus.maintenance.name) {
          throw Exception('Destination seat is under maintenance.');
        }

        final isSoftLockActive = currentStatus == SeatStatus.reserved.name &&
            (resExpires == null || resExpires.isAfter(DateTime.now()));
        final reservedCandidateId = toData['reservedCandidateId'] as String?;
        final isReservedForSame = reservedCandidateId != null &&
            (reservedCandidateId == studentId ||
                (resolvedUserId != null && resolvedUserId.isNotEmpty && reservedCandidateId == resolvedUserId));
        if (isSoftLockActive && !isReservedForSame) {
          throw Exception('Destination seat is temporarily reserved or on waitlist hold.');
        }

        if (currentStatus == SeatStatus.occupied.name &&
            currentOccupant != null &&
            currentOccupant.isNotEmpty &&
            currentOccupant != studentId) {
          throw Exception('Destination seat is already occupied by another student.');
        }

        final toSeatLabel = toData['label'] ?? toData['seatNumber']?.toString() ?? toSeatId;
        changedToLabel = toSeatLabel.toString();

        // WRITES
        if (fromSeatSnap.exists) {
          tx.update(fromSeatRef, {
            'status': SeatStatus.available.name,
            ..._clearSeatOccupancyFields(markVacated: true),
          });
        }

        tx.update(toSeatRef, {
          'status': SeatStatus.occupied.name,
          'studentId': studentId,
          'studentName': FieldValue.delete(),
          'assignedAt': FieldValue.serverTimestamp(),
          'vacatedAt': FieldValue.delete(),
          'reservationType': FieldValue.delete(),
          'reservedCandidateId': FieldValue.delete(),
          'reservedCandidateName': FieldValue.delete(),
          'reservationExpiresAt': FieldValue.delete(),
          'updatedAt': FieldValue.serverTimestamp(),
        });

        tx.update(studentRef, {
          'seatId': toSeatId,
          'sectionId': toSectionId,
          'seatLabel': toSeatLabel,
          'previousSeatId': fromSeatId,
          'previousSectionId': fromSectionId,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });

      // Dispatch push / in-app notification to the occupant
      AppNotificationService.sendNotification(
        libraryId: libraryId,
        targetUserId: studentId,
        targetRole: 'student',
        title: 'Seat Allocation Updated 🪑',
        body: 'Your desk has been updated to Seat #$changedToLabel.',
        type: 'seat_change',
      ).ignore();

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        entityId: toSeatId,
        entityName: 'Seat #$toSeatId',
        details: {
          'fromSeatId': fromSeatId,
          'fromSectionId': fromSectionId,
          'toSeatId': toSeatId,
          'toSectionId': toSectionId,
          'studentId': studentId,
          'operation': 'Seat Transferred (Atomic Transaction)',
        },
      ).ignore();
    } catch (e) {
      debugPrint('Failed to transfer student: $e');
      final msg = e.toString().replaceAll('Exception: ', '');
      throw Exception(msg.isNotEmpty ? msg : 'Failed to transfer student.');
    }
  }

  Future<void> swapStudents({
    required String libraryId,
    required String seatAId,
    required String sectionAId,
    required String studentAId,
    required String seatBId,
    required String sectionBId,
    required String studentBId,
  }) async {
    try {
      final seatARef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionAId)
          .collection(FirestorePaths.seats)
          .doc(seatAId);

      final seatBRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionBId)
          .collection(FirestorePaths.seats)
          .doc(seatBId);

      final studentARef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentAId);

      final studentBRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .doc(studentBId);

      String labelA = seatAId;
      String labelB = seatBId;

      await _firestore.runTransaction((tx) async {
        final seatASnap = await tx.get(seatARef);
        final seatBSnap = await tx.get(seatBRef);
        final studentASnap = await tx.get(studentARef);
        final studentBSnap = await tx.get(studentBRef);

        if (!seatASnap.exists || !seatBSnap.exists) {
          throw Exception('One or both seats do not exist in the database.');
        }
        if (!studentASnap.exists || !studentBSnap.exists) {
          throw Exception('One or both students do not exist in the database.');
        }

        final seatAData = seatASnap.data() ?? {};
        final seatBData = seatBSnap.data() ?? {};

        labelA = seatAData['label'] ?? seatAData['seatNumber']?.toString() ?? seatAId;
        labelB = seatBData['label'] ?? seatBData['seatNumber']?.toString() ?? seatBId;

        final nameA = (studentASnap.data()?['name'] as String?)?.trim();
        final nameB = (studentBSnap.data()?['name'] as String?)?.trim();

        // Seat A gets Student B
        tx.update(seatARef, {
          'status': SeatStatus.occupied.name,
          'studentId': studentBId,
          if (nameB != null && nameB.isNotEmpty) 'studentName': nameB,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        // Seat B gets Student A
        tx.update(seatBRef, {
          'status': SeatStatus.occupied.name,
          'studentId': studentAId,
          if (nameA != null && nameA.isNotEmpty) 'studentName': nameA,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        // Student A moves to Seat B
        tx.update(studentARef, {
          'seatId': seatBId,
          'sectionId': sectionBId,
          'seatLabel': labelB,
          'previousSeatId': seatAId,
          'previousSectionId': sectionAId,
          'updatedAt': FieldValue.serverTimestamp(),
        });

        // Student B moves to Seat A
        tx.update(studentBRef, {
          'seatId': seatAId,
          'sectionId': sectionAId,
          'seatLabel': labelA,
          'previousSeatId': seatBId,
          'previousSectionId': sectionBId,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });

      // Dispatch push / in-app notifications to both swapped occupants
      AppNotificationService.sendNotification(
        libraryId: libraryId,
        targetUserId: studentAId,
        targetRole: 'student',
        title: 'Seat Allocation Updated 🪑',
        body: 'Your desk has been swapped to Seat #$labelB.',
        type: 'seat_change',
      ).ignore();

      AppNotificationService.sendNotification(
        libraryId: libraryId,
        targetUserId: studentBId,
        targetRole: 'student',
        title: 'Seat Allocation Updated 🪑',
        body: 'Your desk has been swapped to Seat #$labelA.',
        type: 'seat_change',
      ).ignore();

      AuditLogger().log(
        action: AuditAction.updated,
        entityType: AuditEntity.seat,
        libraryId: libraryId,
        entityId: '$seatAId-$seatBId',
        entityName: 'Seat Swap ($seatAId ⇄ $seatBId)',
        details: {
          'seatAId': seatAId,
          'studentAId': studentAId,
          'seatBId': seatBId,
          'studentBId': studentBId,
          'operation': 'Direct Occupant Swap (Atomic Transaction)',
        },
      ).ignore();
    } catch (e) {
      debugPrint('Failed to swap students: $e');
      final msg = e.toString().replaceAll('Exception: ', '');
      throw Exception(msg.isNotEmpty ? msg : 'Failed to swap student desks.');
    }
  }

  Future<void> softLockSeat({
    required String libraryId,
    required String sectionId,
    required String seatId,
    required String candidateId,
    required String candidateName,
    Duration duration = const Duration(minutes: 60),
  }) async {
    try {
      final seatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId);

      await _firestore.runTransaction((tx) async {
        final snap = await tx.get(seatRef);
        if (!snap.exists) throw Exception('Selected desk does not exist.');

        final data = snap.data() ?? {};
        final status = data['status'] as String?;
        final occupant = data['studentId'] as String?;
        final resExpiresRaw = data['reservationExpiresAt'];
        DateTime? resExpires;
        if (resExpiresRaw is Timestamp) {
          resExpires = resExpiresRaw.toDate();
        } else if (resExpiresRaw is String) {
          resExpires = DateTime.tryParse(resExpiresRaw);
        }

        final isSoftLockActive = status == SeatStatus.reserved.name &&
            resExpires != null &&
            resExpires.isAfter(DateTime.now());

        if (status == SeatStatus.maintenance.name) {
          throw Exception('This desk is currently under maintenance. Please select another available desk.');
        }

        if (status == SeatStatus.reserved.name && resExpires == null) {
          throw Exception('This desk is reserved by the library desk. Please select another available desk.');
        }

        if (status == SeatStatus.occupied.name && occupant != null && occupant.isNotEmpty && occupant != candidateId) {
          throw Exception('This desk is currently occupied by an active student.');
        }

        final reservedCandidateId = data['reservedCandidateId'] as String?;
        if (isSoftLockActive && reservedCandidateId != null && reservedCandidateId != candidateId) {
          throw Exception('This desk is temporarily reserved by another student. Please select an available desk.');
        }

        final cleanCandidateName = candidateName.trim();
        tx.update(seatRef, {
          'status': SeatStatus.reserved.name,
          'reservationType': 'admission_soft_lock',
          'reservedCandidateId': candidateId,
          'reservedCandidateName': cleanCandidateName.isNotEmpty
              ? cleanCandidateName
              : FieldValue.delete(),
          'reservationExpiresAt': Timestamp.fromDate(DateTime.now().add(duration)),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });
    } catch (e) {
      debugPrint('Failed to soft-lock seat: $e');
      final msg = e.toString().replaceAll('Exception: ', '');
      throw Exception(msg.isNotEmpty ? msg : 'Failed to reserve seat.');
    }
  }

  Future<void> releaseSoftLock({
    required String libraryId,
    required String sectionId,
    required String seatId,
    String? expectedCandidateId,
  }) async {
    try {
      final seatRef = _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .doc(sectionId)
          .collection(FirestorePaths.seats)
          .doc(seatId);

      await _firestore.runTransaction((tx) async {
        final snap = await tx.get(seatRef);
        if (!snap.exists) return;
        final data = snap.data() ?? {};
        final status = (data['status'] ?? '').toString().toLowerCase();
        // Never release an occupied or maintenance desk or another candidate's active lock
        if (status != SeatStatus.reserved.name) return;
        final reservedCand = (data['reservedCandidateId'] ?? '').toString();
        final resType = (data['reservationType'] ?? '').toString();
        // Never release an admin manual reservation (no soft-lock type & empty candidate ID)
        if (expectedCandidateId != null && expectedCandidateId.isNotEmpty) {
          if (resType != 'admission_soft_lock' && resType != 'registration_hold') return;
          if (reservedCand.isEmpty || reservedCand != expectedCandidateId) return;
        } else if (reservedCand.isNotEmpty && resType == 'admission_soft_lock') {
          return;
        }
        tx.update(seatRef, {
          'status': SeatStatus.available.name,
          'reservationType': FieldValue.delete(),
          'reservedCandidateId': FieldValue.delete(),
          'reservedCandidateName': FieldValue.delete(),
          'reservationExpiresAt': FieldValue.delete(),
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });
    } catch (e) {
      debugPrint('Failed to release soft-lock seat: $e');
    }
  }

  Future<void> bulkUpdateStatus(
    String libraryId,
    String sectionId,
    List<String> seatIds,
    SeatStatus status,
  ) async {
    try {
      final batch = _firestore.batch();

      for (final seatId in seatIds) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);

        final updateData = <String, dynamic>{
          'status': status.name,
          'updatedAt': FieldValue.serverTimestamp(),
        };

        if (status == SeatStatus.available) {
          updateData['studentId'] = null;
          updateData['studentName'] = FieldValue.delete();
          updateData['assignedAt'] = FieldValue.delete();
          updateData['vacatedAt'] = FieldValue.serverTimestamp();
          updateData['reservationType'] = FieldValue.delete();
          updateData['reservedCandidateId'] = FieldValue.delete();
          updateData['reservedCandidateName'] = FieldValue.delete();
          updateData['reservationExpiresAt'] = FieldValue.delete();
        } else if (status == SeatStatus.maintenance) {
          updateData['reservationType'] = FieldValue.delete();
          updateData['reservedCandidateId'] = FieldValue.delete();
          updateData['reservedCandidateName'] = FieldValue.delete();
          updateData['reservationExpiresAt'] = FieldValue.delete();
        }

        batch.update(seatRef, updateData);
      }

      if (status == SeatStatus.available) {
        // Clear seat links on students who occupied any of these seats
        try {
          final studentsSnap = await _firestore
              .collection(FirestorePaths.libraries)
              .doc(libraryId)
              .collection(FirestorePaths.students)
              .where('sectionId', isEqualTo: sectionId)
              .get();

          for (final doc in studentsSnap.docs) {
            final sSeatId = doc.data()['seatId'] as String?;
            if (sSeatId != null && seatIds.contains(sSeatId)) {
              batch.update(doc.reference, {
                'seatId': null,
                'sectionId': null,
                'previousSeatId': sSeatId,
                'previousSectionId': sectionId,
                'updatedAt': FieldValue.serverTimestamp(),
              });
            }
          }
        } catch (_) {}
      }

      await batch.commit();
    } catch (e) {
      throw Exception('Failed to update seats status in bulk.');
    }
  }

  Future<void> bulkAssignGender(
    String libraryId,
    String sectionId,
    List<String> seatIds,
    GenderRestriction gender,
  ) async {
    try {
      final batch = _firestore.batch();

      for (final seatId in seatIds) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);

        batch.update(seatRef, {
          'genderRestriction': gender.name,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }

      await batch.commit();
    } catch (e) {
      throw Exception('Failed to assign gender in bulk.');
    }
  }

  Future<void> bulkDeleteSeats(
    String libraryId,
    String sectionId,
    List<String> seatIds,
  ) async {
    try {
      for (final seatId in seatIds) {
        final seatDoc = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId)
            .get();

        if (seatDoc.exists &&
            seatDoc.data()?['status'] == SeatStatus.occupied.name) {
          throw Exception(
            'Cannot delete occupied seats. Please clear them first.',
          );
        }
      }

      final batch = _firestore.batch();

      for (final seatId in seatIds) {
        final seatRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .doc(seatId);

        batch.delete(seatRef);
      }

      await batch.commit();

      // Recalculate remaining seats and keep section capacity in perfect sync
      try {
        final remainingSnap = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .collection(FirestorePaths.seats)
            .get();
        final remainingCount = remainingSnap.docs.length;
        final newRows = (remainingCount / 10).ceil().clamp(1, 100);
        await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionId)
            .update({
          'totalSeats': remainingCount,
          'capacity': remainingCount,
          'rows': newRows,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      } catch (_) {}
    } catch (e) {
      throw Exception(
        e.toString().contains('Cannot delete')
            ? e.toString()
            : 'Failed to delete seats.',
      );
    }
  }

  Stream<List<SectionModel>> getSections(String libraryId) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.sections)
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs
              .map(
                (doc) => SectionModel.fromJson({...doc.data(), 'id': doc.id}),
              )
              .toList();
          list.sort((a, b) {
            final orderComp = a.order.compareTo(b.order);
            if (orderComp != 0) return orderComp;
            return a.createdAt.compareTo(b.createdAt);
          });
          return list;
        });
  }

  /// Updates the display order of sections in batch.
  Future<void> reorderSections(String libraryId, List<String> sectionIds) async {
    try {
      final batch = _firestore.batch();
      for (int i = 0; i < sectionIds.length; i++) {
        final docRef = _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionIds[i]);
        batch.update(docRef, {
          'order': i,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to reorder sections.');
    }
  }

  Stream<List<SeatModel>> getSeats(String libraryId, String sectionId) {
    return _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.sections)
        .doc(sectionId)
        .collection(FirestorePaths.seats)
        .snapshots()
        .map((snapshot) {
          final list = snapshot.docs
              .map((doc) => SeatModel.fromJson({...doc.data(), 'id': doc.id}))
              .toList();
          list.sort(SeatHelper.compareSeats);
          return list;
        });
  }

  Future<List<SeatModel>> getSeatsOnce(
    String libraryId,
    String sectionId,
  ) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.sections)
        .doc(sectionId)
        .collection(FirestorePaths.seats)
        .get();
    final list = snapshot.docs
        .map((doc) => SeatModel.fromJson({...doc.data(), 'id': doc.id}))
        .toList();
    list.sort(SeatHelper.compareSeats);
    return list;
  }

  /// Fetches all seats across all sections for a given library.
  Future<List<SeatModel>> getAllSeats(String libraryId) async {
    try {
      final sectionsSnapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();

      final allSeats = <SeatModel>[];
      for (final sectionDoc in sectionsSnapshot.docs) {
        final seatsSnapshot = await sectionDoc.reference
            .collection(FirestorePaths.seats)
            .get();
        for (final sDoc in seatsSnapshot.docs) {
          allSeats.add(SeatModel.fromJson({
            ...sDoc.data(),
            'id': sDoc.id,
          }));
        }
      }
      allSeats.sort(SeatHelper.compareSeats);
      return allSeats;
    } catch (e) {
      debugPrint('[SeatRepository] Error in getAllSeats: $e');
      return [];
    }
  }

  Stream<List<SeatModel>> getAvailableSeats(
    String libraryId, {
    GenderRestriction? gender,
  }) {
    Query query = _firestore
        .collectionGroup(FirestorePaths.seats)
        .where('libraryId', isEqualTo: libraryId)
        .where('status', isEqualTo: SeatStatus.available.name);

    if (gender != null) {
      query = query.where('genderRestriction', isEqualTo: gender.name);
    }

    return query.snapshots().handleError((_) {}).map((snapshot) {
      final list = snapshot.docs
          .map(
            (doc) => SeatModel.fromJson({
              ...doc.data() as Map<String, dynamic>,
              'id': doc.id,
            }),
          )
          .toList();
      list.sort(SeatHelper.compareSeats);
      return list;
    });
  }

  Future<Map<String, int>> getOccupancyCount(String libraryId) async {
    try {
      // Get all sections first
      final sectionsSnapshot = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();

      int total = 0;
      int occupied = 0;
      int available = 0;
      int reserved = 0;
      int maintenance = 0;

      // For each section, count seats
      for (var sectionDoc in sectionsSnapshot.docs) {
        final seatsSnapshot = await _firestore
            .collection(FirestorePaths.libraries)
            .doc(libraryId)
            .collection(FirestorePaths.sections)
            .doc(sectionDoc.id)
            .collection(FirestorePaths.seats)
            .get();

        total += seatsSnapshot.docs.length;
        for (var seatDoc in seatsSnapshot.docs) {
          final data = seatDoc.data();
          final status = data['status'];
          final resExpiresRaw = data['reservationExpiresAt'];
          DateTime? resExpires;
          if (resExpiresRaw is Timestamp) {
            resExpires = resExpiresRaw.toDate();
          } else if (resExpiresRaw is String) {
            resExpires = DateTime.tryParse(resExpiresRaw);
          }
          final isSoftLockActive = status == SeatStatus.reserved.name &&
              resExpires != null &&
              resExpires.isAfter(DateTime.now());

          if (status == SeatStatus.occupied.name) {
            occupied++;
          } else if (status == SeatStatus.reserved.name || isSoftLockActive) {
            reserved++;
          } else if (status == SeatStatus.maintenance.name) {
            maintenance++;
          } else {
            available++;
          }
        }
      }

      return {
        'total': total,
        'occupied': occupied,
        'available': available,
        'reserved': reserved,
        'maintenance': maintenance,
      };
    } catch (e) {
      return {'total': 0, 'occupied': 0, 'available': 0};
    }
  }

  /// Completely reconciles and heals any desynchronization between seats and students.
  /// 1. Double-checks active students: ensures their assigned seat has status: occupied and matching studentId/studentName.
  /// 2. If an active student has seatId == null but a seat has their studentId: restores student.seatId!
  /// 3. For all seats: if marked available, purges studentId and studentName so phantom occupants never display.
  /// 4. If a seat is occupied by a student that doesn't exist or is archived: releases seat to available.
  Future<Map<String, int>> reconcileSeatStudentBindings(String libraryId) async {
    int healedSeats = 0;
    int healedStudents = 0;

    try {
      final sectionsSnap = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.sections)
          .get();

      final studentsSnap = await _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.students)
          .get();

      final activeStudents = <String, Map<String, dynamic>>{};
      final studentDocs = <String, DocumentReference>{};

      for (final doc in studentsSnap.docs) {
        final data = doc.data();
        studentDocs[doc.id] = doc.reference;
        final status = (data['membershipStatus'] as String?)?.toLowerCase();
        if (status == 'active' || status == 'grace') {
          activeStudents[doc.id] = data;
        }
      }

      final batch = _firestore.batch();
      bool hasBatchOps = false;

      for (final sec in sectionsSnap.docs) {
        final seatsSnap = await sec.reference
            .collection(FirestorePaths.seats)
            .get();

        for (final seatDoc in seatsSnap.docs) {
          final seatData = seatDoc.data();
          final seatId = seatDoc.id;
          final status = (seatData['status'] as String?)?.toLowerCase() ?? 'available';
          final studentId = seatData['studentId'] as String?;
          final studentName = seatData['studentName'] as String?;
          final seatLabel = seatData['label'] ?? seatData['seatNumber']?.toString() ?? seatId;

          if (status == 'available') {
            // Case A: Seat is marked available, but holds an active student's ID
            if (studentId != null && activeStudents.containsKey(studentId)) {
              final sData = activeStudents[studentId]!;
              final sSeatId = sData['seatId'] as String?;
              if (sSeatId == null || sSeatId.isEmpty || sSeatId == seatId) {
                // Restore double-binding!
                batch.update(seatDoc.reference, {
                  'status': SeatStatus.occupied.name,
                  'studentId': studentId,
                  'studentName': sData['name'] ?? '',
                  'updatedAt': FieldValue.serverTimestamp(),
                });
                batch.update(studentDocs[studentId]!, {
                  'seatId': seatId,
                  'sectionId': sec.id,
                  'seatLabel': seatLabel.toString(),
                  'updatedAt': FieldValue.serverTimestamp(),
                });
                healedSeats++;
                healedStudents++;
                hasBatchOps = true;
                continue;
              }
            }
            // If seat is available and not re-linked, purge residual studentName / studentId!
            if (studentId != null || (studentName != null && studentName.isNotEmpty)) {
              batch.update(seatDoc.reference, {
                'studentId': null,
                'studentName': FieldValue.delete(),
                'assignedAt': FieldValue.delete(),
                'updatedAt': FieldValue.serverTimestamp(),
              });
              healedSeats++;
              hasBatchOps = true;
            }
          } else if (status == 'occupied') {
            // Case B: Seat is marked occupied
            if (studentId != null && activeStudents.containsKey(studentId)) {
              final sData = activeStudents[studentId]!;
              final sSeatId = sData['seatId'] as String?;

              // Ensure student document has this seatId
              if (sSeatId != seatId) {
                batch.update(studentDocs[studentId]!, {
                  'seatId': seatId,
                  'sectionId': sec.id,
                  'seatLabel': seatLabel.toString(),
                  'updatedAt': FieldValue.serverTimestamp(),
                });
                healedStudents++;
                hasBatchOps = true;
              }
              // Strip legacy studentName/reservedCandidateName PII from public seat docs
              if ((studentName != null && studentName.isNotEmpty) ||
                  (seatData['reservedCandidateName'] != null)) {
                batch.update(seatDoc.reference, {
                  'studentName': FieldValue.delete(),
                  'reservedCandidateName': FieldValue.delete(),
                  'updatedAt': FieldValue.serverTimestamp(),
                });
                healedSeats++;
                hasBatchOps = true;
              }
            } else {
              // Ghost occupancy on occupied seat! No valid active student.
              batch.update(seatDoc.reference, {
                'status': SeatStatus.available.name,
                'studentId': null,
                'studentName': FieldValue.delete(),
                'assignedAt': FieldValue.delete(),
                'vacatedAt': FieldValue.serverTimestamp(),
                'updatedAt': FieldValue.serverTimestamp(),
              });
              healedSeats++;
              hasBatchOps = true;
            }
          }
        }
      }

      if (hasBatchOps) {
        await batch.commit();
      }
    } catch (e) {
      debugPrint('[SeatRepository] Error during seat-student reconciliation: $e');
    }

    return {'healedSeats': healedSeats, 'healedStudents': healedStudents};
  }

  /// Centralized seat amenities update so all desk mutations pass through SeatRepository.
  Future<void> updateSeatAmenities({
    required String libraryId,
    required String sectionId,
    required String seatId,
    required List<String> amenities,
  }) async {
    await _firestore
        .collection(FirestorePaths.libraries)
        .doc(libraryId)
        .collection(FirestorePaths.sections)
        .doc(sectionId)
        .collection(FirestorePaths.seats)
        .doc(seatId)
        .update({
      'amenities': amenities,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }
}
