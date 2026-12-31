import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/firestore_paths.dart';

enum AuditAction {
  created,
  updated,
  deleted,
  restored,
  login,
  logout,
  exported,
  imported,
  approved,
  rejected,
  voided,
  generated,
}

enum AuditEntity {
  student,
  seat,
  section,
  plan,
  payment,
  receipt,
  expense,
  recycleBin,
  request,
  announcement,
  holiday,
  settings,
  library,
  staff,
}

class AuditLogger {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Returns the correct scoped audit log collection reference for a library.
  /// Always writes to libraries/{libraryId}/audit_log so the AuditLogScreen
  /// can read from the correct path.
  CollectionReference<Map<String, dynamic>> _auditCollection(String? libraryId) {
    if (libraryId != null && libraryId.isNotEmpty) {
      return _firestore
          .collection(FirestorePaths.libraries)
          .doc(libraryId)
          .collection(FirestorePaths.auditLog);
    }
    // Fallback to top-level (should not normally happen)
    return _firestore.collection(FirestorePaths.auditLog);
  }

  /// Detects the active runtime platform for audit accountability (Web / Android / iOS / Desktop).
  static String detectPlatform() {
    if (kIsWeb) return 'Web';
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'Android';
      case TargetPlatform.iOS:
        return 'iOS';
      case TargetPlatform.windows:
        return 'Windows';
      case TargetPlatform.macOS:
        return 'macOS';
      case TargetPlatform.linux:
        return 'Linux';
      case TargetPlatform.fuchsia:
        return 'Fuchsia';
    }
  }

  /// Computes a clean `{field: {'from': old, 'to': new}}` diff map between two snapshots.
  static Map<String, Map<String, dynamic>> computeChanges(
    Map<String, dynamic> before,
    Map<String, dynamic> after, {
    List<String>? fields,
  }) {
    final keys = fields ?? {...before.keys, ...after.keys}.toList();
    final changes = <String, Map<String, dynamic>>{};
    for (final key in keys) {
      final oldVal = before[key];
      final newVal = after[key];
      if (_normalizeForDiff(oldVal) != _normalizeForDiff(newVal)) {
        changes[key] = {
          'from': _serializeForDiff(oldVal),
          'to': _serializeForDiff(newVal),
        };
      }
    }
    return changes;
  }

  static String _normalizeForDiff(dynamic v) {
    if (v == null) return '';
    if (v is Timestamp) return v.toDate().toIso8601String();
    if (v is DateTime) return v.toIso8601String();
    return v.toString().trim();
  }

  static dynamic _serializeForDiff(dynamic v) {
    if (v is Timestamp) return v.toDate().toIso8601String();
    if (v is DateTime) return v.toIso8601String();
    return v;
  }

  static Map<String, dynamic>? _sanitizeDetails(Map<String, dynamic>? details) {
    if (details == null) return null;
    final cleaned = <String, dynamic>{};
    for (final entry in details.entries) {
      if (entry.key == 'libraryId') continue;
      if (entry.value == null) continue;
      if (entry.value is String && (entry.value as String).trim().isEmpty) continue;
      cleaned[entry.key] = entry.value;
    }
    return cleaned.isEmpty ? null : cleaned;
  }

  /// Logs an audit event to the library-scoped Firestore audit log.
  /// [libraryId] must be provided so logs are scoped correctly per library.
  /// [correlationId] allows tying together multiple related operations across services.
  Future<void> log({
    required AuditAction action,
    required AuditEntity entityType,
    String? libraryId,
    String? entityId,
    String? entityName,
    String? correlationId,
    String? summary,
    String? reason,
    String? actorName,
    String? actorRole,
    String? platform,
    Map<String, dynamic>? details,
    Map<String, dynamic>? previousData,
    Map<String, Map<String, dynamic>>? changes,
  }) async {
    try {
      final user = _auth.currentUser;
      final userId = user?.uid ?? 'system';
      final userEmail = user?.email ?? '';

      String resolvedActorName = (actorName ?? user?.displayName ?? '').trim();
      String resolvedActorRole = (actorRole ?? '').trim();
      if (resolvedActorName.isEmpty || resolvedActorRole.isEmpty) {
        try {
          final prefs = await SharedPreferences.getInstance();
          if (resolvedActorName.isEmpty) {
            resolvedActorName = (prefs.getString('cached_user_name') ??
                    prefs.getString('user_name') ??
                    '')
                .trim();
          }
          if (resolvedActorRole.isEmpty) {
            resolvedActorRole = (prefs.getString('cached_staff_role') ??
                    prefs.getString('cached_user_role') ??
                    prefs.getString('user_role') ??
                    '')
                .trim();
          }
        } catch (e) {
          if (kDebugMode) debugPrint('[AuditLogger] cached actor lookup note: $e');
        }
      }
      if (resolvedActorName.isEmpty && userEmail.isNotEmpty) {
        resolvedActorName = userEmail.split('@').first;
      }
      if (resolvedActorRole.isEmpty) {
        resolvedActorRole = userId == 'system' ? 'System' : 'Admin';
      } else {
        resolvedActorRole =
            resolvedActorRole[0].toUpperCase() + resolvedActorRole.substring(1);
      }

      final sanitizedDetails = _sanitizeDetails(details);
      final resolvedPlatform = (platform != null && platform.isNotEmpty)
          ? platform
          : detectPlatform();

      await _auditCollection(libraryId).add({
        'action': action.name,
        'entityType': entityType.name,
        'entityId': entityId,
        'entityName': entityName,
        'userId': userId,
        'userEmail': userEmail,
        'actorName': resolvedActorName,
        'actorRole': resolvedActorRole,
        'platform': resolvedPlatform,
        if (summary != null && summary.trim().isNotEmpty) 'summary': summary.trim(),
        if (reason != null && reason.trim().isNotEmpty) 'reason': reason.trim(),
        if (changes != null && changes.isNotEmpty) 'changes': changes,
        'correlationId': correlationId,
        'timestamp': FieldValue.serverTimestamp(),
        'details': sanitizedDetails,
        'previousData': previousData,
      });
    } catch (e) {
      if (kDebugMode) debugPrint('Audit log failed: $e');
    }
  }

  /// Retrieves audit logs for a specific library with optional filtering.
  Future<List<Map<String, dynamic>>> getAuditLogs({
    required String libraryId,
    AuditEntity? entityType,
    DateTime? startDate,
    DateTime? endDate,
    int limit = 50,
    DocumentSnapshot? startAfter,
  }) async {
    try {
      Query query = _auditCollection(libraryId)
          .orderBy('timestamp', descending: true)
          .limit(limit);

      if (entityType != null) {
        query = query.where('entityType', isEqualTo: entityType.name);
      }

      if (startDate != null) {
        final startInclusive = DateTime(startDate.year, startDate.month, startDate.day, 0, 0, 0, 0);
        query = query.where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startInclusive));
      }

      if (endDate != null) {
        final endInclusive = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);
        query = query.where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(endInclusive));
      }

      if (startAfter != null) {
        query = query.startAfterDocument(startAfter);
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => {
        'id': doc.id,
        ...doc.data() as Map<String, dynamic>
      }).toList();
    } catch (e) {
      throw Exception('Failed to fetch audit logs. Please check your connection and try again.');
    }
  }
}
