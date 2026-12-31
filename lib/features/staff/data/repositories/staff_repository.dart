import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;
import 'package:study_library/models/staff_model.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';

class StaffRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _staffRef(String libraryId) =>
      _firestore.collection('libraries').doc(libraryId).collection('staff');

  /// Streams all staff/admin members for a library
  Stream<List<StaffModel>> streamStaff(String libraryId) {
    return _staffRef(libraryId).snapshots().handleError((e) {
      if (kDebugMode) debugPrint('[StaffRepo] streamStaff error: $e');
    }).map((snapshot) {
      return snapshot.docs.map((doc) {
        return StaffModel.fromJson({...doc.data(), 'id': doc.id});
      }).toList();
    });
  }

  /// Adds a new staff member and keys by their Auth UID if known
  Future<void> addStaff(String libraryId, StaffModel staff) async {
    String targetDocId = staff.userId;
    if (targetDocId.isEmpty) {
      try {
        final userQuery = await _firestore
            .collection('users')
            .where('email', isEqualTo: staff.email.trim().toLowerCase())
            .limit(1)
            .get();
        if (userQuery.docs.isNotEmpty) {
          targetDocId = userQuery.docs.first.id;
        }
      } catch (e) {
      debugPrint('[StaffRepo] ignored error: $e');
    }
    }

    final docRef = targetDocId.isNotEmpty ? _staffRef(libraryId).doc(targetDocId) : _staffRef(libraryId).doc();
    final newStaff = staff.copyWith(
      id: docRef.id,
      libraryId: libraryId,
      userId: targetDocId.isNotEmpty ? targetDocId : staff.userId,
    );
    await docRef.set(newStaff.toJson());

    // Only attempt master admin whitelist sync if role is explicitly Admin (Co-Owner).
    // Non-master branch owners do not have write access to global admin_whitelist,
    // so never fail the library staff creation if whitelist sync is denied.
    if (staff.role == StaffRole.admin) {
      try {
        final actorEmail = FirebaseAuth.instance.currentUser?.email?.trim();
        await AdminWhitelistService.addWhitelistedAdmin(
          staff.email,
          addedBy: (actorEmail != null && actorEmail.isNotEmpty) ? actorEmail : 'library_owner',
          notes: 'Co-Admin for Library $libraryId',
        );
      } catch (e) {
      debugPrint('[StaffRepo] ignored error: $e');
    }
    }
  }

  /// Ensures a staff record is keyed by the user's Auth UID so firestore.rules
  /// getStaff(libraryId) resolves successfully.
  Future<void> ensureStaffDocKeyedByUid(String libraryId, String uid, String email) async {
    try {
      final targetRef = _staffRef(libraryId).doc(uid);
      final targetDoc = await targetRef.get();
      if (targetDoc.exists) return; // already keyed by uid

      // Find by normalized email
      final emailQuery = await _staffRef(libraryId)
          .where('email', isEqualTo: email.trim().toLowerCase())
          .limit(1)
          .get();

      if (emailQuery.docs.isNotEmpty) {
        final oldDoc = emailQuery.docs.first;
        if (oldDoc.id != uid) {
          // Preferred path: invoke trusted backend claimStaffInvite Cloud Function
          // so firestore.rules can strictly forbid client-side privileged staff self-create.
          final claimedViaFunction = await _tryClaimInviteViaBackend(libraryId);
          if (claimedViaFunction) return;

          // Fallback for Spark projects without Cloud Functions deployed
          final data = Map<String, dynamic>.from(oldDoc.data());
          data['id'] = uid;
          data['userId'] = uid;
          data['updatedAt'] = DateTime.now().toIso8601String();
          await targetRef.set(data, SetOptions(merge: true));
          await oldDoc.reference.delete().catchError((_) {});
        }
      }
    } catch (e) {
      debugPrint('[StaffRepo] ignored error: $e');
    }
  }

  Future<bool> _tryClaimInviteViaBackend(String libraryId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return false;
      final idToken = await user.getIdToken();
      if (idToken == null || idToken.isEmpty) return false;
      final projectId = Firebase.app().options.projectId;
      if (projectId.isEmpty) return false;

      final uri = Uri.parse('https://us-central1-$projectId.cloudfunctions.net/claimStaffInvite');
      final res = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $idToken',
            },
            body: jsonEncode({
              'data': {'libraryId': libraryId},
            }),
          )
          .timeout(const Duration(seconds: 8));
      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        if (decoded is Map && decoded['result'] is Map) {
          return decoded['result']['claimed'] == true;
        }
      }
    } catch (e) {
      debugPrint('[StaffRepo] ignored error: $e');
    }
    return false;
  }

  /// Updates staff permissions and role; triggers forceLogoutAt when deactivated.
  Future<void> updateStaff(String libraryId, StaffModel staff) async {
    await _staffRef(libraryId).doc(staff.id).update({
      ...staff.toJson(),
      'updatedAt': DateTime.now().toIso8601String(),
    });
    if (!staff.isActive && staff.userId.isNotEmpty) {
      try {
        await _firestore.collection('users').doc(staff.userId).set({
          'forceLogoutAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      } catch (e) {
        if (kDebugMode) debugPrint('[StaffRepo] forceLogoutAt sync note: $e');
      }
    }
  }

  /// Removes a staff member and safely revokes their admin whitelist entry if applicable
  Future<void> removeStaff(
    String libraryId,
    String staffId,
    String email, {
    StaffRole? role,
  }) async {
    await _staffRef(libraryId).doc(staffId).delete();
    if (role == null || role == StaffRole.admin) {
      try {
        await AdminWhitelistService.removeWhitelistedAdmin(email);
      } catch (e) {
      debugPrint('[StaffRepo] ignored error: $e');
    }
    }
  }

  /// Fetches staff record for a specific user ID
  Future<StaffModel?> getStaffByUserId(String libraryId, String userId) async {
    final query = await _staffRef(libraryId).where('userId', isEqualTo: userId).limit(1).get();
    if (query.docs.isNotEmpty) {
      return StaffModel.fromJson({...query.docs.first.data(), 'id': query.docs.first.id});
    }
    return null;
  }
}
