import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/features/maintenance/data/services/database_diagnostics_service.dart';
import 'package:study_library/services/app_notification_service.dart';

final databaseDiagnosticsServiceProvider = Provider<DatabaseDiagnosticsService>((ref) {
  return DatabaseDiagnosticsService();
});

/// Future provider that fetches collection metrics and Spark quota statistics.
final databaseMetricsProvider = FutureProvider.autoDispose<DatabaseMetrics>((ref) async {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) {
    throw Exception('No active library selected.');
  }
  final service = ref.watch(databaseDiagnosticsServiceProvider);
  return await service.fetchDatabaseMetrics(libraryId);
});

/// State provider for holding the latest integrity scan result.
final integrityReportProvider = FutureProvider.autoDispose<IntegrityReport>((ref) async {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) {
    throw Exception('No active library selected.');
  }
  final service = ref.watch(databaseDiagnosticsServiceProvider);
  final report = await service.scanDatabaseIntegrity(libraryId);

  // Sync cached health summary whenever Admin opens or heals System Diagnostics
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_health_scan_ms_$libraryId', DateTime.now().millisecondsSinceEpoch);
    await prefs.setInt('last_health_issues_count_$libraryId', report.issues.length);
    await prefs.setInt('last_health_stale_notifs_$libraryId', report.staleNotificationsCount);
    await prefs.setInt('last_health_expired_trash_$libraryId', report.expiredRecycleBinCount);
    await prefs.setString(
      'last_health_issues_summary_$libraryId',
      report.issues.isNotEmpty ? report.issues.first.title : '',
    );
  } catch (_) {}

  return report;
});

class BackgroundHealthAlert {
  final int issueCount;
  final String headline;
  final int staleNotificationsCount;
  final int expiredRecycleBinCount;

  const BackgroundHealthAlert({
    required this.issueCount,
    required this.headline,
    this.staleNotificationsCount = 0,
    this.expiredRecycleBinCount = 0,
  });

  int get staleCleanupCount => staleNotificationsCount + expiredRecycleBinCount;
}

/// Preference key prefix for per-library App Health Check auto-scan interval (minutes).
/// `0` means Manual Only (recommended for Firebase Spark Free Tier).
const String kHealthCheckIntervalPrefPrefix = 'health_check_interval_minutes_';
const String kHealthCheckPausedUntilPrefPrefix = 'health_check_paused_until_ms_';

/// Preset options for App Health Check scheduling (minutes). `0` = Manual Only.
const List<int> kHealthCheckPresetMinutes = [0, 60, 120, 360, 720, 1440];

String formatHealthCheckInterval(int minutes) {
  if (minutes <= 0) return 'Manual only';
  if (minutes % 60 == 0) {
    final hours = minutes ~/ 60;
    return 'Every $hours hr';
  }
  final hours = minutes ~/ 60;
  final rem = minutes % 60;
  if (hours == 0) return 'Every $rem min';
  return 'Every ${hours}h ${rem}m';
}

/// Reads & persists the per-library auto-check interval in SharedPreferences (0 Firestore reads).
/// Defaults to `0` (Manual Only) to protect Firebase Spark daily free quota.
class HealthCheckIntervalNotifier extends AsyncNotifier<int> {
  @override
  Future<int> build() async {
    final libraryId = ref.watch(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return 0;
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getInt('$kHealthCheckIntervalPrefPrefix$libraryId');
      if (saved == null) return 0;
      return saved <= 0 ? 0 : saved.clamp(30, 10080);
    } catch (_) {
      return 0;
    }
  }

  Future<void> setIntervalMinutes(int minutes) async {
    final normalized = minutes <= 0 ? 0 : minutes.clamp(30, 10080);
    state = AsyncValue.data(normalized);
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('$kHealthCheckIntervalPrefPrefix$libraryId', normalized);
      // Clear quota backoff when user explicitly changes schedule
      await prefs.remove('$kHealthCheckPausedUntilPrefPrefix$libraryId');
    } catch (_) {}
    ref.invalidate(backgroundIntegrityCheckProvider);
  }
}

final healthCheckIntervalProvider =
    AsyncNotifierProvider<HealthCheckIntervalNotifier, int>(
  HealthCheckIntervalNotifier.new,
);

