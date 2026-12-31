import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:study_library/core/sentinel/sentinel_models.dart';
import 'package:study_library/core/sentinel/sentinel_service.dart';
import 'package:study_library/core/utils/structured_logger.dart';

/// Centralized telemetry and error monitoring service for Firebase Crashlytics & Cozy Sentinel.
/// Manages user identification, custom session metadata, crash diagnostics, and real-time error boundaries
/// across both Mobile (native Crashlytics) and Web (Structured Telemetry & Sentinel Anomaly stream).
class TelemetryService {
  TelemetryService._();

  static bool _initialized = false;
  static String _appVersion = '';
  static String _buildNumber = '';
  static String _activeUid = '';
  static String _activeRole = '';
  static String _activeLibraryId = '';
  static final Set<String> _reportedSignatures = <String>{};

  /// Initializes Crashlytics hooks and standard environment metadata across mobile and web.
  static Future<void> initialize({
    String? appVersion,
    String? buildNumber,
  }) async {
    _appVersion = appVersion ?? '';
    _buildNumber = buildNumber ?? '';
    try {
      // 1. Catch all Flutter framework errors (both Mobile and Web)
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        _mirrorCrashToFirestore(
          error: details.exceptionAsString(),
          stack: details.stack?.toString() ?? '',
          source: 'flutter_framework',
        );
        if (!kIsWeb) {
          FirebaseCrashlytics.instance.recordFlutterFatalError(details);
        } else {
          StructuredLogger.log(
            'Flutter Framework Error: ${details.exceptionAsString()}',
            level: LogLevel.error,
            tag: 'TelemetryWeb',
            data: {
              'stack': details.stack?.toString(),
              'context': details.context?.toString(),
              'library': details.library,
            },
          );
          // Real-time dispatch into Cozy Sentinel
          SentinelService.instance.reportAnomaly(
            SentinelAnomaly(
              id: 'web_runtime_err_${details.exception.hashCode}',
              title: 'UI Framework Exception (Web)',
              description: details.exceptionAsString(),
              severity: SentinelSeverity.warning,
              domain: SentinelDomain.uiLifecycle,
              detectedAt: DateTime.now(),
              rootCauseDiagnosis: 'Unhandled Flutter framework exception on Web platform.',
              remediationSuggestion: 'Inspect browser console or StructuredLogger telemetry.',
              metadata: {
                'exception': details.exceptionAsString(),
                'platform': 'web',
              },
            ),
          );
        }
      };

      // 2. Catch async unhandled platform errors (both Mobile and Web)
      PlatformDispatcher.instance.onError = (error, stack) {
        _mirrorCrashToFirestore(
          error: error.toString(),
          stack: stack.toString(),
          source: 'platform_dispatcher',
        );
        if (!kIsWeb) {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        } else {
          StructuredLogger.log(
            'Async Unhandled Error: $error',
            level: LogLevel.error,
            tag: 'TelemetryWeb',
            data: {'stack': stack.toString()},
          );
          SentinelService.instance.reportAnomaly(
            SentinelAnomaly(
              id: 'web_async_err_${error.hashCode}',
              title: 'Async Runtime Failure (Web)',
              description: error.toString(),
              severity: SentinelSeverity.critical,
              domain: SentinelDomain.streams,
              detectedAt: DateTime.now(),
              rootCauseDiagnosis: 'Unhandled asynchronous platform exception.',
              remediationSuggestion: 'Check network stream providers or async future handlers.',
              metadata: {
                'error': error.toString(),
                'platform': 'web',
              },
            ),
          );
        }
        return true;
      };

      if (!kIsWeb) {
        // Set standard device & environment metadata for triage filtering in Firebase Crashlytics
        await FirebaseCrashlytics.instance.setCustomKey(
          'environment',
          kReleaseMode ? 'production' : (kProfileMode ? 'profile' : 'development'),
        );
        if (appVersion != null) {
          await FirebaseCrashlytics.instance.setCustomKey('app_version', appVersion);
        }
        if (buildNumber != null) {
          await FirebaseCrashlytics.instance.setCustomKey('build_number', buildNumber);
        }
        await FirebaseCrashlytics.instance.setCustomKey('platform', defaultTargetPlatform.name);
      }

      _initialized = true;
      debugPrint('[Telemetry] Real-time Error Boundary & Crashlytics initialized successfully on ${kIsWeb ? "Web" : defaultTargetPlatform.name}.');
    } catch (e) {
      debugPrint('[Telemetry] Error initializing TelemetryService: $e');
    }
  }

  /// Sets user context in Crashlytics and telemetry when authenticated.
  static Future<void> setUser({
    required String uid,
    String? email,
    String? role,
    String? libraryId,
  }) async {
    if (!_initialized) return;
    _activeUid = uid;
    if (role != null && role.isNotEmpty) _activeRole = role;
    if (libraryId != null && libraryId.isNotEmpty) _activeLibraryId = libraryId;

    try {
      if (!kIsWeb) {
        await FirebaseCrashlytics.instance.setUserIdentifier(uid);
        if (email != null && email.isNotEmpty) {
          await FirebaseCrashlytics.instance.setCustomKey('user_email', email);
        }
        if (role != null && role.isNotEmpty) {
          await FirebaseCrashlytics.instance.setCustomKey('user_role', role);
        }
        if (libraryId != null && libraryId.isNotEmpty) {
          await FirebaseCrashlytics.instance.setCustomKey('current_library_id', libraryId);
        }
      } else {
        StructuredLogger.log(
          'Active Telemetry User Context Set',
          level: LogLevel.info,
          tag: 'Telemetry',
          data: {
            'uid': uid,
            'email': email,
            'role': role,
            'libraryId': libraryId,
          },
        );
      }
    } catch (e) {
      debugPrint('[Telemetry] Failed to set user context: $e');
    }
  }

  /// Clears user context upon logout.
  static Future<void> clearUser() async {
    if (!_initialized) return;
    _activeUid = '';
    _activeRole = '';

    try {
      if (!kIsWeb) {
        await FirebaseCrashlytics.instance.setUserIdentifier('');
        await FirebaseCrashlytics.instance.setCustomKey('user_email', '');
        await FirebaseCrashlytics.instance.setCustomKey('user_role', '');
      }
    } catch (_) {}
  }

  /// Updates current active library context.
  static Future<void> setLibrary(String libraryId) async {
    if (!_initialized) return;
    if (libraryId.isNotEmpty) _activeLibraryId = libraryId;

    try {
      if (!kIsWeb) {
        await FirebaseCrashlytics.instance.setCustomKey('current_library_id', libraryId);
      }
    } catch (_) {}
  }

  /// Logs a custom breadcrumb to Crashlytics timeline and structured telemetry.
  static void logBreadcrumb(String message) {
    if (!kIsWeb && _initialized) {
      FirebaseCrashlytics.instance.log(message);
    } else {
      StructuredLogger.log(message, level: LogLevel.info, tag: 'Breadcrumb');
    }
  }

  /// Records a non-fatal caught exception with optional diagnostics.
  static void recordError(
    dynamic error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
  }) {
    if (!kIsWeb && _initialized) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        reason: reason,
        fatal: fatal,
      );
    } else {
      StructuredLogger.log(
        reason ?? 'Caught Exception',
        level: fatal ? LogLevel.error : LogLevel.warning,
        tag: 'Telemetry',
        data: {'error': error.toString(), 'stack': stack?.toString()},
      );
    }
  }

  /// Records a non-fatal exception with custom reason, human-friendly summary,
  /// and optional correlation ID (session-deduplicated, 0 extra reads).
  static Future<void> recordNonFatal(
    dynamic error,
    StackTrace? stack, {
    String? reason,
    String? humanSummary,
    String? correlationId,
  }) async {
    _mirrorCrashToFirestore(
      error: error.toString(),
      stack: stack?.toString() ?? '',
      source: reason ?? 'handled_error',
      humanSummary: humanSummary,
    );
    if (!kIsWeb && _initialized) {
      try {
        if (correlationId != null) {
          await FirebaseCrashlytics.instance.setCustomKey('last_correlation_id', correlationId);
        }
        await FirebaseCrashlytics.instance.recordError(
          error,
          stack,
          reason: reason ?? 'Handled non-fatal exception',
          fatal: false,
        );
      } catch (e) {
        if (kDebugMode) debugPrint('[Telemetry] recordNonFatal error: $e');
      }
    } else {
      StructuredLogger.log(
        humanSummary ?? reason ?? 'Handled non-fatal exception',
        level: LogLevel.warning,
        tag: 'Telemetry',
        correlationId: correlationId,
        data: {'error': error.toString(), 'stack': stack?.toString()},
      );
    }
  }

  /// Non-blocking, session-deduplicated crash mirror to Firestore `system_crashes`
  /// so automated triage scripts can inspect readable error context in real time.
  static void _mirrorCrashToFirestore({
    required String error,
    required String stack,
    required String source,
    String? humanSummary,
  }) {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      if (_reportedSignatures.length >= 25) return;

      final cleanErr = error.trim();
      if (cleanErr.isEmpty) return;

      // Ignore benign noise or network cancellations
      if (cleanErr.contains('RenderFlex overflowed') && !kReleaseMode) return;

      final sigInput = '${cleanErr.length > 160 ? cleanErr.substring(0, 160) : cleanErr}|$_appVersion';
      int hash = 0x811c9dc5;
      for (final codeUnit in sigInput.codeUnits) {
        hash ^= codeUnit;
        hash = (hash * 0x01000193) & 0xFFFFFFFF;
      }
      final docId = 'err_${hash.toRadixString(16).padLeft(8, '0')}';

      if (!_reportedSignatures.add(docId)) return;

      final safeErr = cleanErr.length > 1000 ? cleanErr.substring(0, 1000) : cleanErr;
      final safeStack = stack.length > 4000 ? stack.substring(0, 4000) : stack;
      final platformName = kIsWeb ? 'web' : defaultTargetPlatform.name.toLowerCase();

      FirebaseFirestore.instance.collection('system_crashes').doc(docId).set({
        'errorMessage': safeErr,
        if (humanSummary != null && humanSummary.isNotEmpty) 'humanSummary': humanSummary,
        'stackTrace': safeStack,
        'source': source,
        'platform': platformName,
        'appVersion': _appVersion,
        'buildNumber': _buildNumber,
        'libraryId': _activeLibraryId,
        'userRole': _activeRole,
        'uid': _activeUid.isNotEmpty ? _activeUid : user.uid,
        'status': 'open',
        'occurrences': FieldValue.increment(1),
        'lastSeenAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)).catchError((_) {});
    } catch (_) {
      // Never allow telemetry mirroring to cause a secondary crash
    }
  }
}
