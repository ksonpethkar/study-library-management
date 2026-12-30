import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/features/auth/services/admin_whitelist_service.dart';
import 'package:study_library/models/app_notification_model.dart';
import 'package:study_library/services/cloudflare_fcm_client.dart';
import 'package:study_library/services/notification_service.dart';

/// Stream of all notifications for the given library
final libraryNotificationsStreamProvider =
    StreamProvider.family<List<AppNotificationModel>, String>((ref, libraryId) {
  if (libraryId.isEmpty) return Stream.value(<AppNotificationModel>[]).asBroadcastStream();

  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('notifications')
      .orderBy('createdAt', descending: true)
      .limit(50)
      .snapshots()
      .handleError((_) {})
      .map((snap) => snap.docs.map((doc) => AppNotificationModel.fromFirestore(doc)).toList());
});

/// Helper to deduplicate notifications that share the same title and body.
/// Collapses duplicates, preserves unread status if any duplicate is unread,
/// and schedules background cleanup of orphan duplicate documents in Firestore.
List<AppNotificationModel> _deduplicateNotifications(List<AppNotificationModel> list, [String? libraryId]) {
  final Map<String, AppNotificationModel> uniqueMap = {};
  final List<String> orphanDocIds = [];

  for (final n in list) {
    // Clean string normalization: remove punctuation and emojis so minor variations match
    final cleanTitle = n.title.replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();
    final cleanBody = n.body.replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();
    final target = (n.targetUserId ?? '').trim().toLowerCase();
    final key = '${cleanTitle}_${cleanBody}_$target';

    if (!uniqueMap.containsKey(key)) {
      uniqueMap[key] = n;
    } else {
      final existing = uniqueMap[key]!;
      // Keep newer notification timestamp
      final keepNewer = n.createdAt.isAfter(existing.createdAt);
      // If either notification was marked read, honor read status
      final isRead = existing.read || n.read;

      final winner = keepNewer ? n : existing;
      final loser = keepNewer ? existing : n;

      uniqueMap[key] = winner.copyWith(read: isRead);
      orphanDocIds.add(loser.id);
    }
  }

  // Background self-healing: purge orphan duplicate documents from Firestore
  if (libraryId != null && libraryId.isNotEmpty && orphanDocIds.isNotEmpty) {
    Future.microtask(() async {
      try {
        final batch = FirebaseFirestore.instance.batch();
        for (final orphanId in orphanDocIds) {
          final ref = FirebaseFirestore.instance
              .collection('libraries')
              .doc(libraryId)
              .collection('notifications')
              .doc(orphanId);
          batch.delete(ref);
        }
        await batch.commit();
      } catch (_) {}
    });
  }

  return uniqueMap.values.toList();
}

/// Stream of admin-targeted notifications
final adminNotificationsStreamProvider = StreamProvider<List<AppNotificationModel>>((ref) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty || FirebaseAuth.instance.currentUser == null) {
    return Stream.value(<AppNotificationModel>[]).asBroadcastStream();
  }

  AppNotificationService._ensureLocalPrefsLoaded(libraryId, 'admin');

  return FirebaseFirestore.instance
      .collection('libraries')
      .doc(libraryId)
      .collection('notifications')
      .where('targetRole', isEqualTo: 'admin')
      .snapshots()
      .handleError((_) {})
      .map((snap) {
        final all = snap.docs.map((doc) => AppNotificationModel.fromFirestore(doc)).toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
        final filtered = all.where((n) {
          if (AppNotificationService.isLocallyDismissed(n.id)) return false;
          // Announcements written by Admin are targeted to students; never clutter Admin Bell unless explicitly targetRole == 'admin'
          if (n.type.toLowerCase() == 'announcement' && n.targetRole != 'admin') {
            return false;
          }
          if (n.actionRoute != null && n.actionRoute!.startsWith('/student') && n.targetRole != 'admin') {
            return false;
          }
          // Strict Admin Inbox Fence: only notifications explicitly addressed to 'admin'
          return n.targetRole == 'admin';
        }).map((n) {
          if (AppNotificationService.isLocallyRead(n.id)) {
            return n.copyWith(read: true);
          }
          return n;
        }).toList();
        return _deduplicateNotifications(filtered, libraryId);
      });
});

