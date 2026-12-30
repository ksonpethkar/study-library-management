import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_library/core/router/app_router.dart';
import 'package:study_library/core/widgets/cozy_settings_tile.dart';
import 'package:study_library/features/sentinel/presentation/providers/sentinel_providers.dart';
import 'package:study_library/features/settings/presentation/providers/settings_provider.dart';
import 'package:study_library/features/staff/presentation/providers/staff_providers.dart';
import 'package:study_library/l10n/app_localizations.dart';

/// Unified System Safety & Logs Hub consolidating Sentinel Health, Backup & Restore,
/// Audit Trail Log, and Recycle Bin behind a single clean entry in the More tab.
class SystemSafetyHubScreen extends ConsumerWidget {
  const SystemSafetyHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final canManageSettings = ref.watch(canManageSettingsProvider);
    final canViewAudit = ref.watch(canViewAuditLogProvider);
    final canDeleteStudents = ref.watch(canDeleteStudentsProvider);
    final featureMap =
        ref.watch(libraryFeaturesStreamProvider).value ?? const <String, dynamic>{};
    final enableDailyBackups = featureMap['enableDailyBackups'] != false;
    final enableRecycleBin = featureMap['enableRecycleBin'] != false;
    final anomalyCount = ref.watch(sentinelAnomaliesProvider).length;
    final backupLabel = l10n?.databaseBackupRestoreSub ??
        'Safely backup or restore your complete library records';

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(Routes.adminMore);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'Back',
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(Routes.adminMore),
          ),
          title: const Text('System Safety & Logs'),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                80 + MediaQuery.of(context).padding.bottom,
              ),
              children: [
                // Health Status Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: (anomalyCount > 0
                            ? const Color(0xFFD97706)
                            : const Color(0xFF059669))
                        .withValues(alpha: isDark ? 0.18 : 0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: (anomalyCount > 0
                              ? const Color(0xFFD97706)
                              : const Color(0xFF059669))
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        anomalyCount > 0
                            ? Icons.warning_amber_rounded
                            : Icons.verified_user_rounded,
                        color: anomalyCount > 0
                            ? const Color(0xFFD97706)
                            : const Color(0xFF059669),
                        size: 32,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              anomalyCount > 0
                                  ? '$anomalyCount Health Issue${anomalyCount > 1 ? "s" : ""} Detected'
                                  : 'All Systems Healthy',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Diagnostics, backups, staff audit logs, and deleted-record recovery in one place.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Column(
                    children: [
                      if (canManageSettings)
                        CozySettingsTile(
                          icon: Icons.health_and_safety_rounded,
                          iconColor: anomalyCount > 0
                              ? const Color(0xFFD97706)
                              : const Color(0xFF059669),
                          title: 'System Health & Diagnostics',
                          subtitle: anomalyCount > 0
                              ? '$anomalyCount issue(s) detected · Auto-healer, quota & optimizer'
                              : 'Unified issues, auto-healer, quota & cache optimizer',
                          trailing: anomalyCount > 0
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.amber.shade700,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    '$anomalyCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : null,
                          onTap: () => context.push(Routes.sentinelDiagnostics),
                        ),
                      if (canManageSettings && enableDailyBackups) ...[
                        const CozySettingsDivider(),
                        CozySettingsTile(
                          icon: Icons.cloud_sync_rounded,
                          iconColor: const Color(0xFF2563EB),
                          title: l10n?.databaseBackupRestore ??
                              'Database Backup & Restore',
                          subtitle: backupLabel,
                          onTap: () => context.push(Routes.adminBackup),
                        ),
                      ],
                      if (canViewAudit) ...[
                        const CozySettingsDivider(),
                        CozySettingsTile(
                          icon: Icons.history_rounded,
                          iconColor: const Color(0xFFD97706),
                          title: l10n?.auditTrailLog ??
                              'Audit Trail & Activity Log',
                          subtitle: l10n?.auditTrailLogSub ??
                              'Track staff actions, financial changes & system events',
                          onTap: () => context.push(Routes.adminAuditLog),
                        ),
                      ],
                      if (canDeleteStudents && enableRecycleBin) ...[
                        const CozySettingsDivider(),
                        CozySettingsTile(
                          icon: Icons.delete_outline_rounded,
                          iconColor: const Color(0xFFDC2626),
                          title: l10n?.recycleBinTitle ?? 'Recycle Bin',
                          subtitle: l10n?.recycleBinSub ??
                              'Restore soft-deleted students, payments, plans & sections',
                          onTap: () => context.push(Routes.adminRecycleBin),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
