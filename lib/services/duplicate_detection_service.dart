import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:study_library/models/student_model.dart';

class DuplicateScanResult {
  final String field; // 'phone' | 'email' | 'govId'
  final String message;
  final bool isHardBlock;
  final bool isReturningInactive;
  final StudentModel? existingStudent;
  final String? pendingRequestId;
  final String? pendingStudentName;

  const DuplicateScanResult({
    required this.field,
    required this.message,
    this.isHardBlock = true,
    this.isReturningInactive = false,
    this.existingStudent,
    this.pendingRequestId,
    this.pendingStudentName,
  });
}

/// Centralized, 100% free (Spark-compatible) duplicate detection and identity
/// normalization service for both Admin Student Entry and Public Registration.
class DuplicateDetectionService {
  DuplicateDetectionService._();

  /// Normalizes any Indian mobile input (+91 94032 43830, 09403243830) to 10 digits.
  static String normalizePhone10(String? raw) {
    final digits = (raw ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length >= 10) {
      return digits.substring(digits.length - 10);
    }
    return digits;
  }

  /// Normalizes email for case-insensitive matching.
  static String normalizeEmail(String? raw) => (raw ?? '').trim().toLowerCase();

  /// Normalizes Government ID numbers (removes spaces/hyphens, uppercases).
  static String normalizeGovId(String? raw) {
    return (raw ?? '')
        .trim()
        .toUpperCase()
        .replaceAll(RegExp(r'[\s\-]+'), '');
  }

  /// Computes deterministic SHA-256 hash for a normalized identity value.
  static String sha256Of(String normalizedValue) {
    return sha256.convert(utf8.encode(normalizedValue)).toString();
  }

  /// Builds a privacy-safe Firestore `unique_index` document ID (no raw PII stored).
  static String uniqueIndexDocId(String prefix, String normalizedValue) {
    return '${prefix}_${sha256Of(normalizedValue)}';
  }

