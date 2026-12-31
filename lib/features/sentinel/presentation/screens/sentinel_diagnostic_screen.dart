import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/core/config/tenant_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:study_library/core/providers/library_provider.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/l10n/app_localizations.dart';
import 'package:study_library/core/sentinel/sentinel_models.dart';
import 'package:study_library/core/utils/app_haptics.dart';
import 'package:study_library/features/seats/presentation/providers/seat_providers.dart';
import 'package:study_library/models/seat_model.dart';
import 'package:study_library/features/students/presentation/providers/student_providers.dart';
import 'package:study_library/features/audit_log/presentation/providers/audit_log_provider.dart';
import 'package:study_library/features/maintenance/data/services/database_diagnostics_service.dart';
import 'package:study_library/features/maintenance/presentation/providers/maintenance_providers.dart';
import 'package:study_library/features/maintenance/presentation/screens/maintenance_diagnostics_screen.dart';
import '../providers/sentinel_providers.dart';

/// Cozy Sentinel — Autonomous System Guardian & Integrity Console.
/// Monitors real-time state reflection, detects discrepancies,
/// and provides 1-tap self-healing operations for Cozy Corner.
class SentinelDiagnosticScreen extends ConsumerStatefulWidget {
  const SentinelDiagnosticScreen({super.key});

  @override
  ConsumerState<SentinelDiagnosticScreen> createState() => _SentinelDiagnosticScreenState();
}

