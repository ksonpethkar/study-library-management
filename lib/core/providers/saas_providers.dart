import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/services/saas_license_service.dart';
import 'package:study_library/models/library_model.dart';

final cachedSaasLicenseProvider = FutureProvider.autoDispose.family<SaasLicenseState?, String>((ref, libraryId) {
  return SaasLicenseService.readCachedWithOfflineGrace(libraryId);
});

/// Live SaaS license evaluation for the active library (with 72h offline cache).
final saasLicenseProvider = Provider<SaasLicenseState>((ref) {
  final libAsync = ref.watch(currentLibraryProvider);
  final lib = libAsync.value;
  if (lib != null) {
    final state = SaasLicenseService.evaluate(lib);
    if (lib.id.isNotEmpty) {
      SaasLicenseService.cacheState(lib.id, state);
    }
    return state;
  }
  final activeId = ref.watch(currentLibraryIdProvider) ?? '';
  if (activeId.isNotEmpty) {
    final cached = ref.watch(cachedSaasLicenseProvider(activeId)).value;
    if (cached != null) return cached;
  }
  return SaasLicenseState.activeDefault;
});

/// Streams all branches owned by the current authenticated user for Multi-Branch switching.
final ownedBranchesProvider = StreamProvider.autoDispose<List<LibraryModel>>((ref) {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (uid == null || uid.isEmpty) {
    return Stream.value(const <LibraryModel>[]).asBroadcastStream();
  }
  return FirebaseFirestore.instance
      .collection('libraries')
      .where('ownerId', isEqualTo: uid)
      .snapshots()
      .map((snap) => snap.docs
          .where((d) =>
              d.id != 'demo_library' &&
              d.data()['isDemoSandbox'] != true &&
              d.data()['isArchived'] != true)
          .map((d) => LibraryModel.fromJson({...d.data(), 'id': d.id}))
          .toList())
      .handleError((_) {});
});

/// Direct zero-index stream for libraries/{libraryId}/settings/security
/// so remote resetOrgAdminPin commands from Super-Admin HQ take effect immediately.
final adminSecuritySettingsStreamProvider = StreamProvider.autoDispose.family<Map<String, dynamic>?, String>((ref, libraryId) {
  if (libraryId.isEmpty) {
    return Stream.value(null).asBroadcastStream();
  }
  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('settings')
      .doc('security')
      .snapshots()
      .map((snap) => snap.data())
      .handleError((_) {});
});

/// Helper to show a read-only / quota-limit notice when a SaaS tenant is suspended
/// or hits their tier limit.
void showSaasGateSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: const Color(0xFFB45309),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/// Checks if the current library is allowed to add more students/seats/staff
/// under its active SaaS subscription & tier quotas.
class SaasQuotaGuard {
  SaasQuotaGuard._();

  static String? checkWriteAllowed({
    required SaasLicenseState license,
    required LibraryModel? lib,
    int? currentStudents,
    int? currentSeats,
    int? currentStaff,
    int? currentBranches,
    int seatsToAdd = 0,
  }) {
    if (license.isReadOnlyAdmin) {
      return 'Subscription suspended: Admin is in Read-Only / CSV Export mode.';
    }
    if (lib == null || lib.isGrandfathered) return null;
    if (currentStudents != null) {
      final q = SaasLicenseService.evaluateQuota(
        library: lib,
        resourceLabel: 'students',
        used: currentStudents,
        limit: lib.maxStudents,
      );
      if (q.blockNewCreation) return q.message;
    }
    if (currentSeats != null) {
      final q = SaasLicenseService.evaluateQuota(
        library: lib,
        resourceLabel: 'desks',
        used: currentSeats,
        limit: lib.maxSeats,
        addCount: seatsToAdd,
      );
      if (q.blockNewCreation) return q.message;
    }
    if (currentStaff != null) {
      final q = SaasLicenseService.evaluateQuota(
        library: lib,
        resourceLabel: 'staff members',
        used: currentStaff,
        limit: lib.maxStaff,
      );
      if (q.blockNewCreation) return q.message;
    }
    if (currentBranches != null) {
      final q = SaasLicenseService.evaluateQuota(
        library: lib,
        resourceLabel: 'branches',
        used: currentBranches,
        limit: lib.maxBranches,
      );
      if (q.blockNewCreation) return q.message;
    }
    return null;
  }
}