/// Unread admin notifications count for badges
final unreadAdminNotificationsCountProvider = Provider<int>((ref) {
  final notifsAsync = ref.watch(adminNotificationsStreamProvider);
  final notifs = notifsAsync.value ?? [];
  return notifs.where((n) => !n.isRead).length;
});

/// Stream of student-targeted notifications for the current student
final studentNotificationsStreamProvider =
    StreamProvider.family<List<AppNotificationModel>, String?>((ref, studentId) {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) return Stream.value(<AppNotificationModel>[]).asBroadcastStream();

  final authUid = FirebaseAuth.instance.currentUser?.uid;
  final effectiveId = (studentId != null && studentId.trim().isNotEmpty)
      ? studentId.trim()
      : authUid;

  // Pre-load local prefs
  AppNotificationService._ensureLocalPrefsLoaded(libraryId, effectiveId);

  // STRICT PRIVACY PROTECTION:
  // If signed out, return empty broadcast stream immediately to avoid permission-denied on logout.
  if (FirebaseAuth.instance.currentUser == null) {
    return Stream.value(<AppNotificationModel>[]).asBroadcastStream();
  }

  // If effectiveId is null or empty, only query public broadcast announcements
  // so Firestore rules never fail on restricted per-user/admin notifications.
  if (effectiveId == null || effectiveId.isEmpty) {
    return FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('notifications')
        .where('type', isEqualTo: 'announcement')
        .snapshots()
        .handleError((_) {})
        .map((snap) {
          final all = snap.docs.map((doc) => AppNotificationModel.fromFirestore(doc)).toList();
          all.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return all.where((n) {
            if (n.targetRole == 'admin') return false; // STRICT ROLE FENCE
            if (AppNotificationService.isLocallyDismissed(n.id)) return false;
            return n.targetRole == 'all' && (n.targetUserId == null || n.targetUserId!.isEmpty);
          }).map((n) {
            if (AppNotificationService.isLocallyRead(n.id)) {
              return n.copyWith(read: true);
            }
            return n;
          }).toList();
        });
  }

  final targetIds = <String>{
    effectiveId,
    if (authUid != null && authUid.isNotEmpty) authUid,
    if (studentId != null && studentId.trim().isNotEmpty) studentId.trim(),
  }.toList();

  // Merge strictly scoped personal stream(s) + public announcement stream
  // using zero-index single-field queries matching Firestore rules.
  return Stream<List<AppNotificationModel>>.multi((controller) {
    final Map<String, AppNotificationModel> personalMap = {};
    final Map<String, AppNotificationModel> broadcastMap = {};

    void emitMerged() {
      final combined = <String, AppNotificationModel>{
        ...broadcastMap,
        ...personalMap,
      };
      final all = combined.values.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

      final filtered = all.where((n) {
        if (n.targetRole == 'admin') return false;
        if (AppNotificationService.isLocallyDismissed(n.id)) return false;

        final metaStudentId = n.metadata['studentId']?.toString().trim();
        final metaUserId = (n.metadata['studentUserId'] ?? n.metadata['userId'])?.toString().trim();

        if (n.targetUserId != null && n.targetUserId!.trim().isNotEmpty) {
          final t = n.targetUserId!.trim();
          final matchesDirect = t == effectiveId ||
              (authUid != null && t == authUid) ||
              (studentId != null && t == studentId);
          if (matchesDirect) return true;
          if (studentId != null && metaStudentId != null && metaStudentId == studentId) return true;
          if (metaStudentId != null && metaStudentId == effectiveId) return true;
          if (authUid != null && metaUserId != null && metaUserId == authUid) return true;
          if (metaUserId != null && metaUserId == effectiveId) return true;
          return false;
        }

        if ((studentId != null && metaStudentId != null && metaStudentId == studentId) ||
            (authUid != null && metaUserId != null && metaUserId == authUid) ||
            ((metaStudentId != null && metaStudentId == effectiveId) ||
                (metaUserId != null && metaUserId == effectiveId))) {
          return true;
        }

        final personalTypes = {
          'payment',
          'receipt',
          'admission',
          'seat',
          'seat_change',
          'feedback',
          'feedback_reply',
          'expiry',
          'due',
          'renewal',
          'profile_update_request',
        };
        if (personalTypes.contains(n.type.toLowerCase())) {
          return false;
        }
        return n.targetRole == 'all' || n.targetRole == 'student' || n.type == 'announcement';
      }).map((n) {
        if (AppNotificationService.isLocallyRead(n.id)) {
          return n.copyWith(read: true);
        }
        return n;
      }).toList();

      if (!controller.isClosed) {
        controller.add(_deduplicateNotifications(filtered, libraryId));
      }
    }

    final notifsCol = FirebaseFirestore.instance
        .collection('libraries')
        .doc(libraryId)
        .collection('notifications');

    final subs = <StreamSubscription>[];

    subs.add(
      notifsCol.where('targetUserId', whereIn: targetIds).snapshots().listen(
        (snap) {
          personalMap.clear();
          for (final doc in snap.docs) {
            final model = AppNotificationModel.fromFirestore(doc);
            personalMap[doc.id] = model;
          }
          emitMerged();
        },
        onError: (_) => emitMerged(),
      ),
    );

    subs.add(
      notifsCol.where('type', isEqualTo: 'announcement').snapshots().listen(
        (snap) {
          broadcastMap.clear();
          for (final doc in snap.docs) {
            final model = AppNotificationModel.fromFirestore(doc);
            broadcastMap[doc.id] = model;
          }
          emitMerged();
        },
        onError: (_) => emitMerged(),
      ),
    );

    controller.onCancel = () async {
      for (final s in subs) {
        await s.cancel();
      }
    };
  }, isBroadcast: true);
});

