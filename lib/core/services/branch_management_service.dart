import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';

/// Manages archiving and permanent deletion of study-centre branches.
class BranchManagementService {
  BranchManagementService._();

  /// Soft-archives a secondary branch so it disappears from the Branch switcher
  /// and branch quota count while preserving financial and student records.
  static Future<void> archiveBranch(String libraryId) async {
    if (TenantConfig.isDemoMode) {
      throw StateError('Archiving branches is disabled in the public demo.');
    }
    if (libraryId.isEmpty || libraryId == CurrentLibraryNotifier.defaultLibraryId) {
      throw StateError('The primary branch cannot be archived.');
    }
    await FirebaseFirestore.instance.collection('libraries').doc(libraryId).update({
      'isArchived': true,
      'archivedAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Permanently deletes a branch/library document and its subcollections in
  /// safe Firestore batch chunks.
  static Future<void> deleteLibraryCompletely(
    String libraryId, {
    bool allowDefault = false,
  }) async {
    if (TenantConfig.isDemoMode) {
      throw StateError('Deleting libraries is disabled in the public demo.');
    }
    if (libraryId.isEmpty) return;
    if (!allowDefault && libraryId == CurrentLibraryNotifier.defaultLibraryId) {
      throw StateError('The primary branch cannot be deleted.');
    }

    final db = FirebaseFirestore.instance;
    final libRef = db.collection('libraries').doc(libraryId);
    final List<DocumentReference> refsToDelete = [];

    // 1. Collect nested seats inside every section
    try {
      final sectionsSnap = await libRef.collection('sections').get();
      for (final secDoc in sectionsSnap.docs) {
        final seatsSnap = await secDoc.reference.collection('seats').get();
        for (final seatDoc in seatsSnap.docs) {
          refsToDelete.add(seatDoc.reference);
        }
        refsToDelete.add(secDoc.reference);
      }
    } catch (_) {}

    // 2. Collect top-level branch subcollections
    for (final colName in const [
      'plans',
      'students',
      'payments',
      'requests',
      'expenses',
      'announcements',
      'holidays',
      'staff',
      'waiting_list',
      'settings',
      'feedback',
      'audit_logs',
      'seats',
    ]) {
      try {
        final snap = await libRef.collection(colName).get();
        for (final doc in snap.docs) {
          refsToDelete.add(doc.reference);
        }
      } catch (_) {}
    }

    // 3. Delete all collected docs in safe chunks (< 500 ops per batch)
    const chunkSize = 400;
    for (int i = 0; i < refsToDelete.length; i += chunkSize) {
      final end = (i + chunkSize < refsToDelete.length) ? i + chunkSize : refsToDelete.length;
      final b = db.batch();
      for (final r in refsToDelete.sublist(i, end)) {
        b.delete(r);
      }
      await b.commit();
    }

    // 4. Delete the library document itself
    await libRef.delete();
  }
}