  /// Admin-side real-time scan across `students` (active, inactive, archived)
  /// and `requests` (pending). Supports 1-tap auto-fill for returning inactive students.
  static Future<List<DuplicateScanResult>> scanAdminDuplicates({
    required String libraryId,
    String? phone,
    String? email,
    String? govIdNumber,
    String? excludeStudentId,
  }) async {
    if (libraryId.isEmpty) return const [];
    final results = <DuplicateScanResult>[];
    final normPhone = normalizePhone10(phone);
    final normEmail = normalizeEmail(email);
    final normGovId = normalizeGovId(govIdNumber);

    if (normPhone.length != 10 && !normEmail.contains('@') && normGovId.length < 5) {
      return const [];
    }

    final db = FirebaseFirestore.instance;
    final libRef = db.collection('libraries').doc(libraryId);

    try {
      final studentsSnap = await libRef.collection('students').get();
      for (final doc in studentsSnap.docs) {
        if (excludeStudentId != null && doc.id == excludeStudentId) continue;
        final data = doc.data();
        if (data['deletedAt'] != null) continue;

        final student = StudentModel.fromJson({...data, 'id': doc.id});
        final isInactive = student.membershipStatus == MembershipStatus.inactive ||
            student.membershipStatus == MembershipStatus.archived;

        if (normPhone.length == 10 && normalizePhone10(student.phone) == normPhone) {
          results.add(
            DuplicateScanResult(
              field: 'phone',
              message: isInactive
                  ? 'Returning student found by phone: ${student.name} (${student.membershipStatus.name.toUpperCase()})'
                  : 'Phone already registered to ${student.name} (${student.membershipStatus.name.toUpperCase()})',
              isHardBlock: !isInactive,
              isReturningInactive: isInactive,
              existingStudent: student,
            ),
          );
        }

        if (normEmail.contains('@') && normalizeEmail(student.email) == normEmail) {
          results.add(
            DuplicateScanResult(
              field: 'email',
              message: isInactive
                  ? 'Returning student found by email: ${student.name} (${student.membershipStatus.name.toUpperCase()})'
                  : 'Email already registered to ${student.name} (${student.membershipStatus.name.toUpperCase()})',
              isHardBlock: !isInactive,
              isReturningInactive: isInactive,
              existingStudent: student,
            ),
          );
        }

        if (normGovId.length >= 5) {
          final storedHash = (data['govIdHash'] ?? '').toString();
          final normHash = sha256Of(normGovId);
          final rawStoredNorm = normalizeGovId(student.govIdNumber);
          final matchesGovId = (storedHash.isNotEmpty && storedHash == normHash) ||
              (rawStoredNorm.isNotEmpty && rawStoredNorm == normGovId);
          if (matchesGovId) {
            results.add(
              DuplicateScanResult(
                field: 'govId',
                message: isInactive
                    ? 'Returning student found by ID: ${student.name} (${student.membershipStatus.name.toUpperCase()})'
                    : 'Government ID already registered to ${student.name} (${student.membershipStatus.name.toUpperCase()})',
                isHardBlock: !isInactive,
                isReturningInactive: isInactive,
                existingStudent: student,
              ),
            );
          }
        }
      }

      // Also scan pending admission requests so duplicates aren't created while pending
      final reqSnap = await libRef
          .collection('requests')
          .where('status', isEqualTo: 'pending')
          .get();
      for (final rDoc in reqSnap.docs) {
        final rData = rDoc.data();
        final rType = (rData['type'] ?? '').toString().toLowerCase();
        if (rType != 'registration' && rType != 'newregistration') continue;
        final rName = (rData['studentName'] ?? 'Applicant').toString().trim();

        if (normPhone.length == 10 &&
            normalizePhone10(rData['phone']?.toString()) == normPhone) {
          results.add(
            DuplicateScanResult(
              field: 'phone',
              message: 'Pending admission request already exists for $rName with this phone.',
              isHardBlock: true,
              pendingRequestId: rDoc.id,
              pendingStudentName: rName,
            ),
          );
        }

        if (normEmail.contains('@') &&
            normalizeEmail(rData['email']?.toString()) == normEmail) {
          results.add(
            DuplicateScanResult(
              field: 'email',
              message: 'Pending admission request already exists for $rName with this email.',
              isHardBlock: true,
              pendingRequestId: rDoc.id,
              pendingStudentName: rName,
            ),
          );
        }

        if (normGovId.length >= 5) {
          final rHash = (rData['govIdHash'] ?? '').toString();
          final normHash = sha256Of(normGovId);
          final rGov = normalizeGovId(rData['govIdNumber']?.toString());
          if ((rHash.isNotEmpty && rHash == normHash) ||
              (rGov.isNotEmpty && rGov == normGovId)) {
            results.add(
              DuplicateScanResult(
                field: 'govId',
                message: 'Pending admission request already exists for $rName with this ID.',
                isHardBlock: true,
                pendingRequestId: rDoc.id,
                pendingStudentName: rName,
              ),
            );
          }
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Duplicate scan warning: $e');
    }

    return results;
  }

  /// Privacy-safe public self-registration duplicate check using hashed `unique_index` docs.
  /// Exposes zero PII to unauthenticated applicants.
  static Future<List<DuplicateScanResult>> checkPublicUniqueIndex({
    required String libraryId,
    String? phone,
    String? email,
    String? govIdNumber,
  }) async {
    if (libraryId.isEmpty) return const [];
    final results = <DuplicateScanResult>[];
    final db = FirebaseFirestore.instance;
    final idxCol = db.collection('libraries').doc(libraryId).collection('unique_index');

    final checks = <({String field, String docId, String label})>[];
    final normPhone = normalizePhone10(phone);
    if (normPhone.length == 10) {
      checks.add((
        field: 'phone',
        docId: uniqueIndexDocId('phone', normPhone),
        label: 'This mobile number is already registered or has a pending request.',
      ));
    }
    final normEmail = normalizeEmail(email);
    if (normEmail.contains('@') && normEmail.contains('.')) {
      checks.add((
        field: 'email',
        docId: uniqueIndexDocId('email', normEmail),
        label: 'This email address is already registered or has a pending request.',
      ));
    }
    final normGovId = normalizeGovId(govIdNumber);
    if (normGovId.length >= 5) {
      checks.add((
        field: 'govId',
        docId: uniqueIndexDocId('govid', normGovId),
        label: 'This Government ID is already registered or has a pending request.',
      ));
    }

    if (checks.isEmpty) return const [];

    try {
      final snaps = await Future.wait(checks.map((c) => idxCol.doc(c.docId).get()));
      for (int i = 0; i < checks.length; i++) {
        final snap = snaps[i];
        if (!snap.exists) continue;
        final status = (snap.data()?['status'] ?? 'active').toString().toLowerCase();
        if (status == 'deleted') continue;
        final c = checks[i];
        results.add(
          DuplicateScanResult(
            field: c.field,
            message: status == 'inactive'
                ? '${c.label} Please sign in or contact reception to reactivate.'
                : '${c.label} Please sign in instead.',
            isHardBlock: status != 'inactive',
            isReturningInactive: status == 'inactive',
          ),
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Public unique_index check skipped: $e');
    }

    return results;
  }

  /// Registers normalized one-way hash markers into `unique_index` (zero PII).
  static Future<void> syncUniqueIndex({
    required String libraryId,
    String? phone,
    String? email,
    String? govIdNumber,
    String status = 'active',
  }) async {
    if (libraryId.isEmpty) return;
    final db = FirebaseFirestore.instance;
    final idxCol = db.collection('libraries').doc(libraryId).collection('unique_index');
    final batch = db.batch();
    bool hasWrites = false;

    final normPhone = normalizePhone10(phone);
    if (normPhone.length == 10) {
      batch.set(idxCol.doc(uniqueIndexDocId('phone', normPhone)), {
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      hasWrites = true;
    }

    final normEmail = normalizeEmail(email);
    if (normEmail.contains('@') && normEmail.contains('.')) {
      batch.set(idxCol.doc(uniqueIndexDocId('email', normEmail)), {
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      hasWrites = true;
    }

    final normGovId = normalizeGovId(govIdNumber);
    if (normGovId.length >= 5) {
      batch.set(idxCol.doc(uniqueIndexDocId('govid', normGovId)), {
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      hasWrites = true;
    }

    if (hasWrites) {
      try {
        await batch.commit();
      } catch (e) {
        if (kDebugMode) debugPrint('syncUniqueIndex warning: $e');
      }
    }
  }

  /// Computes a fast SHA-256 hex digest of raw image bytes for exact duplicate detection.
  static String computeBytesSha256(Uint8List bytes) {
    return sha256.convert(bytes).toString();
  }

  /// Returns true when the candidate Back ID matches the Front ID by bytes hash,
  /// URL, or embedded data URL.
  static bool isDuplicateBackDocument({
    String? frontUrl,
    String? backUrl,
    String? frontDataUrl,
    String? backDataUrl,
    Uint8List? frontBytes,
    Uint8List? backBytes,
  }) {
    final fUrl = (frontUrl ?? '').trim();
    final bUrl = (backUrl ?? '').trim();
    if (fUrl.isNotEmpty && bUrl.isNotEmpty && fUrl == bUrl) {
      return true;
    }

    final fData = (frontDataUrl ?? '').trim();
    final bData = (backDataUrl ?? '').trim();
    if (fData.isNotEmpty && bData.isNotEmpty && fData == bData) {
      return true;
    }

    if (frontBytes != null &&
        backBytes != null &&
        frontBytes.isNotEmpty &&
        backBytes.isNotEmpty &&
        computeBytesSha256(frontBytes) == computeBytesSha256(backBytes)) {
      return true;
    }
    return false;
  }

  /// Returns null if [backUrl] is empty or identical to [frontUrl], preventing
  /// duplicate Back ID URLs from being persisted.
  static String? sanitizeBackUrl({
    required String? frontUrl,
    required String? backUrl,
  }) {
    final b = (backUrl ?? '').trim();
    if (b.isEmpty) return null;
    final f = (frontUrl ?? '').trim();
    if (f.isNotEmpty && f == b) return null;
    return b;
  }

  /// Friendly, user-facing explanation when the Back ID matches the Front ID.
  static String duplicateBackUserMessage({String docTypeName = 'Government ID'}) {
    return 'You selected the same image as your Front $docTypeName. Please upload or scan the Back side (address side).';
  }
}
