import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_library/models/library_model.dart';

enum SaasAccessLevel { active, expiringSoon, grace, suspended }

class SaasLicenseState {
  final SaasAccessLevel level;
  final int daysRemaining;
  final bool isReadOnlyAdmin;
  final bool isOfflineGrace;
  final int offlineGraceHours;
  final String message;

  const SaasLicenseState({
    required this.level,
    required this.daysRemaining,
    required this.isReadOnlyAdmin,
    this.isOfflineGrace = false,
    this.offlineGraceHours = SaasLicenseService.offlineGraceHours,
    this.message = '',
  });

  static const activeDefault = SaasLicenseState(
    level: SaasAccessLevel.active,
    daysRemaining: 365,
    isReadOnlyAdmin: false,
  );
}

/// Evaluates SaaS subscription status with a 72-hour offline cache grace window.
/// Grandfathered libraries (`TenantConfig.defaultLibraryId` on primary or `saasPlan == 'founder'`)
/// always remain unrestricted.
class SaasLicenseService {
  SaasLicenseService._();

  static const int offlineGraceHours = 72;
  static const int paymentGraceDays = 3;

  static SaasLicenseState evaluate(LibraryModel? library, {DateTime? now}) {
    if (library == null || library.isGrandfathered) {
      return SaasLicenseState.activeDefault;
    }

    final current = now ?? DateTime.now();
    final effectiveGraceHours = library.offlineLicenseGraceHours > 0
        ? library.offlineLicenseGraceHours
        : offlineGraceHours;
    if (library.provisionalUnlockUntil != null && library.provisionalUnlockUntil!.isAfter(current)) {
      return SaasLicenseState(
        level: SaasAccessLevel.active,
        daysRemaining: 2,
        isReadOnlyAdmin: false,
        offlineGraceHours: effectiveGraceHours,
        message: '48-hour provisional UTR unlock active.',
      );
    }

    final status = library.subscriptionStatus.trim().toLowerCase();

    if (status == 'suspended') {
      return SaasLicenseState(
        level: SaasAccessLevel.suspended,
        daysRemaining: 0,
        isReadOnlyAdmin: true,
        offlineGraceHours: effectiveGraceHours,
        message: 'Subscription suspended. Read-only & CSV export mode active.',
      );
    }

    final due = library.nextDueDate ?? library.trialEndsAt;
    if (due == null) {
      if (status == 'grace') {
        return SaasLicenseState(
          level: SaasAccessLevel.grace,
          daysRemaining: 0,
          isReadOnlyAdmin: false,
          offlineGraceHours: effectiveGraceHours,
          message: 'Subscription in grace period. Please renew to avoid suspension.',
        );
      }
      return SaasLicenseState(
        level: SaasAccessLevel.active,
        daysRemaining: 365,
        isReadOnlyAdmin: false,
        offlineGraceHours: effectiveGraceHours,
      );
    }

    if (!due.isBefore(current)) {
      final diffDays = due.difference(current).inDays;
      if (diffDays > 7) {
        return SaasLicenseState(
          level: SaasAccessLevel.active,
          daysRemaining: diffDays,
          isReadOnlyAdmin: false,
          offlineGraceHours: effectiveGraceHours,
        );
      }
      return SaasLicenseState(
        level: SaasAccessLevel.expiringSoon,
        daysRemaining: diffDays,
        isReadOnlyAdmin: false,
        offlineGraceHours: effectiveGraceHours,
        message: diffDays == 0
            ? 'SaaS subscription renews today.'
            : 'SaaS subscription renews in $diffDays day(s).',
      );
    }

    final overdueDays = current.difference(due).inDays + 1;
    if (overdueDays <= paymentGraceDays) {
      return SaasLicenseState(
        level: SaasAccessLevel.grace,
        daysRemaining: 0,
        isReadOnlyAdmin: false,
        offlineGraceHours: effectiveGraceHours,
        message: 'Subscription in grace period ($overdueDays/$paymentGraceDays days overdue).',
      );
    }

    return SaasLicenseState(
      level: SaasAccessLevel.suspended,
      daysRemaining: 0,
      isReadOnlyAdmin: true,
      offlineGraceHours: effectiveGraceHours,
      message: 'Subscription overdue. Admin is in read-only & export mode.',
    );
  }

  static Future<void> cacheState(String libraryId, SaasLicenseState state) async {
    if (libraryId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'cached_saas_license_$libraryId',
        jsonEncode({
          'level': state.level.name,
          'daysRemaining': state.daysRemaining,
          'isReadOnlyAdmin': state.isReadOnlyAdmin,
          'offlineGraceHours': state.offlineGraceHours,
          'cachedAt': DateTime.now().toIso8601String(),
        }),
      );
    } catch (_) { /* silent cache */ }
  }

  static Future<SaasLicenseState?> readCachedWithOfflineGrace(String libraryId) async {
    if (libraryId.isEmpty) return null;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('cached_saas_license_$libraryId');
      if (raw == null || raw.isEmpty) return null;
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final cachedAt = DateTime.tryParse((map['cachedAt'] ?? '').toString());
      if (cachedAt == null) return null;
      final ageHours = DateTime.now().difference(cachedAt).inHours;
      final rawGrace = (map['offlineGraceHours'] as num?)?.toInt() ?? offlineGraceHours;
      final effectiveGraceHours = rawGrace > 0 ? rawGrace : offlineGraceHours;
      if (ageHours > effectiveGraceHours) return null;

      final levelName = (map['level'] ?? 'active').toString();
      final level = SaasAccessLevel.values.firstWhere(
        (e) => e.name == levelName,
        orElse: () => SaasAccessLevel.active,
      );
      return SaasLicenseState(
        level: level,
        daysRemaining: (map['daysRemaining'] as num?)?.toInt() ?? 0,
        isReadOnlyAdmin: map['isReadOnlyAdmin'] == true,
        isOfflineGrace: true,
        offlineGraceHours: effectiveGraceHours,
      );
    } catch (_) {
      return null;
    }
  }
}