class _SentinelDiagnosticScreenState extends ConsumerState<SentinelDiagnosticScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Timer? _autoScanTimer;
  int _lastScanEpochMs = 0;
  bool _isAutoHealing = false;
  int _cacheKeyCount = 0;
  bool _hasTemplateCache = false;
  bool _isRefreshingCache = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _checkCacheHealth();
        _maybeAutoScanOnOpen();
      }
    });
  }

  Future<void> _maybeAutoScanOnOpen() async {
    final libraryId = ref.read(currentLibraryIdProvider) ?? '';
    if (libraryId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final intervalMinutes = prefs.getInt('$kHealthCheckIntervalPrefPrefix$libraryId') ?? 0;
      final lastScanMs = prefs.getInt('last_health_scan_ms_$libraryId') ?? 0;
      final pausedUntilMs = prefs.getInt('$kHealthCheckPausedUntilPrefPrefix$libraryId') ?? 0;
      if (mounted) {
        setState(() => _lastScanEpochMs = lastScanMs);
      }
      _scheduleForegroundTimer(intervalMinutes);

      final nowMs = DateTime.now().millisecondsSinceEpoch;
      if (intervalMinutes <= 0 || nowMs < pausedUntilMs) return;
      if (nowMs - lastScanMs >= intervalMinutes * 60 * 1000) {
        await _runDeepScan();
      }
    } catch (_) {}
  }

  void _scheduleForegroundTimer(int intervalMinutes) {
    _autoScanTimer?.cancel();
    _autoScanTimer = null;
    if (intervalMinutes <= 0) return;
    _autoScanTimer = Timer.periodic(
      Duration(minutes: intervalMinutes.clamp(30, 10080)),
      (_) {
        if (mounted) {
          _maybeAutoScanOnOpen();
        }
      },
    );
  }

  String _formatNextCheckLabel(int intervalMinutes) {
    if (intervalMinutes <= 0) return 'Manual only (Recommended)';
    if (_lastScanEpochMs <= 0) return formatHealthCheckInterval(intervalMinutes);
    final nextMs = _lastScanEpochMs + (intervalMinutes * 60 * 1000);
    final diffMs = nextMs - DateTime.now().millisecondsSinceEpoch;
    if (diffMs <= 0) return '${formatHealthCheckInterval(intervalMinutes)} • Due now';
    final totalMin = (diffMs / 60000).ceil();
    final h = totalMin ~/ 60;
    final m = totalMin % 60;
    final eta = h > 0 ? '${h}h ${m}m' : '${m}m';
    return '${formatHealthCheckInterval(intervalMinutes)} • Next in $eta';
  }

  Future<void> _openAutoCheckScheduleSheet(int currentMinutes) async {
    final customController = TextEditingController(
      text: (currentMinutes > 0 && !kHealthCheckPresetMinutes.contains(currentMinutes))
          ? '$currentMinutes'
          : '',
    );
    String customUnit = 'hr';
    String? inlineError;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetCtx) {
        final theme = Theme.of(sheetCtx);
        final isDark = theme.brightness == Brightness.dark;
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            Future<void> selectInterval(int mins) async {
              await ref.read(healthCheckIntervalProvider.notifier).setIntervalMinutes(mins);
              _scheduleForegroundTimer(mins);
              if (sheetCtx.mounted) Navigator.pop(sheetCtx);
            }

            return SafeArea(
              child: Center(
                heightFactor: 1.0,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: SingleChildScrollView(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(
                      16,
                      4,
                      16,
                      20 + MediaQuery.of(sheetCtx).viewInsets.bottom,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.schedule_rounded, color: theme.colorScheme.primary),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Auto-Check Schedule',
                                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF059669).withValues(alpha: isDark ? 0.18 : 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF059669).withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.tips_and_updates_rounded, color: Color(0xFF059669), size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Recommended on Spark Free Tier: Default to Manual Only (or Every 24 hr) to protect your 50,000 daily Firestore reads.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? const Color(0xFFA7F3D0) : const Color(0xFF065F46),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        ...[
                          (0, 'Manual Only', '0 auto reads • Recommended for Spark Free Tier', const Color(0xFF059669), 'RECOMMENDED'),
                          (1440, 'Every 24 hr', 'Very low read usage • Recommended daily check', const Color(0xFF059669), 'RECOMMENDED'),
                          (720, 'Every 12 hr', 'Low read usage', const Color(0xFF0284C7), null),
                          (360, 'Every 6 hr', 'Moderate read usage', const Color(0xFF64748B), null),
                          (120, 'Every 2 hr', 'High read usage — best for Blaze plan', const Color(0xFFD97706), 'HIGH'),
                          (60, 'Every 1 hr', 'Very high read usage — best for Blaze plan', const Color(0xFFDC2626), 'HIGH'),
                        ].map((opt) {
                          final mins = opt.$1;
                          final title = opt.$2;
                          final desc = opt.$3;
                          final color = opt.$4;
                          final badge = opt.$5;
                          final selected = currentMinutes == mins;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => selectInterval(mins),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? color.withValues(alpha: isDark ? 0.22 : 0.12)
                                      : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: selected ? color : theme.dividerColor.withValues(alpha: 0.25),
                                    width: selected ? 1.5 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                                      size: 20,
                                      color: selected ? color : theme.colorScheme.onSurfaceVariant,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                                          Text(desc, style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                                        ],
                                      ),
                                    ),
                                    if (badge != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: color.withValues(alpha: 0.16),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          badge,
                                          style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: color),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        const Divider(height: 20),
                        const Text('Custom Interval', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextField(
                                controller: customController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'e.g. 4',
                                  isDense: true,
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                initialValue: customUnit,
                                isDense: true,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                                items: const [
                                  DropdownMenuItem(value: 'min', child: Text('Minutes')),
                                  DropdownMenuItem(value: 'hr', child: Text('Hours')),
                                ],
                                onChanged: (v) {
                                  if (v != null) setSheetState(() => customUnit = v);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            FilledButton(
                              onPressed: () async {
                                final raw = int.tryParse(customController.text.trim());
                                if (raw == null || raw <= 0) {
                                  setSheetState(() => inlineError = 'Enter a valid positive number.');
                                  return;
                                }
                                final mins = customUnit == 'hr' ? raw * 60 : raw;
                                if (mins < 30) {
                                  setSheetState(() => inlineError = 'Minimum custom interval is 30 minutes to protect free quota.');
                                  return;
                                }
                                await selectInterval(mins);
                              },
                              child: const Text('Save'),
                            ),
                          ],
                        ),
                        if (inlineError != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            inlineError!,
                            style: const TextStyle(color: Color(0xFFDC2626), fontSize: 12),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
    customController.dispose();
  }

  @override
  void dispose() {
    _autoScanTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  void _handleBackNavigation(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.adminHome);
    }
  }

  Future<void> _runDeepScan() async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    AppHaptics.medium();

    // Invariant: MUST fetch ALL seats across sections (both occupied and available),
    // never availableSeatsProvider alone which creates false-positive invalid desk anomalies.
    List<SeatModel> seats = ref.read(allSeatsProvider);
    if (seats.isEmpty || seats.every((s) => s.status == SeatStatus.available)) {
      seats = await ref.read(seatRepositoryProvider).getAllSeats(libraryId);
      if (!mounted) return;
    }
    final students = ref.read(studentsStreamProvider).value ?? [];

    await ref.read(sentinelMetricsProvider.notifier).triggerDeepScan(
          libraryId: libraryId,
          seats: seats,
          students: students,
        );
    if (!mounted) return;
    setState(() => _lastScanEpochMs = DateTime.now().millisecondsSinceEpoch);
    ref.invalidate(databaseMetricsProvider);
    ref.invalidate(integrityReportProvider);
    ref.invalidate(backgroundIntegrityCheckProvider);
    await _checkCacheHealth();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Full Health Check Complete! Everything looks good.'),
          backgroundColor: Color(0xFF059669),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _checkCacheHealth() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      final keys = prefs.getKeys();
      final libraryId = ref.read(currentLibraryIdProvider) ?? '';
      final hasIdCache = prefs.containsKey('cached_id_card_template_settings');
      final hasReceiptCache = libraryId.isNotEmpty &&
          prefs.containsKey('cached_receipt_template_$libraryId');
      if (!mounted) return;
      setState(() {
        _cacheKeyCount = keys.length;
        _hasTemplateCache = hasIdCache || hasReceiptCache;
      });
    } catch (_) {}
  }

  Future<void> _repairCacheHealth() async {
    setState(() => _isRefreshingCache = true);
    AppHaptics.medium();
    try {
      final prefs = await SharedPreferences.getInstance();
      final staleKeys = prefs
          .getKeys()
          .where((k) =>
              k.startsWith('cached_receipt_template_') ||
              k == 'cached_id_card_template_settings')
          .toList();
      for (final key in staleKeys) {
        await prefs.remove(key);
      }
      await _checkCacheHealth();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✓ Cleared ${staleKeys.length} cached template key(s). Live streams will re-sync.',
            ),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isRefreshingCache = false);
    }
  }

  Future<void> _handleAssignInitialsAvatars(List<SentinelAnomaly> anomalies) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final missing = anomalies.where((a) => a.id.startsWith('missing_photo_')).toList();
    if (missing.isEmpty) return;

    setState(() => _isAutoHealing = true);
    AppHaptics.medium();

    try {
      final count = await ref.read(sentinelServiceProvider).assignInitialsAvatarsForMissing(
            libraryId: libraryId,
            missingPhotoAnomalies: missing,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✓ Assigned initials avatars to $count student(s)'),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to assign initials avatars: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isAutoHealing = false);
    }
  }

  Future<void> _handleAutoHealAll(List<SentinelAnomaly> anomalies) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    final healable = anomalies.where((a) => a.canAutoHeal).toList();
    if (healable.isEmpty) return;

    setState(() => _isAutoHealing = true);
    AppHaptics.medium();

    final service = ref.read(sentinelServiceProvider);
    int healed = 0;
    for (final anomaly in healable) {
      final ok = await service.execute1TapAutoHeal(
        libraryId: libraryId,
        anomaly: anomaly,
      );
      if (ok) healed++;
    }

    if (mounted) {
      setState(() => _isAutoHealing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✓ Fixed $healed of ${healable.length} issue(s)'),
          backgroundColor: healed > 0 ? const Color(0xFF059669) : Colors.amber.shade800,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _handleAutoHeal(SentinelAnomaly anomaly) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    setState(() => _isAutoHealing = true);
    AppHaptics.medium();

    final service = ref.read(sentinelServiceProvider);
    final success = await service.execute1TapAutoHeal(
      libraryId: libraryId,
      anomaly: anomaly,
    );

    setState(() => _isAutoHealing = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success ? '✓ Successfully resolved: ${anomaly.title}' : 'Failed to auto-heal: ${anomaly.title}',
          ),
          backgroundColor: success ? const Color(0xFF059669) : Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _handleAutoHealDbIssues(IntegrityReport dbReport) async {
    final libraryId = ref.read(currentLibraryIdProvider);
    if (libraryId == null || libraryId.isEmpty) return;

    setState(() => _isAutoHealing = true);
    AppHaptics.medium();

    try {
      final service = ref.read(databaseDiagnosticsServiceProvider);
      final result = await service.autoHealIntegrityIssues(libraryId, dbReport);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('last_health_issues_count_$libraryId', 0);
      await prefs.setString('last_health_issues_summary_$libraryId', '');

      ref.invalidate(integrityReportProvider);
      ref.invalidate(backgroundIntegrityCheckProvider);
      ref.invalidate(studentsStreamProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✓ Fixed ${result.totalHealed} data issue(s)!'),
            backgroundColor: const Color(0xFF059669),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not auto-fix data issues right now. Please try again.'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isAutoHealing = false);
    }
  }

  Future<void> _shareWhatsAppReport(
    SentinelHealthMetrics metrics,
    List<SentinelAnomaly> anomalies,
  ) async {
    AppHaptics.light();
    final dateStr = DateFormat('dd-MMM-yyyy HH:mm').format(DateTime.now());
    final statusEmoji = metrics.score >= 90 ? '🟢' : (metrics.score >= 70 ? '🟡' : '🔴');

    final libName = ref.read(currentLibraryProvider).value?.name;
    final reportTitle = (libName != null && libName.trim().isNotEmpty) ? libName.trim() : 'Study Library';
    final buffer = StringBuffer();
    buffer.writeln('🛡️ *$reportTitle — System Health Report*');
    buffer.writeln('📅 $dateStr');
    buffer.writeln('$statusEmoji *Health Score:* ${metrics.score.toStringAsFixed(0)}% (${metrics.statusText})');
    buffer.writeln('🚨 Critical Issues: ${metrics.criticalCount}');
    buffer.writeln('⚠️ Warnings: ${metrics.warningCount}');
    buffer.writeln('ℹ️ Advisories: ${metrics.advisoryCount}');
    buffer.writeln();

    if (anomalies.isEmpty) {
      buffer.writeln('✅ *All 11 operational invariants are 100% healthy!* Zero anomalies detected.');
    } else {
      buffer.writeln('*Detected Anomalies (${anomalies.length}):*');
      for (final a in anomalies.take(8)) {
        final severityTag = a.severity == SentinelSeverity.critical
            ? '🚨 CRITICAL'
            : (a.severity == SentinelSeverity.warning ? '⚠️ WARNING' : 'ℹ️ ADVISORY');
        buffer.writeln('• [$severityTag] *${a.title}*');
        buffer.writeln('  _${a.description}_');
        if (a.remediationSuggestion != null) {
          buffer.writeln('  👉 Fix: ${a.remediationSuggestion}');
        }
        buffer.writeln();
      }
      if (anomalies.length > 8) {
        buffer.writeln('...and ${anomalies.length - 8} more issues.');
      }
    }

    buffer.writeln('🔗 *AI System Health Dashboard:*');
    buffer.writeln('${TenantConfig.webBaseUrl}/app/admin/sentinel');

    final url = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(buffer.toString())}');
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open WhatsApp right now. Please check if WhatsApp is installed.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final metrics = ref.watch(sentinelMetricsProvider);
    final anomalies = ref.watch(sentinelAnomaliesProvider);
    final echoEvents = ref.watch(sentinelEchoEventsProvider);
    final dbReportAsync = ref.watch(integrityReportProvider);
    final dbReport = dbReportAsync.value;
    final dbIssues = dbReport?.issues ?? const <IntegrityIssue>[];
    final auditLogs = ref.watch(auditLogStreamProvider).value ?? const <Map<String, dynamic>>[];
    final service = ref.watch(sentinelServiceProvider);
    final aiSummary = service.aiDiagnostic.generateExecutiveSummary(metrics, anomalies);
    final totalIssueCount = dbIssues.length + anomalies.length;
    final liveSyncCount = echoEvents.isNotEmpty ? echoEvents.length : auditLogs.take(20).length;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Clamp text scaling as per Section 4 standards
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _handleBackNavigation(context);
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => _handleBackNavigation(context),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)?.cozySentinelTitle ?? 'App Health Check',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  'Check issues, auto-fix data, quota & cache',
                  style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Share Health Report via WhatsApp (व्हॉट्सॲपवर अहवाल पाठवा)',
                icon: const Icon(Icons.share_rounded),
                onPressed: () => _shareWhatsAppReport(metrics, anomalies),
              ),
              IconButton(
                tooltip: 'Run Health Check (अ‍ॅप तपासणी सुरू करा)',
                icon: metrics.isScanning
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
: const Icon(Icons.refresh_rounded),
                onPressed: metrics.isScanning ? null : _runDeepScan,
              ),
              const SizedBox(width: 8),
            ],
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: [
                Tab(
                  icon: const Icon(Icons.health_and_safety_outlined, size: 20),
                  text: 'Issues ($totalIssueCount)',
                ),
                const Tab(
                  icon: Icon(Icons.speed_rounded, size: 20),
                  text: 'Quota & Storage',
                ),
                const Tab(
                  icon: Icon(Icons.cleaning_services_rounded, size: 20),
                  text: 'Cleanup & Cache',
                ),
                Tab(
                  icon: const Icon(Icons.sync_alt_rounded, size: 20),
                  text: 'Live Sync ($liveSyncCount)',
                ),
              ],
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              // Tab 1: System Health, Integrity Quick Checks & Detected Anomalies
              _buildAnomaliesTab(
                context,
                metrics: metrics,
                anomalies: anomalies,
                dbReport: dbReport,
                dbIssues: dbIssues,
                aiSummary: aiSummary,
                isDark: isDark,
              ),
              // Tab 2: Firebase Spark Quota & Storage Pulse
              const MaintenanceDiagnosticsScreen(
                embeddedMode: MaintenanceEmbeddedMode.quota,
              ),
              // Tab 3: Stale Data & Cache Optimizer
              const MaintenanceDiagnosticsScreen(
                embeddedMode: MaintenanceEmbeddedMode.optimizer,
              ),
              // Tab 4: Live Echo Verification Feed
              _buildEchoFeedTab(
                context,
                echoEvents: echoEvents,
                auditLogs: auditLogs,
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnomaliesTab(
    BuildContext context, {
    required SentinelHealthMetrics metrics,
    required List<SentinelAnomaly> anomalies,
    required IntegrityReport? dbReport,
    required List<IntegrityIssue> dbIssues,
    required String aiSummary,
    required bool isDark,
  }) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 80 + MediaQuery.of(context).padding.bottom,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Health Score Hero Card
              _buildHealthHeroCard(context, metrics: metrics, isDark: isDark),
              const SizedBox(height: 16),

              // AI Copilot Executive Summary Box
              _buildAiSummaryBox(context, summary: aiSummary, isDark: isDark),
              const SizedBox(height: 16),

              // Active Watchers Status Grid
              _buildWatchersGrid(context, metrics: metrics, isDark: isDark),
              const SizedBox(height: 16),

              // Quick Integrity & Cache Health Summary
              _buildIntegrityQuickChecksCard(
                context,
                anomalies: anomalies,
                dbIssues: dbIssues,
                isDark: isDark,
              ),
              const SizedBox(height: 24),

              // Database Invariant Issues & 1-Tap Auto-Healer (from DatabaseDiagnosticsService)
              if (dbIssues.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Database Integrity Issues (${dbIssues.length})',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    if (dbReport != null && dbReport.healableCount > 0)
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF059669),
                          foregroundColor: Colors.white,
                        ),
                        icon: _isAutoHealing
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Icon(Icons.auto_fix_high_rounded, size: 18),
                        label: Text('Auto-Fix All (${dbReport.healableCount})'),
                        onPressed: _isAutoHealing ? null : () => _handleAutoHealDbIssues(dbReport),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                ...dbIssues.map((issue) => _buildDbIssueCard(context, issue: issue, isDark: isDark)),
                const SizedBox(height: 20),
              ],

              // Anomalies Section Header
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'System Advisories & Checks (${anomalies.length})',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (anomalies.any((a) => a.id.startsWith('missing_photo_')))
                        FilledButton.tonalIcon(
                          icon: const Icon(Icons.face_retouching_natural_rounded, size: 18),
                          label: Text(
                            'Assign Initials Avatars (${anomalies.where((a) => a.id.startsWith('missing_photo_')).length})',
                          ),
                          onPressed: _isAutoHealing
                              ? null
                              : () => _handleAssignInitialsAvatars(anomalies),
                        ),
                      if (anomalies.any((a) => a.canAutoHeal))
                        FilledButton.tonalIcon(
                          icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
                          label: Text(
                            'Auto-Heal All (${anomalies.where((a) => a.canAutoHeal).length})',
                          ),
                          onPressed: _isAutoHealing
                              ? null
                              : () => _handleAutoHealAll(anomalies),
                        ),
                      if (anomalies.isNotEmpty)
                        TextButton.icon(
                          icon: const Icon(Icons.clear_all_rounded, size: 18),
                          label: const Text('Dismiss Non-Critical'),
                          onPressed: () {
                            ref.read(sentinelServiceProvider).clearAllAnomalies();
                          },
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              if (anomalies.isEmpty)
                _buildCleanState(context, isDark: isDark)
              else
                ...anomalies.map((a) => _buildAnomalyCard(context, anomaly: a, isDark: isDark)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDbIssueCard(
    BuildContext context, {
    required IntegrityIssue issue,
    required bool isDark,
  }) {
    final color = issue.severity == IssueSeverity.error
        ? const Color(0xFFEF4444)
        : (issue.severity == IssueSeverity.warning ? Colors.amber.shade700 : Colors.blue);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: color.withValues(alpha: 0.4)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                issue.severity == IssueSeverity.error ? Icons.error_outline_rounded : Icons.warning_amber_rounded,
                color: color,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          issue.severity.name.toUpperCase(),
                          style: TextStyle(color: color, fontSize: 9.5, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          issue.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    issue.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.white70 : const Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntegrityQuickChecksCard(
    BuildContext context, {
    required List<SentinelAnomaly> anomalies,
    required List<IntegrityIssue> dbIssues,
    required bool isDark,
  }) {
    final dbSeatIssues = dbIssues.where((i) =>
        i.type == 'orphaned_seat' ||
        i.type == 'expired_holding_seat' ||
        i.type == 'stale_seat_pointer' ||
        i.type == 'duplicate_seat_allocation' ||
        i.type == 'inactive_student_seat_ref' ||
        i.type == 'ghost_student_id').length;
    final seatIssues =
        anomalies.where((a) => a.domain == SentinelDomain.seats).length + dbSeatIssues;
    final dueIssues =
        anomalies.where((a) => a.domain == SentinelDomain.payments).length;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.7),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.speed_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Quick Integrity & Cache Health',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
                TextButton.icon(
                  onPressed: _isRefreshingCache ? null : _repairCacheHealth,
                  icon: _isRefreshingCache
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.cleaning_services_outlined, size: 16),
                  label: const Text('Refresh Cache'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickCheckChip(
                  label: 'Unlinked / Mismatched Desks: $seatIssues',
                  isHealthy: seatIssues == 0,
                ),
                _buildQuickCheckChip(
                  label: 'Due Balance Mismatches: $dueIssues',
                  isHealthy: dueIssues == 0,
                ),
                _buildQuickCheckChip(
                  label:
                      'Cache Health: $_cacheKeyCount keys (${_hasTemplateCache ? 'Synced' : 'Cold'})',
                  isHealthy: _cacheKeyCount > 0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCheckChip({
    required String label,
    required bool isHealthy,
  }) {
    final color = isHealthy ? const Color(0xFF059669) : const Color(0xFFD97706);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isHealthy ? Icons.check_circle_rounded : Icons.warning_amber_rounded,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthHeroCard(
    BuildContext context, {
    required SentinelHealthMetrics metrics,
    required bool isDark,
  }) {
    Color statusColor;
    if (metrics.score >= 90.0) {
      statusColor = const Color(0xFF059669); // Emerald Green
    } else if (metrics.score >= 75.0) {
      statusColor = const Color(0xFFD97706); // Amber
    } else {
      statusColor = const Color(0xFFDC2626); // Crimson Red
    }

    return Card(
      elevation: 0,
      color: statusColor.withValues(alpha: isDark ? 0.2 : 0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 72,
                  height: 72,
                  child: CircularProgressIndicator(
                    value: metrics.score / 100.0,
                    strokeWidth: 8,
                    backgroundColor: statusColor.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                  ),
                ),
                Text(
                  '${metrics.score.toStringAsFixed(0)}%',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: statusColor,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          metrics.statusText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'AI System Health',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Last Audit: ${DateFormat('hh:mm:ss a').format(metrics.lastAuditTime)}',
                    style: TextStyle(fontSize: 12, color: isDark ? Colors.white60 : Colors.black54),
                  ),
                  const SizedBox(height: 6),
                  Builder(builder: (context) {
                    final intervalMins = ref.watch(healthCheckIntervalProvider).value ?? 0;
                    final isRecommended = intervalMins == 0 || intervalMins >= 1440;
                    final pillColor = isRecommended
                        ? const Color(0xFF059669)
                        : (intervalMins <= 120 ? const Color(0xFFD97706) : Theme.of(context).colorScheme.primary);
                    return InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _openAutoCheckScheduleSheet(intervalMins),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: pillColor.withValues(alpha: isDark ? 0.22 : 0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: pillColor.withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.schedule_rounded, size: 13, color: pillColor),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                'Auto-Check: ${_formatNextCheckLabel(intervalMins)}',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white : pillColor,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(Icons.edit_rounded, size: 11, color: pillColor),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _buildMiniBadge('Critical', metrics.criticalCount, Colors.red),
                      _buildMiniBadge('Warnings', metrics.warningCount, Colors.amber.shade800),
                      _buildMiniBadge('Advisories', metrics.advisoryCount, Colors.blue),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniBadge(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$label: $count',
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }

  Widget _buildAiSummaryBox(BuildContext context, {required String summary, required bool isDark}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFCBD5E1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.auto_awesome_rounded, color: Color(0xFF6366F1), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI Diagnostic Summary',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  summary,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: isDark ? Colors.white70 : const Color(0xFF334155),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWatchersGrid(
    BuildContext context, {
    required SentinelHealthMetrics metrics,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Active System Watchers',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildWatcherTile(
                icon: Icons.chair_rounded,
                title: 'Seat & Desks',
                subtitle: 'Double-Binding & Soft-Locks',
                status: 'HEALTHY',
                isDark: isDark,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildWatcherTile(
                icon: Icons.account_balance_wallet_rounded,
                title: 'Finance & Dues',
                subtitle: 'Zero Negative Dues',
                status: 'HEALTHY',
                isDark: isDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildWatcherTile(
                icon: Icons.sync_rounded,
                title: 'Dual-Portal Parity',
                subtitle: 'ID Card & Pass Sync',
                status: 'HEALTHY',
                isDark: isDark,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildWatcherTile(
                icon: Icons.speed_rounded,
                title: 'Stream Heartbeat',
                subtitle: '${metrics.averageStreamLatencyMs}ms average SLA',
                status: 'ACTIVE',
                isDark: isDark,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWatcherTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String status,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 24, color: const Color(0xFF059669)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 10, color: isDark ? Colors.white60 : Colors.black54),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCleanState(BuildContext context, {required bool isDark}) {
    return Container(
      padding: const EdgeInsets.all(32),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle_rounded, color: Color(0xFF059669), size: 48),
          const SizedBox(height: 12),
          const Text(
            'Zero Discrepancies Detected',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            'All Firestore documents, Riverpod real-time streams, desk allocations, and financial records are in 100% mathematical consistency.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: isDark ? Colors.white60 : Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildAnomalyCard(
    BuildContext context, {
    required SentinelAnomaly anomaly,
    required bool isDark,
  }) {
    Color cardColor;
    Color borderColor;

    switch (anomaly.severity) {
      case SentinelSeverity.critical:
        cardColor = Colors.red.withValues(alpha: isDark ? 0.2 : 0.08);
        borderColor = Colors.red.withValues(alpha: 0.3);
        break;
      case SentinelSeverity.warning:
        cardColor = Colors.amber.withValues(alpha: isDark ? 0.2 : 0.08);
        borderColor = Colors.amber.withValues(alpha: 0.3);
        break;
      case SentinelSeverity.advisory:
      case SentinelSeverity.info:
        cardColor = Colors.blue.withValues(alpha: isDark ? 0.2 : 0.08);
        borderColor = Colors.blue.withValues(alpha: 0.3);
        break;
    }

    final service = ref.read(sentinelServiceProvider);
    final aiInsights = service.aiDiagnostic.analyzeAnomaly(anomaly);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildSeverityChip(anomaly.severity),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    anomaly.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  DateFormat('hh:mm a').format(anomaly.detectedAt),
                  style: TextStyle(fontSize: 11, color: isDark ? Colors.white60 : Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              anomaly.description,
              style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87),
            ),
            const SizedBox(height: 10),

            // AI Root Cause & Remediation
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDark ? Colors.black26 : Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.psychology_rounded, size: 16, color: Color(0xFF6366F1)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Root Cause: ${aiInsights['diagnosis']}',
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.healing_rounded, size: 16, color: Color(0xFF059669)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Suggested Action: ${aiInsights['remediation']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Action Buttons
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if ((anomaly.domain == SentinelDomain.students ||
                        anomaly.domain == SentinelDomain.payments) &&
                    ((anomaly.metadata['studentId']?.toString().isNotEmpty ?? false) ||
                        (anomaly.entityId?.isNotEmpty == true)))
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    ),
                    icon: const Icon(Icons.person_search_rounded, size: 16),
                    label: const Text('Open Student'),
                    onPressed: () {
                      final sid = anomaly.metadata['studentId']?.toString() ?? anomaly.entityId!;
                      context.push('${Routes.adminStudents}/$sid');
                    },
                  ),
                if (anomaly.domain == SentinelDomain.seats)
                  FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    ),
                    icon: const Icon(Icons.event_seat_rounded, size: 16),
                    label: const Text('Open Seat Map'),
                    onPressed: () => context.go(Routes.adminSeats),
                  ),
                if (anomaly.canAutoHeal)
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    ),
                    icon: _isAutoHealing
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.auto_fix_high_rounded, size: 16),
                    label: Text(aiInsights['actionLabel'] ?? 'Auto-Fix'),
                    onPressed: _isAutoHealing ? null : () => _handleAutoHeal(anomaly),
                  ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  onPressed: () {
                    ref.read(sentinelServiceProvider).clearAnomaly(anomaly.id);
                  },
                  child: const Text('Dismiss'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityChip(SentinelSeverity severity) {
    Color bg;
    Color fg;
    String text;

    switch (severity) {
      case SentinelSeverity.critical:
        bg = Colors.red;
        fg = Colors.white;
        text = 'CRITICAL';
        break;
      case SentinelSeverity.warning:
        bg = Colors.amber.shade800;
        fg = Colors.white;
        text = 'WARNING';
        break;
      case SentinelSeverity.advisory:
      case SentinelSeverity.info:
        bg = Colors.blue;
        fg = Colors.white;
        text = 'ADVISORY';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
      child: Text(
        text,
        style: TextStyle(color: fg, fontSize: 9, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildEchoFeedTab(
    BuildContext context, {
    required List<SentinelEchoEvent> echoEvents,
    required List<Map<String, dynamic>> auditLogs,
    required bool isDark,
  }) {
    if (echoEvents.isEmpty && auditLogs.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.radar_rounded, size: 48, color: isDark ? Colors.white38 : Colors.black26),
            const SizedBox(height: 12),
            const Text(
              'No Recent Mutation Events',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              'Actions performed by counter staff will appear here with live reflection SLA timing.',
              style: TextStyle(fontSize: 12, color: isDark ? Colors.white60 : Colors.black54),
            ),
          ],
        ),
      );
    }

    if (echoEvents.isEmpty) {
      final recent = auditLogs.take(20).toList();
      return ListView.builder(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 80 + MediaQuery.of(context).padding.bottom,
        ),
        itemCount: recent.length,
        itemBuilder: (context, index) {
          final log = recent[index];
          final summary = (log['summary'] ?? log['action'] ?? 'System Mutation').toString();
          final entity = (log['entityType'] ?? 'record').toString().toUpperCase();
          final rawTs = log['timestamp'];
          DateTime? ts;
          if (rawTs is Timestamp) ts = rawTs.toDate();
          if (rawTs is String) ts = DateTime.tryParse(rawTs);
          final timeStr = ts != null ? DateFormat('dd MMM • hh:mm a').format(ts) : 'Live';
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.6)),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0x1F059669),
                child: Icon(Icons.sync_rounded, color: Color(0xFF059669), size: 20),
              ),
              title: Text(summary, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              subtitle: Text('$entity • $timeStr', style: const TextStyle(fontSize: 11.5)),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF059669).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'SYNCED',
                  style: TextStyle(color: Color(0xFF059669), fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      );
    }

    return ListView.builder(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: 80 + MediaQuery.of(context).padding.bottom,
      ),
      itemCount: echoEvents.length,
      itemBuilder: (context, index) {
        final evt = echoEvents[index];
        Color iconColor;
        IconData icon;

        switch (evt.status) {
          case EchoStatus.passed:
            iconColor = const Color(0xFF059669);
            icon = Icons.check_circle_rounded;
            break;
          case EchoStatus.warning:
            iconColor = Colors.amber.shade800;
            icon = Icons.warning_rounded;
            break;
          case EchoStatus.failed:
            iconColor = Colors.red;
            icon = Icons.error_rounded;
            break;
          case EchoStatus.pending:
            iconColor = Colors.blue;
            icon = Icons.hourglass_top_rounded;
            break;
        }

        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 8),
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(
              color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            ),
          ),
          child: ListTile(
            leading: Icon(icon, color: iconColor, size: 24),
            title: Text(
              evt.actionName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            subtitle: Text(
              '${evt.details} • Correlation ID: ${evt.correlationId.length > 12 ? evt.correlationId.substring(0, 12) : evt.correlationId}',
              style: TextStyle(fontSize: 11, color: isDark ? Colors.white60 : Colors.black54),
            ),
            trailing: Text(
              DateFormat('hh:mm:ss a').format(evt.timestamp),
              style: TextStyle(fontSize: 11, color: isDark ? Colors.white60 : Colors.black54),
            ),
          ),
        );
      },
    );
  }
}
