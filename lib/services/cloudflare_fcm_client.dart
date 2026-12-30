import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Zero-cost closed-app FCM HTTP v1 push client backed by a Cloudflare Worker.
/// Works on Firebase Spark (Free) plan — no Cloud Functions / Blaze upgrade required.
class CloudflareFcmClient {
  CloudflareFcmClient._();

  static const String _envWorkerUrl = String.fromEnvironment('FCM_PUSH_WORKER_URL');
  static const String _envSharedSecret = String.fromEnvironment('FCM_PUSH_SHARED_SECRET');

  static final Map<String, String> _cachedUrls = {};

  /// Non-blocking push dispatch. Never throws or blocks normal Firestore writes.
  static Future<bool> sendPush({
    required String libraryId,
    required String title,
    required String body,
    required String type,
    required String targetRole,
    String? targetUserId,
    String? actionRoute,
    String? notificationId,
    String? channelId,
    String? priority,
    String? notificationPriority,
    String? workerUrlOverride,
  }) async {
    try {
      final workerUrl = await _resolveWorkerUrl(libraryId, override: workerUrlOverride);
      if (workerUrl.isEmpty) return false;

      // Optional single-student direct FCM token lookup when targeting one user
      String? targetToken;
      if (targetRole == 'student' && targetUserId != null && targetUserId.isNotEmpty) {
        targetToken = await _lookupUserFcmToken(targetUserId);
      }

      final idToken = await FirebaseAuth.instance.currentUser?.getIdToken();
      final headers = <String, String>{
        'Content-Type': 'application/json',
        if (idToken != null && idToken.isNotEmpty) 'Authorization': 'Bearer $idToken',
        if (_envSharedSecret.isNotEmpty) 'X-Push-Secret': _envSharedSecret,
      };

      final response = await http
          .post(
            Uri.parse(workerUrl),
            headers: headers,
            body: jsonEncode({
              'libraryId': libraryId,
              'title': title,
              'body': body,
              'type': type,
              'targetRole': targetRole,
              if (targetToken != null && targetToken.isNotEmpty) 'targetToken': targetToken,
              if (actionRoute != null && actionRoute.isNotEmpty) 'actionRoute': actionRoute,
              if (notificationId != null && notificationId.isNotEmpty) 'notificationId': notificationId,
              if (channelId != null && channelId.isNotEmpty) 'channelId': channelId,
              if (priority != null && priority.isNotEmpty) 'priority': priority,
              if (notificationPriority != null && notificationPriority.isNotEmpty)
                'notificationPriority': notificationPriority,
            }),
          )
          .timeout(const Duration(seconds: 6));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return true;
      }
      if (kDebugMode) {
        debugPrint('[CloudflareFcmClient] Push failed (${response.statusCode}): ${response.body}');
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('[CloudflareFcmClient] Push error (non-fatal): $e');
      }
      return false;
    }
  }

  static Future<String> _resolveWorkerUrl(String libraryId, {String? override}) async {
    if (override != null && override.trim().isNotEmpty) {
      return override.trim();
    }
    if (_envWorkerUrl.trim().isNotEmpty) {
      return _envWorkerUrl.trim();
    }
    if (libraryId.isEmpty) return '';
    if (_cachedUrls.containsKey(libraryId)) return _cachedUrls[libraryId]!;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('libraries')
          .doc(libraryId)
          .collection('settings')
          .doc('communications')
          .get();
      final url = (doc.data()?['fcmPushWorkerUrl'] ?? '').toString().trim();
      _cachedUrls[libraryId] = url;
      return url;
    } catch (_) {
      return '';
    }
  }

  static Future<String?> _lookupUserFcmToken(String userId) async {
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(userId).get();
      final token = (doc.data()?['fcmToken'] ?? '').toString().trim();
      return token.isNotEmpty ? token : null;
    } catch (_) {
      return null;
    }
  }

  static void clearCache() => _cachedUrls.clear();
}
