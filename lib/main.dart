import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/features/auth/presentation/providers/auth_provider.dart';
import 'package:study_library/services/notification_service.dart';
import 'package:study_library/services/badge_service.dart';
import 'package:study_library/services/expiry_scheduler_service.dart';
import 'package:study_library/services/remote_config_service.dart';
import 'package:study_library/core/security/legacy_key_migration_service.dart';
import 'package:study_library/core/security/encryption_service.dart';
import 'package:study_library/services/telemetry_service.dart';
import 'package:study_library/services/performance_service.dart';
import 'package:study_library/core/constants/app_constants.dart';
import 'package:study_library/core/sentinel/sentinel_provider_observer.dart';
import 'package:study_library/core/sentinel/sentinel_service.dart';
import 'firebase_options.dart';
import 'package:study_library/core/utils/url_strategy_helper.dart';
import 'package:study_library/core/services/runtime_tenant_resolver.dart';
import 'app.dart';

void main() async {
  configureAppUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ),
    );
  }

  final results = await Future.wait<dynamic>([
    Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    ),
    SharedPreferences.getInstance(),
  ]);
  final prefs = results[1] as SharedPreferences;
  await RuntimeTenantResolver.resolveForWebStartup();
  unawaited(PerformanceService.initializeAndStartAppTrace());

  // Register FCM background handler BEFORE runApp() so closed/killed Android apps receive pushes reliably
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }

  // Bind Crashlytics / FlutterError / PlatformDispatcher hooks early so Frame #1 crashes are captured
  unawaited(
    TelemetryService.initialize(
      appVersion: AppConstants.appVersion,
      buildNumber: '${AppConstants.buildNumber}',
    ).catchError((_) {}),
  );

  // Enable Firestore offline persistence with a smart bounded cache (40 MB Web / 100 MB Mobile)
  // to prevent IndexedDB/SQLite bloat while preserving fast offline hydration.
  try {
    FirebaseFirestore.instance.settings = Settings(
      persistenceEnabled: true,
      cacheSizeBytes: kIsWeb ? 40 * 1024 * 1024 : 100 * 1024 * 1024,
    );
  } catch (e) {
    if (kDebugMode) debugPrint('[Firestore] Persistence config note: $e');
  }

  // Schedule non-blocking post-frame initialization so Frame #1 renders immediately
  WidgetsBinding.instance.addPostFrameCallback((_) {
    unawaited(_initializeDeferredServices());
  });

  // Prevent raw grey ErrorWidget boxes in release builds
  ErrorWidget.builder = (FlutterErrorDetails details) {
    debugPrint('[ErrorWidget] ${details.exceptionAsString()}');
    if (kDebugMode) {
      return ErrorWidget(details.exception);
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2D5CF)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.info_outline_rounded, color: Color(0xFF795548), size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Unable to display this section right now. Pull down to refresh.',
              style: TextStyle(fontSize: 13, color: Color(0xFF4E342E), fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  };

  runApp(
    ProviderScope(
      observers: [
        SentinelProviderObserver(),
      ],
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const StudyLibraryApp(),
    ),
  );
}

Future<void> _initializeDeferredServices() async {
  // Activate Firebase App Check
  try {
    if (kIsWeb) {
      const recaptchaV3SiteKey = String.fromEnvironment('RECAPTCHA_V3_KEY', defaultValue: '');
      if (recaptchaV3SiteKey.isNotEmpty) {
        await FirebaseAppCheck.instance.activate(
          providerWeb: ReCaptchaV3Provider(recaptchaV3SiteKey),
        );
      } else if (kDebugMode) {
        debugPrint('[Security Notice] App Check Web is inactive. Pass --dart-define=RECAPTCHA_V3_KEY=... for production protection.');
      }
    } else {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: const AndroidPlayIntegrityProvider(),
      );
    }
  } catch (e) {
    if (kDebugMode) debugPrint('[AppCheck] Deferred init note: $e');
  }

  // Initialize Crashlytics telemetry, Remote Config, and Analytics concurrently
  await Future.wait([
    TelemetryService.initialize(
      appVersion: AppConstants.appVersion,
      buildNumber: '${AppConstants.buildNumber}',
    ).catchError((_) {}),
    RemoteConfigService.initialize(waitForFetch: false).catchError((_) {}),
    FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true).catchError((_) {}),
  ]);
  unawaited(PerformanceService.stopAppStartTrace());

  // Initialize push notifications, badges, schedulers & key migration on mobile
  if (!kIsWeb) {
    await Future.wait([
      NotificationService.initialize().catchError((_) {}),
      BadgeService.initialize().catchError((_) {}),
      ExpirySchedulerService.initialize().catchError((_) {}),
      LegacyKeyMigrationService.ensureMigrated().then((_) async {
        final legacyKey = await LegacyKeyMigrationService.getLegacyKey();
        EncryptionService.setLegacyKey(legacyKey);
      }).catchError((_) {}),
    ]);
  }

  // Initialize Cozy Sentinel Autonomous Quality Guardian
  SentinelService.instance.startMonitoring();
}