class AppNotificationService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static final Set<String> _locallyReadIds = {};
  static final Set<String> _locallyDismissedIds = {};
  static String? _loadedScopeKey;

  static String _readKey(String libraryId, String? userId) =>
      'locally_read_notifs_${libraryId}_${userId ?? "all"}';
  static String _dismissKey(String libraryId, String? userId) =>
      'locally_dismissed_notifs_${libraryId}_${userId ?? "all"}';

  static Future<void> _ensureLocalPrefsLoaded(String libraryId, String? userId) async {
    final scopeKey = '${libraryId}_${userId ?? "all"}';
    if (_loadedScopeKey == scopeKey) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final readList = prefs.getStringList(_readKey(libraryId, userId)) ?? [];
      final dismissedList = prefs.getStringList(_dismissKey(libraryId, userId)) ?? [];
      _locallyReadIds
        ..clear()
        ..addAll(readList);
      _locallyDismissedIds
        ..clear()
        ..addAll(dismissedList);
      _loadedScopeKey = scopeKey;
    } catch (_) {}
  }

  static void _recordLocallyRead(String libraryId, String? userId, String id) {
    _locallyReadIds.add(id);
    SharedPreferences.getInstance().then((prefs) {
      final key = _readKey(libraryId, userId);
      final current = prefs.getStringList(key) ?? [];
      if (!current.contains(id)) {
        current.add(id);
        prefs.setStringList(key, current);
      }
    }).catchError((_) {});
  }

  static void _recordLocallyDismissed(String libraryId, String? userId, String id) {
    _locallyDismissedIds.add(id);
    _locallyReadIds.add(id); // Dismissed items are implicitly read
    SharedPreferences.getInstance().then((prefs) {
      final key = _dismissKey(libraryId, userId);
      final current = prefs.getStringList(key) ?? [];
      if (!current.contains(id)) {
        current.add(id);
        prefs.setStringList(key, current);
      }
    }).catchError((_) {});
  }

  @visibleForTesting
  static void recordLocallyRead(String libraryId, String? userId, String id) =>
      _recordLocallyRead(libraryId, userId, id);

  @visibleForTesting
  static void recordLocallyDismissed(String libraryId, String? userId, String id) =>
      _recordLocallyDismissed(libraryId, userId, id);

  @visibleForTesting
  static void clearLocalCachesForTest() {
    _locallyReadIds.clear();
    _locallyDismissedIds.clear();
    _loadedScopeKey = null;
  }

  static bool isLocallyDismissed(String id) => _locallyDismissedIds.contains(id);
  static bool isLocallyRead(String id) => _locallyReadIds.contains(id);

  /// Exposes deduplication logic to UI and stream consumers
  static List<AppNotificationModel> deduplicate(List<AppNotificationModel> list, [String? libraryId]) =>
      _deduplicateNotifications(list, libraryId);

  /// Dispatches a notification across the system:
  /// 1. Persists to Firestore `/libraries/{libId}/notifications`
  /// 2. Fires Android status bar notification with BigTextStyle short message
  static Future<String> sendNotification({
    required String libraryId,
    required String title,
    required String body,
    required String type, // 'payment', 'admission', 'seat', 'expiry', 'announcement', 'general'
    String targetRole = 'all', // 'admin', 'student', 'all'
    String? targetUserId,
    String? actionRoute,
    Map<String, dynamic>? metadata,
    String? notificationId,
  }) async {
    try {
      final cleanTitle = title.replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();
      final cleanBody = body.replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();

      // Deduplicate recent identical dispatches using scoped reads so students never fail admin rule fences
      if (libraryId.isNotEmpty && type != 'general' && targetUserId != null && targetUserId.isNotEmpty) {
        try {
          final recentSnap = await _firestore
              .collection('libraries')
              .doc(libraryId)
              .collection('notifications')
              .where('targetUserId', isEqualTo: targetUserId)
              .limit(25)
              .get();

          final isDuplicate = recentSnap.docs.any((d) {
            final dData = d.data();
            final dTitle = (dData['title'] ?? '').toString().replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();
            final dBody = (dData['body'] ?? '').toString().replaceAll(RegExp(r'[^\w\s]'), '').trim().toLowerCase();
            final dTarget = (dData['targetUserId'] ?? '').toString().trim();
            final dCreated = (dData['createdAt'] as Timestamp?)?.toDate();

            if (dTitle == cleanTitle && dBody == cleanBody) {
              if (dTarget == targetUserId || dTarget.isEmpty) {
                if (dCreated != null && DateTime.now().difference(dCreated).inMinutes < 60) {
                  return true;
                }
              }
            }
            return false;
          });

          if (isDuplicate) {
            if (kDebugMode) debugPrint('[NotificationService] Suppressed duplicate notification write: $title');
            return '';
          }
        } catch (_) {}
      }

      // Check automation rules & push channel configured in Communications Hub
      bool pushChannelEnabled = true;
      if (libraryId.isNotEmpty) {
        try {
          final commDoc = await _firestore
              .collection('libraries')
              .doc(libraryId)
              .collection('settings')
              .doc('communications')
              .get();
          final cData = commDoc.data();
          final channels = cData?['channels'] as Map<String, dynamic>?;
          if (channels != null) {
            pushChannelEnabled = channels['pushEnabled'] as bool? ?? true;
          }
          final rules = cData?['rules'] as Map<String, dynamic>?;
          if (rules != null) {
            final allEnabled = rules['allNotifications'] as bool? ?? true;
            if (!allEnabled) return '';

            final normalizedType = type.toLowerCase();
            final isAllowed = switch (normalizedType) {
              'admission' || 'new_registration' => rules['newStudentRequest'] as bool? ?? true,
              'expiry' || 'renewal_reminder' => (rules['planExpiring'] as bool? ?? true) &&
                  (rules['multiStageRenewals'] as bool? ?? true),
              'announcement' => rules['announcementPush'] as bool? ?? true,
              'payment' || 'receipt' => rules['paymentReceipts'] as bool? ?? true,
              'feedback' || 'seat_change' || 'profile_update_request' =>
                rules['studentIssuesAlert'] as bool? ?? true,
              _ => true,
            };
            if (!isAllowed) return '';
          }
        } catch (_) {}
      }

      final docRef = (notificationId != null && notificationId.isNotEmpty)
          ? _firestore.collection('libraries').doc(libraryId).collection('notifications').doc(notificationId)
          : _firestore.collection('libraries').doc(libraryId).collection('notifications').doc();

      final model = AppNotificationModel(
        id: docRef.id,
        title: title,
        body: body,
        type: type,
        read: false,
        createdAt: DateTime.now(),
        targetRole: targetRole,
        targetUserId: targetUserId,
        actionRoute: actionRoute,
        metadata: metadata ?? {},
      );

      await docRef.set(model.toFirestore(), SetOptions(merge: true));

      // Map every notification type to the exact Android channel + FCM priority by urgency.
      final normalizedType = type.trim().toLowerCase();
      final String channelId;
      final String fcmPriority;
      final String notificationPriority;
      switch (normalizedType) {
        case 'payment' || 'receipt' || 'expiry' || 'renewal_reminder' || 'quiet_desk_alert' || 'silent_alert' || 'admission' || 'new_registration':
          channelId = NotificationService.channelFeeAlerts; // Importance.max (sound + vibration + heads-up)
          fcmPriority = 'HIGH';
          notificationPriority = 'PRIORITY_MAX';
        case 'seat' || 'seat_change' || 'feedback' || 'feedback_reply' || 'silent_alert_resolved' || 'profile_update_request' || 'maintenance' || 'waiting_list':
          channelId = NotificationService.channelDeskAlerts; // Importance.high (vibration + badge)
          fcmPriority = 'HIGH';
          notificationPriority = 'PRIORITY_HIGH';
        case 'announcement' || 'holiday' || 'notice' || 'digest':
          channelId = NotificationService.channelAnnouncements; // Importance.defaultImportance (silent)
          fcmPriority = 'NORMAL';
          notificationPriority = 'PRIORITY_DEFAULT';
        default:
          channelId = NotificationService.channelGeneral; // Importance.high fallback
          fcmPriority = 'HIGH';
          notificationPriority = 'PRIORITY_HIGH';
      }

      // Strict Device-Role Fencing & Self-Notification Suppression:
      // Only show local Android status-bar notification on this device if the notification
      // is actually intended for this device's current user/role, and NOT initiated locally.
      // E.g., when an admin approves admission or assigns a desk, the student-targeted alert
      // ('targetRole == student') must NEVER buzz or show on the admin's phone!
      // Similarly, when a student submits an admission request, the admin-targeted alert
      // ('targetRole == admin') must NEVER show on the student's phone!
      bool shouldShowLocally = false;
      try {
        final prefs = await SharedPreferences.getInstance();
        final rawRole = prefs.getString('cached_current_user_role') ??
            prefs.getString('persisted_role');
        final currentEmail = FirebaseAuth.instance.currentUser?.email;
        final isWhitelisted = await AdminWhitelistService.isEmailWhitelisted(currentEmail);
        final currentRole = (rawRole == 'admin' || isWhitelisted) ? 'admin' : (rawRole ?? 'none');
        final currentUid = FirebaseAuth.instance.currentUser?.uid;
        final cachedStudentDocId = prefs.getString('cached_student_id') ??
            (libraryId.isNotEmpty && currentUid != null
                ? prefs.getString('cached_student_doc_id_${libraryId}_$currentUid')
                : null);

        // Strict Role Fences:
        if (currentRole == 'admin') {
          // If current device is logged in as admin:
          // NEVER show any student-targeted notification (admission approved, desk allocated, fee receipt, student announcements)
          if (targetRole == 'student') {
            shouldShowLocally = false;
          } else if (targetRole == 'admin') {
            // Admin alerts (e.g. new registration submitted, feedback received) only show locally
            // if not triggered by an action initiated by this admin.
            final initiatorUid = metadata?['initiatedBy']?.toString() ?? metadata?['userId']?.toString();
            final isSelfAction = (initiatorUid != null && initiatorUid == currentUid);
            shouldShowLocally = !isSelfAction;
          }
        } else if (currentRole == 'student') {
          // If current device is logged in as student:
          // NEVER show any admin-targeted notification!
          if (targetRole == 'admin') {
            shouldShowLocally = false;
          } else if (targetRole == 'student') {
            // A student alert only shows on this phone if directly targeted to THIS student
            final isDirectTarget = (targetUserId != null && targetUserId.isNotEmpty) &&
                (targetUserId == currentUid || (cachedStudentDocId != null && targetUserId == cachedStudentDocId));
            final initiatorUid = metadata?['initiatedBy']?.toString() ?? metadata?['userId']?.toString();
            final isSelfAction = (initiatorUid != null && initiatorUid == currentUid);
            shouldShowLocally = isDirectTarget && !isSelfAction;
          }
        }
      } catch (_) {
        shouldShowLocally = false;
      }

      if (shouldShowLocally && pushChannelEnabled) {
        await NotificationService.showNotification(
          title: title,
          body: body,
          channelId: channelId,
          payload: actionRoute,
        );
      }

      // Free Cloudflare Worker + FCM HTTP v1 closed-app push dispatch (non-blocking).
      if (pushChannelEnabled && libraryId.isNotEmpty) {
        unawaited(
          CloudflareFcmClient.sendPush(
            libraryId: libraryId,
            title: title,
            body: body,
            type: normalizedType,
            targetRole: targetRole,
            targetUserId: targetUserId,
            actionRoute: actionRoute,
            notificationId: docRef.id,
            channelId: channelId,
            priority: fcmPriority,
            notificationPriority: notificationPriority,
          ),
        );
      }

      return docRef.id;
    } catch (e) {
      if (kDebugMode) debugPrint('Error sending notification: $e');
      return '';
    }
  }

  /// Mark single notification as read (removes individual unread dot)
  static Future<void> markAsRead({
    required String libraryId,
    required String notificationId,
    String? targetUserId,
  }) async {
    _recordLocallyRead(libraryId, targetUserId, notificationId);
    try {
      final docRef = _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('notifications')
          .doc(notificationId);
      final snap = await docRef.get();
      final docTargetUserId = snap.data()?['targetUserId'] as String?;
      // Do not mutate shared broadcast docs globally for all students
      if (docTargetUserId == null || docTargetUserId.isEmpty) return;
      await docRef.update({'read': true, 'readAt': FieldValue.serverTimestamp()});
    } catch (e) {
      if (kDebugMode) debugPrint('Error marking notification as read: $e');
    }
  }

  /// Automatically marks admin notifications linked to a handled request as read
  /// so approved/rejected admission or update alerts do not remain stale in Unread.
  static Future<void> markRequestNotificationsAsRead({
    required String libraryId,
    required String requestId,
  }) async {
    if (libraryId.isEmpty || requestId.isEmpty) return;
    try {
      final snap = await _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('notifications')
          .where('read', isEqualTo: false)
          .get();

      for (final doc in snap.docs) {
        final data = doc.data();
        final meta = data['metadata'] as Map?;
        final metaReqId = (meta?['requestId'] ?? data['requestId'] ?? '').toString().trim();
        final role = (data['targetRole'] ?? 'all').toString().toLowerCase();
        if (metaReqId == requestId && (role == 'admin' || role == 'all')) {
          _recordLocallyRead(libraryId, null, doc.id);
          doc.reference.update({
            'read': true,
            'readAt': FieldValue.serverTimestamp(),
          }).catchError((_) {});
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error marking request notifications as read: $e');
    }
  }

  /// Mark all notifications as read for current viewer
  static Future<void> markAllAsRead({
    required String libraryId,
    required String targetRole,
    String? targetUserId,
    List<String>? notificationIds,
  }) async {
    // 1. Immediately mark provided notification IDs as read locally
    if (notificationIds != null && notificationIds.isNotEmpty) {
      for (final id in notificationIds) {
        _recordLocallyRead(libraryId, targetUserId, id);
      }
    }

    // 2. Resilient Firestore update per document (scoped for student readers so rules stay strict)
    try {
      final currentAuthUid = FirebaseAuth.instance.currentUser?.uid;
      final Query<Map<String, dynamic>> query;
      if (targetRole == 'student' && (targetUserId != null && targetUserId.isNotEmpty || currentAuthUid != null)) {
        final scopedIds = <String>{
          if (targetUserId != null && targetUserId.isNotEmpty) targetUserId,
          if (currentAuthUid != null && currentAuthUid.isNotEmpty) currentAuthUid,
        }.toList();
        query = _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('notifications')
            .where('targetUserId', whereIn: scopedIds);
      } else {
        query = _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('notifications')
            .where('read', isEqualTo: false);
      }

      final snap = await query.get();

      for (final doc in snap.docs) {
        final data = doc.data();
        final role = data['targetRole'] as String? ?? 'all';
        if (role != targetRole && role != 'all') {
          continue;
        }

        if (targetUserId != null && targetUserId.isNotEmpty) {
          final dTarget = data['targetUserId'] as String?;
          final metaStudentId = (data['metadata'] as Map?)?['studentId'] as String?;
          final metaUserId = (data['metadata'] as Map?)?['studentUserId'] as String?;

          final matches = dTarget == null ||
              dTarget.isEmpty ||
              dTarget == targetUserId ||
              (currentAuthUid != null && dTarget == currentAuthUid) ||
              (metaStudentId != null && (metaStudentId == targetUserId || metaStudentId == currentAuthUid)) ||
              (metaUserId != null && (metaUserId == targetUserId || metaUserId == currentAuthUid));

          if (!matches) continue;
        }

        _recordLocallyRead(libraryId, targetUserId, doc.id);
        doc.reference.update({'read': true, 'readAt': FieldValue.serverTimestamp()}).catchError((_) {});
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error marking all notifications as read: $e');
    }
  }

  /// Delete notification or dismiss it permanently
  static Future<void> deleteNotification({
    required String libraryId,
    required String notificationId,
    String? targetUserId,
  }) async {
    _recordLocallyDismissed(libraryId, targetUserId, notificationId);
    try {
      final docRef = _firestore
          .collection('libraries')
          .doc(libraryId)
          .collection('notifications')
          .doc(notificationId);
      final snap = await docRef.get();
      final docTargetUserId = snap.data()?['targetUserId'] as String?;
      // Do not delete shared broadcast docs globally for all students
      if (docTargetUserId == null || docTargetUserId.isEmpty) return;
      await docRef.delete();
    } catch (e) {
      if (kDebugMode) debugPrint('Error deleting notification: $e');
    }
  }

  /// Permanently removes all read notifications for this user/role
  static Future<void> clearAllRead({
    required String libraryId,
    required String targetRole,
    String? targetUserId,
    List<String>? readNotificationIds,
  }) async {
    // 1. Immediately record read notification IDs as dismissed locally
    if (readNotificationIds != null && readNotificationIds.isNotEmpty) {
      for (final id in readNotificationIds) {
        _recordLocallyDismissed(libraryId, targetUserId, id);
      }
    }

    // 2. Resilient Firestore delete per document (scoped for student readers so rules stay strict)
    try {
      final currentAuthUid = FirebaseAuth.instance.currentUser?.uid;
      final Query<Map<String, dynamic>> query;
      if (targetRole == 'student' && (targetUserId != null && targetUserId.isNotEmpty || currentAuthUid != null)) {
        final scopedIds = <String>{
          if (targetUserId != null && targetUserId.isNotEmpty) targetUserId,
          if (currentAuthUid != null && currentAuthUid.isNotEmpty) currentAuthUid,
        }.toList();
        query = _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('notifications')
            .where('targetUserId', whereIn: scopedIds);
      } else {
        query = _firestore
            .collection('libraries')
            .doc(libraryId)
            .collection('notifications')
            .where('read', isEqualTo: true);
      }

      final snap = await query.get();

      for (final doc in snap.docs) {
        final data = doc.data();
        final role = data['targetRole'] as String? ?? 'all';
        if (role != targetRole && role != 'all') {
          continue;
        }

        if (targetUserId != null && targetUserId.isNotEmpty) {
          final dTarget = data['targetUserId'] as String?;
          final metaStudentId = (data['metadata'] as Map?)?['studentId'] as String?;
          final metaUserId = (data['metadata'] as Map?)?['studentUserId'] as String?;

          final matches = dTarget == null ||
              dTarget.isEmpty ||
              dTarget == targetUserId ||
              (currentAuthUid != null && dTarget == currentAuthUid) ||
              (metaStudentId != null && (metaStudentId == targetUserId || metaStudentId == currentAuthUid)) ||
              (metaUserId != null && (metaUserId == targetUserId || metaUserId == currentAuthUid));

          if (!matches) continue;
        }

        _recordLocallyDismissed(libraryId, targetUserId, doc.id);
        doc.reference.delete().catchError((_) {});
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Error clearing read notifications: $e');
    }
  }
}

/// Acknowledged state of dynamic administrative system alerts (Pending applications, Expiring plans)
class SystemAlertsState {
  final int acknowledgedPendingCount;
  final int acknowledgedRenewalsCount;

  const SystemAlertsState({
    this.acknowledgedPendingCount = 0,
    this.acknowledgedRenewalsCount = 0,
  });

  SystemAlertsState copyWith({
    int? acknowledgedPendingCount,
    int? acknowledgedRenewalsCount,
  }) {
    return SystemAlertsState(
      acknowledgedPendingCount: acknowledgedPendingCount ?? this.acknowledgedPendingCount,
      acknowledgedRenewalsCount: acknowledgedRenewalsCount ?? this.acknowledgedRenewalsCount,
    );
  }
}

/// Notifier to track and persist acknowledged system alert counts across app sessions
class SystemAlertsNotifier extends StateNotifier<SystemAlertsState> {
  final String libraryId;
  static final Map<String, SystemAlertsState> _cache = {};

  SystemAlertsNotifier(this.libraryId)
      : super(_cache[libraryId] ?? const SystemAlertsState()) {
    _loadFromPrefs();
  }

  Future<void> _loadFromPrefs() async {
    if (libraryId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final ackPending = prefs.getInt('ack_pending_$libraryId') ?? 0;
      final ackRenewals = prefs.getInt('ack_renewals_$libraryId') ?? 0;
      final loaded = SystemAlertsState(
        acknowledgedPendingCount: ackPending,
        acknowledgedRenewalsCount: ackRenewals,
      );
      _cache[libraryId] = loaded;
      state = loaded;
    } catch (e) {
      if (kDebugMode) debugPrint('Error loading system alerts state: $e');
    }
  }

  Future<void> acknowledgePending(int count) async {
    state = state.copyWith(acknowledgedPendingCount: count);
    if (libraryId.isEmpty) return;
    _cache[libraryId] = state;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('ack_pending_$libraryId', count);
    } catch (_) {}
  }

  Future<void> acknowledgeRenewals(int count) async {
    state = state.copyWith(acknowledgedRenewalsCount: count);
    if (libraryId.isEmpty) return;
    _cache[libraryId] = state;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('ack_renewals_$libraryId', count);
    } catch (_) {}
  }

  Future<void> acknowledgeAll({required int pendingCount, required int renewalsCount}) async {
    state = SystemAlertsState(
      acknowledgedPendingCount: pendingCount,
      acknowledgedRenewalsCount: renewalsCount,
    );
    if (libraryId.isEmpty) return;
    _cache[libraryId] = state;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('ack_pending_$libraryId', pendingCount);
      await prefs.setInt('ack_renewals_$libraryId', renewalsCount);
    } catch (_) {}
  }

  /// Sync downward if actual counts reduced below acknowledged counts
  void syncCounts({required int currentPending, required int currentRenewals}) {
    var updated = false;
    var newPending = state.acknowledgedPendingCount;
    var newRenewals = state.acknowledgedRenewalsCount;

    if (currentPending < newPending) {
      newPending = currentPending;
      updated = true;
    }
    if (currentRenewals < newRenewals) {
      newRenewals = currentRenewals;
      updated = true;
    }

    if (updated) {
      state = SystemAlertsState(
        acknowledgedPendingCount: newPending,
        acknowledgedRenewalsCount: newRenewals,
      );
      _cache[libraryId] = state;
      if (libraryId.isNotEmpty) {
        SharedPreferences.getInstance().then((prefs) {
          prefs.setInt('ack_pending_$libraryId', newPending);
          prefs.setInt('ack_renewals_$libraryId', newRenewals);
        }).catchError((_) {});
      }
    }
  }
}

final systemAlertsProvider =
    StateNotifierProvider.family<SystemAlertsNotifier, SystemAlertsState, String>(
  (ref, libraryId) => SystemAlertsNotifier(libraryId),
);

