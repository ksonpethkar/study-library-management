import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:study_library/core/security/audit_logger.dart';
import 'package:study_library/services/remote_config_service.dart';

class AdminWhitelistService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final CollectionReference<Map<String, dynamic>> _whitelistRef =
      _firestore.collection('admin_whitelist');

  /// Compile-time fallback — only used if Firestore app_config is unreachable.
  /// In production, master admin emails are read from Firestore app_config/default.
  static Set<String> get _fallbackMasterEmails =>
      TenantConfig.fallbackMasterAdminEmails;

  /// Cached master admin emails (loaded once from Firestore).
  static Set<String>? _cachedMasterEmails;

  /// Clears cached master admin emails so the next check reloads from Firestore.
  static void clearCache() {
    _cachedMasterEmails = null;
  }

  /// Synchronous check using cached or compile-time master admin emails.
  static bool isMasterAdmin(String? email) {
    if (email == null || email.trim().isEmpty) return false;
    final norm = email.trim().toLowerCase();
    return (_cachedMasterEmails ?? _fallbackMasterEmails).contains(norm);
  }

  /// Load master admin emails from Firestore app_config, falling back to compile-time set.
  static Future<Set<String>> _getMasterEmails() async {
    if (_cachedMasterEmails != null) return _cachedMasterEmails!;
    try {
      final doc = await _firestore.collection('app_config').doc('default').get();
      final rawEmails = doc.data()?['masterAdminEmails'];
      if (doc.exists && rawEmails is List) {
        final list = rawEmails
            .map((e) => e.toString().trim().toLowerCase())
            .toSet();
        if (list.isNotEmpty) {
          _cachedMasterEmails = list;
          return list;
        }
      }
    } catch (_) { /* intentionally silent */ }
    _cachedMasterEmails = _fallbackMasterEmails;
    return _fallbackMasterEmails;
  }

  /// Check if an email is authorized to act as or create an admin account.
  static Future<bool> isEmailWhitelisted(String? email) async {
    if (email == null || email.trim().isEmpty) return false;
    final normalized = email.trim().toLowerCase();

    // 0. Primary master admin failsafe (loaded from Firestore app_config)
    final masterEmails = await _getMasterEmails();
    if (masterEmails.contains(normalized)) {
      return true;
    }

    try {
      // 1. Direct check in admin_whitelist collection
      final doc = await _whitelistRef.doc(normalized).get();
      if (doc.exists && (doc.data()?['isActive'] ?? true) == true) {
        return true;
      }

      // 1b. Check if email matches the default official library email
      final defaultLibDoc = await _firestore
          .collection('libraries')
          .doc(RemoteConfigService.defaultLibraryId)
          .get();
      if (defaultLibDoc.exists && defaultLibDoc.data() != null) {
        final libEmail = (defaultLibDoc.data()!['email'] as String?)?.trim().toLowerCase();
        if (libEmail != null && libEmail.isNotEmpty && libEmail == normalized) {
          return true;
        }
      }

      // 1c. Multi-tenant check: email belongs to ANY library's official email or active staff
      final matchingLibs = await _firestore
          .collection('libraries')
          .where('email', isEqualTo: normalized)
          .limit(1)
          .get();
      if (matchingLibs.docs.isNotEmpty) {
        return true;
      }

      final matchingStaff = await _firestore
          .collectionGroup('staff')
          .where('email', isEqualTo: normalized)
          .where('isActive', isEqualTo: true)
          .limit(1)
          .get();
      if (matchingStaff.docs.isNotEmpty) {
        return true;
      }

      return false;
    } catch (e) {
      // If permission error or offline, fallback safely
      return false;
    }
  }

  /// Add an approved admin email
  static Future<void> addWhitelistedAdmin(
    String email, {
    required String addedBy,
    String? notes,
  }) async {
    final normalized = email.trim().toLowerCase();
    await _whitelistRef.doc(normalized).set({
      'email': normalized,
      'addedBy': addedBy,
      'notes': notes ?? '',
      'isActive': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    AuditLogger().log(
      action: AuditAction.created,
      entityType: AuditEntity.settings,
      libraryId: RemoteConfigService.defaultLibraryId,
      entityId: normalized,
      entityName: normalized,
      summary: 'Added whitelisted admin: $normalized',
      details: {'email': normalized, 'addedBy': addedBy},
    ).ignore();
  }

  /// Remove or deactivate a whitelisted admin email (blocks self-lockout).
  static Future<void> removeWhitelistedAdmin(String email) async {
    final normalized = email.trim().toLowerCase();
    final currentEmail = FirebaseAuth.instance.currentUser?.email?.trim().toLowerCase();
    if (currentEmail != null && currentEmail.isNotEmpty && currentEmail == normalized) {
      throw Exception('You cannot remove your own currently signed-in admin email.');
    }
    await _whitelistRef.doc(normalized).delete();
    AuditLogger().log(
      action: AuditAction.deleted,
      entityType: AuditEntity.settings,
      libraryId: RemoteConfigService.defaultLibraryId,
      entityId: normalized,
      entityName: normalized,
      summary: 'Removed whitelisted admin: $normalized',
      details: {'email': normalized},
    ).ignore();
  }

  /// Stream of all whitelisted admin emails
  static Stream<List<Map<String, dynamic>>> streamWhitelistedAdmins() {
    return _whitelistRef.snapshots().map((snap) {
      return snap.docs.map((doc) => {...doc.data(), 'id': doc.id}).toList();
    });
  }
}