/// Throttled background database invariant check for Admin Home & Bell.
/// Respects the user's configured interval (default: Manual Only = 0) and auto-pauses on quota errors.
final backgroundIntegrityCheckProvider = FutureProvider.autoDispose<BackgroundHealthAlert?>((ref) async {
  final libraryId = ref.watch(currentLibraryIdProvider);
  if (libraryId == null || libraryId.isEmpty) return null;

  try {
    final prefs = await SharedPreferences.getInstance();
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final intervalMinutes = ref.watch(healthCheckIntervalProvider).value ??
        prefs.getInt('$kHealthCheckIntervalPrefPrefix$libraryId') ??
        0;
    final pausedUntilMs = prefs.getInt('$kHealthCheckPausedUntilPrefPrefix$libraryId') ?? 0;

    BackgroundHealthAlert? buildCachedAlert() {
      final cachedCount = prefs.getInt('last_health_issues_count_$libraryId') ?? 0;
      final cachedStaleNotifs = prefs.getInt('last_health_stale_notifs_$libraryId') ?? 0;
      final cachedExpiredTrash = prefs.getInt('last_health_expired_trash_$libraryId') ?? 0;
      if (cachedCount > 0 || cachedStaleNotifs > 0 || cachedExpiredTrash > 0) {
        final cachedHeadline = prefs.getString('last_health_issues_summary_$libraryId') ?? 'Database discrepancy detected';
        return BackgroundHealthAlert(
          issueCount: cachedCount,
          headline: cachedHeadline,
          staleNotificationsCount: cachedStaleNotifs,
          expiredRecycleBinCount: cachedExpiredTrash,
        );
      }
      return null;
    }

    // Manual Only (default) or paused due to quota exhaustion -> never burn Firestore reads.
    if (intervalMinutes <= 0 || nowMs < pausedUntilMs) {
      return buildCachedAlert();
    }

    final lastScanMs = prefs.getInt('last_health_scan_ms_$libraryId') ?? 0;
    final intervalMs = intervalMinutes * 60 * 1000;

    if (nowMs - lastScanMs < intervalMs) {
      return buildCachedAlert();
    }

    final service = ref.read(databaseDiagnosticsServiceProvider);
    var report = await service.scanDatabaseIntegrity(libraryId);

    // Safe automatic elimination of duplicate Front/Back Gov ID copies
    final dupBackIssues = report.issues.where((i) => i.type == 'duplicate_gov_id_back').toList();
    if (dupBackIssues.isNotEmpty) {
      try {
        await service.autoHealIntegrityIssues(
          libraryId,
          IntegrityReport(
            scannedAt: report.scannedAt,
            totalSeatsScanned: report.totalSeatsScanned,
            totalStudentsScanned: report.totalStudentsScanned,
            issues: dupBackIssues,
            staleNotificationsCount: 0,
            expiredRecycleBinCount: 0,
            oldAuditLogsCount: 0,
          ),
        );
        report = IntegrityReport(
          scannedAt: report.scannedAt,
          totalSeatsScanned: report.totalSeatsScanned,
          totalStudentsScanned: report.totalStudentsScanned,
          issues: report.issues.where((i) => i.type != 'duplicate_gov_id_back').toList(),
          staleNotificationsCount: report.staleNotificationsCount,
          expiredRecycleBinCount: report.expiredRecycleBinCount,
          oldAuditLogsCount: report.oldAuditLogsCount,
        );
      } catch (e) {
        if (kDebugMode) debugPrint('[BackgroundHealthCheck] Auto-heal dup back skipped: $e');
      }
    }

    await prefs.setInt('last_health_scan_ms_$libraryId', nowMs);
    await prefs.setInt('last_health_issues_count_$libraryId', report.issues.length);
    await prefs.setInt('last_health_stale_notifs_$libraryId', report.staleNotificationsCount);
    await prefs.setInt('last_health_expired_trash_$libraryId', report.expiredRecycleBinCount);
    final headline = report.issues.isNotEmpty ? report.issues.first.title : '';
    await prefs.setString('last_health_issues_summary_$libraryId', headline);

    final hasStaleCleanup = report.staleNotificationsCount > 0 || report.expiredRecycleBinCount > 0;

    if (report.hasIssues) {
      final lastNotifMs = prefs.getInt('last_health_notif_ms_$libraryId') ?? 0;
      final lastNotifCount = prefs.getInt('last_health_notif_count_$libraryId') ?? 0;

      // Notify Admin Bell at most once per configured interval (or immediately if issue count increased)
      if (nowMs - lastNotifMs >= intervalMs || report.issues.length > lastNotifCount) {
        await prefs.setInt('last_health_notif_ms_$libraryId', nowMs);
        await prefs.setInt('last_health_notif_count_$libraryId', report.issues.length);

        final firstIssue = report.issues.first;
        final count = report.issues.length;
        await AppNotificationService.sendNotification(
          libraryId: libraryId,
          title: '⚠️ $count Database Discrepanc${count == 1 ? 'y' : 'ies'} Detected',
          body: '${firstIssue.title} — ${firstIssue.description} (Tap to Auto-Heal)',
          type: 'system_health',
          targetRole: 'admin',
          actionRoute: Routes.adminMaintenance,
          metadata: {'issueCount': count},
        );
      }

      return BackgroundHealthAlert(
        issueCount: report.issues.length,
        headline: headline,
        staleNotificationsCount: report.staleNotificationsCount,
        expiredRecycleBinCount: report.expiredRecycleBinCount,
      );
    }

    if (hasStaleCleanup) {
      return BackgroundHealthAlert(
        issueCount: 0,
        headline: '',
        staleNotificationsCount: report.staleNotificationsCount,
        expiredRecycleBinCount: report.expiredRecycleBinCount,
      );
    }
  } catch (e) {
    final errStr = e.toString().toLowerCase();
    if (errStr.contains('resource-exhausted') || errStr.contains('quota exceeded')) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt(
          '$kHealthCheckPausedUntilPrefPrefix$libraryId',
          DateTime.now().millisecondsSinceEpoch + (6 * 60 * 60 * 1000),
        );
      } catch (_) {}
    }
    if (kDebugMode) debugPrint('[BackgroundHealthCheck] Skipped: $e');
  }

  return null;
});
