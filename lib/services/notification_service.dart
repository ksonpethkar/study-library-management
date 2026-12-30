import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/utils/permission_utils.dart';
import 'package:study_library/core/utils/seat_helper.dart';
import 'package:study_library/core/router/app_router.dart';

/// Top-level background message handler (must be top-level function, registered before runApp)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) debugPrint('FCM background message: ${message.messageId}');
}

class NotificationService {
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  // Channels
  static const String channelFeeAlerts = 'fee_alerts';
  static const String channelAnnouncements = 'announcements';
  static const String channelDeskAlerts = 'desk_alerts';
  static const String channelGeneral = 'study_library_channel';

  /// Call once from main.dart after Firebase.initializeApp()
  static Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    // Background handler is registered before runApp() in main.dart; re-register safely if needed
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // Request permission (Android 13+ and iOS) safely
    try {
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('FCM cold-start requestPermission suppressed: $e');
    }

    // Init local notifications with monochrome silhouette icon (Android 12+ compliant)
    const androidSettings = AndroidInitializationSettings('@drawable/ic_stat_notification');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(android: androidSettings, iOS: iosSettings);
    await _localNotifications.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final payload = response.payload;
        if (payload != null && payload.startsWith('/')) {
          navigateViaRoot(payload);
        }
      },
    );

    // Create Notification Channels for Android 8.0+
    if (!kIsWeb && Platform.isAndroid) {
      final androidImplementation = _localNotifications.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

      if (androidImplementation != null) {
        // Channel 1: Critical Fee & Expiry Alerts
        await androidImplementation.createNotificationChannel(
          const AndroidNotificationChannel(
            channelFeeAlerts,
            'Fee Due & Expiry Alerts',
            description: 'Critical reminders for membership validity, seat expiry, and renewals',
            importance: Importance.max,
            enableVibration: true,
            playSound: true,
            showBadge: true,
          ),
        );

        // Channel 2: Announcements
        await androidImplementation.createNotificationChannel(
          const AndroidNotificationChannel(
            channelAnnouncements,
            'Library Announcements',
            description: 'Notices, holiday alerts, and library rules updates',
            importance: Importance.defaultImportance,
            enableVibration: false,
            showBadge: true,
          ),
        );

        // Channel 3: Membership & Desk Alerts
        await androidImplementation.createNotificationChannel(
          const AndroidNotificationChannel(
            channelDeskAlerts,
            'Membership & Desk Alerts',
            description: 'Seat allocation confirmations and operational notices',
            importance: Importance.high,
            enableVibration: true,
            showBadge: true,
          ),
        );

        // Channel 4: General / Fallback
        await androidImplementation.createNotificationChannel(
          const AndroidNotificationChannel(
            channelGeneral,
            'General Notifications',
            description: 'General system and desk notices',
            importance: Importance.high,
            showBadge: true,
          ),
        );
      }
    }

    // Show notification when app is in foreground — strictly gated by active device role & recipient ID
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final notification = message.notification;
      if (notification == null) return;

      final canDisplay = await _shouldDisplayIncomingPush(message.data);
      if (!canDisplay) return;

      final channelId = (message.data['channelId'] ??
              message.data['channel_id'] ??
              channelFeeAlerts)
          .toString();
      final routePayload = _extractValidActionRoute(message.data) ?? '';
      _showLocalNotification(
        title: notification.title ?? 'Library Notice',
        body: notification.body ?? '',
        payload: routePayload,
        channelId: channelId,
      );
    });

    // Handle FCM notification taps when app is in background or terminated
    FirebaseMessaging.onMessageOpenedApp.listen(_handleRemoteMessageTap);
    try {
      final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
      if (initialMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _handleRemoteMessageTap(initialMessage);
        });
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[NotificationService] getInitialMessage note: $e');
    }

    // NF-3: Listen for token rotation and keep Firestore user doc in sync
    // ignore: deprecated_member_use
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      if (kDebugMode) debugPrint('[NotificationService] FCM token refreshed: $newToken');
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set({
              'fcmToken': newToken,
              'tokenUpdatedAt': FieldValue.serverTimestamp(),
            }, SetOptions(merge: true))
            .catchError((e) {
              if (kDebugMode) debugPrint('[NotificationService] Failed to sync refreshed FCM token: $e');
            });
      }
    });

    // Also sync FCM token for already-signed-in users on cold start (non-blocking)
    unawaited(syncTokenForCurrentUser());
  }

  /// Non-blocking FCM token + topic sync for auto-logged-in sessions on app startup.
  static Future<void> syncTokenForCurrentUser() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      final token = await getToken();
      if (token != null && token.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .set({
              'fcmToken': token,
              'tokenUpdatedAt': FieldValue.serverTimestamp(),
            }, SetOptions(merge: true));
      }
      // Also re-sync library FCM topic subscriptions on every cold start so
      // upgraded / auto-logged-in devices never silently miss closed-app pushes.
      final prefs = await SharedPreferences.getInstance();
      final libId = (prefs.getString('cached_current_library_id') ??
              prefs.getString('persisted_library_id') ??
              '')
          .trim();
      final role = (prefs.getString('cached_current_user_role') ??
              prefs.getString('persisted_role') ??
              '')
          .trim()
          .toLowerCase();
      if (libId.isNotEmpty && (role == 'admin' || role == 'student')) {
        await subscribeToLibraryTopics(
          libraryId: libId,
          isAdmin: role == 'admin',
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[NotificationService] Auto-login token sync note: $e');
    }
  }

  static String? _extractValidActionRoute(Map<String, dynamic> data) {
    final raw = (data['actionRoute'] ?? '').toString().trim();
    if (raw.startsWith('/')) return raw;
    return null;
  }

  static void _handleRemoteMessageTap(RemoteMessage message) {
    final route = _extractValidActionRoute(message.data);
    if (route != null) {
      navigateViaRoot(route);
    }
  }

  static Future<bool> _shouldDisplayIncomingPush(Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final role = prefs.getString('cached_current_user_role') ??
          prefs.getString('persisted_role') ??
          'none';
      if (role == 'none') return false;

      final targetRole = (data['targetRole'] ?? '').toString().toLowerCase();
      final msgType = (data['type'] ?? '').toString().toLowerCase();
      final actionRoute = (data['actionRoute'] ?? '').toString().toLowerCase();
      final targetUserId = (data['targetUserId'] ?? '').toString().trim();

      if (role == 'admin') {
        if (targetRole == 'student' ||
            targetRole == 'all' ||
            msgType == 'announcement' ||
            actionRoute.startsWith('/student')) {
          return false;
        }
        return targetRole == 'admin';
      }

      if (role == 'student') {
        if (targetRole == 'admin' || actionRoute.startsWith('/admin')) {
          return false;
        }
        if (targetUserId.isNotEmpty) {
          final currentUid = FirebaseAuth.instance.currentUser?.uid;
          final libId = prefs.getString('cached_current_library_id') ?? '';
          final cachedDocId = (libId.isNotEmpty && currentUid != null)
              ? prefs.getString('cached_student_doc_id_${libId}_$currentUid')
              : null;
          if (targetUserId != currentUid && targetUserId != cachedDocId) {
            return false;
          }
        }
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> _showLocalNotification({
    required String title,
    required String body,
    String? payload,
    String channelId = channelFeeAlerts,
    int? badgeNumber,
  }) async {
    await showNotification(
      title: title,
      body: body,
      payload: payload,
      channelId: channelId,
      badgeNumber: badgeNumber,
    );
  }

  /// Public API to dispatch rich notifications to Android status bar with short message & app icon badge
  static Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
    String channelId = channelFeeAlerts,
    int? badgeNumber,
  }) async {
    // FlutterLocalNotificationsPlugin is only initialized on native mobile platforms in main.dart
    if (kIsWeb) return;
    if (!_initialized) {
      await initialize();
    }

    // BigTextStyleInformation ensures the short message is rendered clearly without truncation in the Android notification shade
    final bigTextStyle = BigTextStyleInformation(
      body,
      contentTitle: title,
      summaryText: 'Study Library',
    );

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelId == channelFeeAlerts
          ? 'Fee Due & Expiry Alerts'
          : (channelId == channelAnnouncements ? 'Library Announcements' : 'Library Alerts'),
      channelDescription: 'Library membership, fee receipts and seat notifications',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@drawable/ic_stat_notification',
      showWhen: true,
      styleInformation: bigTextStyle,
      number: badgeNumber,
    );
    const iosDetails = DarwinNotificationDetails();
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _localNotifications.show(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
  }

  static const int _morningBriefingNotificationId = 88001;
  static const int _autoMorningQuoteNotificationId = 88002;

  static const List<String> _morningStudyQuotes = [
    'Small daily focus sessions build big exam results. Your desk is ready for today!',
    'Discipline is choosing between what you want now and what you want most. Stay focused!',
    'One focused hour today is worth three distracted hours tomorrow. Make today count!',
    'Success is the sum of small efforts repeated day in and day out.',
    'Quiet desk, calm mind, clear target. You are closer to your goal than yesterday!',
    'Start before you feel ready — momentum follows action.',
    'Your future self will thank you for the pages you master today.',
    'Consistency beats intensity. Show up at your desk and trust the process.',
    'Every concept you revise today is one less worry on exam day.',
    'Stay patient, stay humble, and let your daily preparation speak for itself.',
    'Focus on progress, not perfection. Complete one topic at a time.',
    'Great achievements begin with a quiet morning and a clear study plan.',
    'Protect your study hours today — distractions can wait, your dreams cannot.',
    'Hard work in silence lets your results make the noise.',
    'Turn today\'s effort into tomorrow\'s confidence. Happy studying!',
    'A calm mind absorbs faster. Breathe deep and begin your first focus block.',
    'Every mock test and revision note brings you one step closer to selection.',
    'Don\'t watch the clock; do what it does — keep moving forward.',
    'You don\'t need to finish everything today, just give your best to today\'s topics.',
    'Excellence is not an act, it is a daily habit built at your study desk.',
    'Believe in your preparation and keep showing up — results are built quietly.',
    'One chapter, one practice set, one revision at a time. You\'ve got this!',
    'Clarity comes from practice. Open your books and start strong this morning!',
    'Your seat is waiting, your goals are clear — make this morning productive.',
    'Stay hungry to learn, stay calm under pressure, and keep pushing forward.',
    'Today is a fresh chance to master what felt difficult yesterday.',
    'Focus on what you can control right now: this page, this hour, this effort.',
    'Dream big, plan well, and execute quietly every single day.',
    'Steady effort every morning turns tough syllabi into easy wins.',
    'Keep going — the toughest chapters always reward the most persistent students.',
  ];

  /// Automatically schedules a rotating daily morning motivational quote for students
  /// on Android without requiring any admin configuration or student settings toggle.
  static Future<void> ensureAutoMorningMotivation({String? libraryName}) async {
    if (kIsWeb) return;
    try {
      if (!_initialized) {
        await initialize();
      }
      final now = DateTime.now();
      final dayKey = '${now.year}-${now.month}-${now.day}';
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getString('auto_morning_quote_day_key') == dayKey) return;

      final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
      final quote = _morningStudyQuotes[dayOfYear % _morningStudyQuotes.length];
      final libLabel = (libraryName != null && libraryName.trim().isNotEmpty)
          ? libraryName.trim()
          : 'Study Library';

      const androidDetails = AndroidNotificationDetails(
        channelAnnouncements,
        'Library Announcements',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        icon: '@drawable/ic_stat_notification',
      );
      const details = NotificationDetails(
        android: androidDetails,
        iOS: DarwinNotificationDetails(),
      );

      await _localNotifications.cancel(id: _autoMorningQuoteNotificationId);
      await _localNotifications.periodicallyShow(
        id: _autoMorningQuoteNotificationId,
        title: '☀️ Good Morning from $libLabel',
        body: quote,
        repeatInterval: RepeatInterval.daily,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      await prefs.setString('auto_morning_quote_day_key', dayKey);
    } catch (e) {
      if (kDebugMode) debugPrint('[NotificationService] Auto morning quote skipped: $e');
    }
  }

  /// Opt-in offline daily study reminder using flutter_local_notifications (free, no Blaze needed).
  static Future<void> setDailyMorningBriefing({
    required bool enabled,
    required String examName,
    int? daysLeft,
    String? seatLabel,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('student_daily_morning_briefing', enabled);
    if (kIsWeb) return;
    try {
      await _localNotifications.cancel(id: _morningBriefingNotificationId);
      if (!enabled) return;

      final examPart = examName.isNotEmpty
          ? (daysLeft != null && daysLeft >= 0
              ? '$daysLeft day${daysLeft == 1 ? '' : 's'} left for $examName'
              : 'Target: $examName')
          : 'Your daily study goals are ready';
      final seatPart = (seatLabel != null && seatLabel.isNotEmpty)
          ? ' • ${SeatHelper.formatDeskLabel(rawLabel: seatLabel)} is waiting'
          : '';

      const androidDetails = AndroidNotificationDetails(
        channelGeneral,
        'General Alerts',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        icon: '@drawable/ic_stat_notification',
      );
      const details = NotificationDetails(
        android: androidDetails,
        iOS: DarwinNotificationDetails(),
      );

      await _localNotifications.periodicallyShow(
        id: _morningBriefingNotificationId,
        title: '🎯 Daily Study Briefing',
        body: '$examPart$seatPart',
        repeatInterval: RepeatInterval.daily,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('[NotificationService] Daily briefing schedule skipped: $e');
    }
  }

  /// Get the FCM registration token for this device.
  /// firebase_messaging v17: uses register() + onRegistered stream.
  /// Store the returned token in Firestore for targeted push notifications.
  static Future<String?> getToken() async {
    try {
      if (!kIsWeb && Platform.isIOS) {
        await FirebaseMessaging.instance.getAPNSToken();
      }
      // Register and wait for the token via the onRegistered stream
      final completer = Completer<String?>();
      final sub = FirebaseMessaging.instance.onRegistered.listen(
        (token) { if (!completer.isCompleted) completer.complete(token); },
        onError: (e) { if (!completer.isCompleted) completer.complete(null); },
      );
      await FirebaseMessaging.instance.register();
      final token = await completer.future.timeout(
        const Duration(seconds: 10),
        onTimeout: () => null,
      );
      await sub.cancel();
      return token;
    } catch (e) {
      if (kDebugMode) debugPrint('FCM token error: $e');
      return null;
    }
  }

  /// Subscribe device to a topic (e.g. library-specific alerts)
  Future<void> subscribeToTopic(String topic) async {
    if (kIsWeb || topic.isEmpty) return;
    try {
      final safeTopic = topic.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');
      await FirebaseMessaging.instance.subscribeToTopic(safeTopic);
    } catch (e) {
      if (kDebugMode) debugPrint('FCM subscribe error: $e');
    }
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    if (kIsWeb || topic.isEmpty) return;
    try {
      final safeTopic = topic.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');
      await FirebaseMessaging.instance.unsubscribeFromTopic(safeTopic);
    } catch (e) {
      if (kDebugMode) debugPrint('FCM unsubscribe error: $e');
    }
  }

  /// Subscribes device to library topics based on user role:
  /// - `admin-$libraryId` (staff / admin desk notices ONLY)
  /// - `lib-$libraryId` & `student-$libraryId` (student-targeted announcements ONLY)
  static Future<void> subscribeToLibraryTopics({
    required String libraryId,
    required bool isAdmin,
  }) async {
    if (kIsWeb || libraryId.isEmpty) return;
    try {
      final safeLibId = libraryId.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');
      final messaging = FirebaseMessaging.instance;
      if (isAdmin) {
        await messaging.subscribeToTopic('admin-$safeLibId');
        await messaging.unsubscribeFromTopic('student-$safeLibId');
        await messaging.unsubscribeFromTopic('lib-$safeLibId');
      } else {
        await messaging.subscribeToTopic('lib-$safeLibId');
        await messaging.subscribeToTopic('student-$safeLibId');
        await messaging.unsubscribeFromTopic('admin-$safeLibId');
      }
    } catch (e) {
      if (kDebugMode) debugPrint('FCM subscribeToLibraryTopics error: $e');
    }
  }

  /// Contextual permission requester with educational rationale bottom sheet
  static Future<bool> requestNotificationPermissionWithRationale(BuildContext context) async {
    if (kIsWeb) return true;
    return await PermissionUtils.requestNotificationPermission(context);
  }

  /// Unsubscribes from all library topics on user logout
  static Future<void> unsubscribeFromLibraryTopics({
    required String libraryId,
  }) async {
    if (kIsWeb || libraryId.isEmpty) return;
    try {
      final safeLibId = libraryId.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_');
      final messaging = FirebaseMessaging.instance;
      await messaging.unsubscribeFromTopic('lib-$safeLibId');
      await messaging.unsubscribeFromTopic('admin-$safeLibId');
      await messaging.unsubscribeFromTopic('student-$safeLibId');
    } catch (e) {
      if (kDebugMode) debugPrint('FCM unsubscribeFromLibraryTopics error: $e');
    }
  }
}

final notificationServiceProvider = Provider((ref) => NotificationService());
